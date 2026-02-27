<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Peminjaman;
use App\Models\Pengembalian;
use App\Models\LogActivity;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class PengembalianController extends Controller
{
    /**
     * Helper Function: Hitung Denda Keterlambatan
     * ========================================
     * 
     * Function ini menghitung denda keterlambatan berdasarkan tarif per hari
     * Tarif dapat diubah di config/peminjaman.php
     * 
     * @param \Carbon\Carbon $tanggalKembali - Tanggal seharusnya kembali
     * @param \Carbon\Carbon $tanggalDikembalikan - Tanggal实际 dikembalikan
     * @return array - Berisi detail perhitungan denda
     */
    private function hitungDendaKeterlambatan($tanggalKembali, $tanggalDikembalikan)
    {
        // Ambil tarif denda per hari dari config
        // CONFIG LOCATION: config/peminjaman.php baris 26
        // UNTUK MENGUBAH TARIF: Ubah nilai di config atau di .env
        $dendaPerHari = config('peminjaman.denda_keterlambatan_per_hari', 5000);
        
        // Ambil pengaturan tambahan
        $gracePeriod = config('peminjaman.settings.grace_period_hari', 0);
        $maksimalDenda = config('peminjaman.settings.maksimal_denda_keterlambatan', 0);
        
        // Hitung hari keterlambatan (setelah grace period)
        $hariTelat = max(0, (int) $tanggalKembali->diffInDays($tanggalDikembalikan, false) - $gracePeriod);
        
        // Hitung denda keterlambatan
        $dendaKeterlambatan = $hariTelat * $dendaPerHari;
        
        // Terapkan maksimal denda jika diatur
        if ($maksimalDenda > 0 && $dendaKeterlambatan > $maksimalDenda) {
            $dendaKeterlambatan = $maksimalDenda;
        }
        
        return [
            'hari_telat' => $hariTelat,
            'denda_per_hari' => $dendaPerHari,
            'denda_keterlambatan' => $dendaKeterlambatan,
            'grace_period' => $gracePeriod,
            'maksimal_denda' => $maksimalDenda,
        ];
    }
    public function index()
    {
        // Role-based access: Admin, Petugas & Super Admin can view, but only Admin & Super Admin can manage
        if (!auth()->user()->isAdmin() && !auth()->user()->isPetugas() && !auth()->user()->isSuperAdmin()) {
            abort(403, 'Hanya Admin, Petugas, dan Super Admin yang dapat melihat halaman pengembalian.');
        }

        $pengembalian = Pengembalian::with(['peminjaman.user', 'peminjaman.alat' => function($query) {
            $query->withTrashed();
        }])
            ->orderBy('tanggal_dikembalikan', 'desc')
            ->paginate(10);

        $menungguKonfirmasiDenda = Pengembalian::with(['peminjaman.user', 'peminjaman.alat' => function($query) {
            $query->withTrashed();
        }])
            ->where('status_denda', 'menunggu_konfirmasi')
            ->where('total_denda', '>', 0)
            ->orderBy('updated_at', 'desc')
            ->get();

        $menungguVerifikasi = Peminjaman::with(['user', 'alat' => function($query) {
            $query->withTrashed();
        }])
            ->where('status', 'menunggu_konfirmasi_pengembalian')
            ->orderBy('updated_at', 'desc')
            ->get();

        LogActivity::logActivity(auth()->id(), 'Melihat daftar pengembalian');

        return view('admin.pengembalian.index', compact('pengembalian', 'menungguVerifikasi', 'menungguKonfirmasiDenda'));
    }

    public function create($peminjamanId = null)
    {
        // HANYA Admin & Super Admin yang dapat verifikasi pengembalian
        if (!auth()->user()->isAdmin() && !auth()->user()->isSuperAdmin()) {
            abort(403, 'Hanya Admin dan Super Admin yang dapat verifikasi pengembalian.');
        }
        
        if (!$peminjamanId) {
            return redirect()->route('admin.pengembalian.index');
        }

        $peminjaman = Peminjaman::with(['user', 'alat'])
            ->where('status', 'menunggu_konfirmasi_pengembalian')
            ->findOrFail($peminjamanId);

        return view('admin.pengembalian.create', compact('peminjaman'));
    }

    public function store(Request $request, $peminjamanId)
    {
        // HANYA Admin & Super Admin yang dapat verifikasi pengembalian
        if (!auth()->user()->isAdmin() && !auth()->user()->isSuperAdmin()) {
            abort(403, 'Hanya Admin dan Super Admin yang dapat verifikasi pengembalian.');
        }
        
        $peminjaman = Peminjaman::with(['alat', 'user'])->findOrFail($peminjamanId);

        if ($peminjaman->status !== 'menunggu_konfirmasi_pengembalian') {
            return redirect()->back()->with('error', 'Hanya dapat memverifikasi pengembalian yang diajukan user.');
        }

        $validator = Validator::make($request->all(), [
            'tanggal_dikembalikan' => 'required|date|after_or_equal:' . $peminjaman->tanggal_pinjam->format('Y-m-d'),
            'kondisi_setelah' => 'required|in:baik,rusak_ringan,rusak_berat',
            'denda_kerusakan' => 'nullable|numeric|min:0',
        ]);

        if ($validator->fails()) {
            return redirect()->back()->withErrors($validator)->withInput();
        }

        // Perhitungan Denda Keterlambatan
        // ========================================
        $tanggalDikembalikan = \Carbon\Carbon::parse($request->tanggal_dikembalikan);
        $tanggalKembali = $peminjaman->tanggal_kembali;
        
        // Gunakan helper function untuk hitung denda
        $dendaInfo = $this->hitungDendaKeterlambatan($tanggalKembali, $tanggalDikembalikan);
        $dendaKeterlambatan = $dendaInfo['denda_keterlambatan'];
        
        // Denda kerusakan (input manual dari admin)
        $dendaKerusakan = (float) $request->input('denda_kerusakan', 0);
        
        // Total denda = denda keterlambatan + denda kerusakan
        $totalDenda = $dendaKeterlambatan + $dendaKerusakan;

        // Simpan data pengembalian ke database
        // ========================================
        Pengembalian::create([
            'peminjaman_id' => $peminjamanId,
            'tanggal_dikembalikan' => $request->tanggal_dikembalikan,
            'kondisi_setelah' => $request->kondisi_setelah,
            'denda' => $totalDenda, // Total denda (keterlambatan + kerusakan)
            'denda_keterlambatan' => $dendaKeterlambatan, // Denda keterlambatan saja
            'denda_kerusakan' => $dendaKerusakan, // Denda kerusakan saja
            'total_denda' => $totalDenda, // Total denda (backup field)
            'status_denda' => $totalDenda > 0 ? 'belum_bayar' : 'sudah_bayar', // Status pembayaran
            'catatan' => $request->input('catatan'), // Catatan admin
        ]);

        $peminjaman->update(['status' => 'dikembalikan']);
        $peminjaman->alat->increment('stok');

        LogActivity::logActivity(auth()->id(), 'Memverifikasi pengembalian: ' . $peminjaman->alat->nama_alat . ' oleh ' . $peminjaman->user->name);

        return redirect()->route('admin.pengembalian.index')->with('success', 'Pengembalian berhasil diverifikasi. Stok alat telah bertambah.');
    }

    public function show($id)
    {
        $pengembalian = Pengembalian::with(['peminjaman.user', 'peminjaman.alat'])->findOrFail($id);

        return view('admin.pengembalian.show', compact('pengembalian'));
    }

    public function markDendaPaid($id)
    {
        // HANYA Admin & Super Admin yang dapat konfirmasi pembayaran denda
        if (!auth()->user()->isAdmin() && !auth()->user()->isSuperAdmin()) {
            abort(403, 'Hanya Admin dan Super Admin yang dapat konfirmasi pembayaran denda.');
        }
        
        $pengembalian = Pengembalian::with('peminjaman')->findOrFail($id);
        if ($pengembalian->status_denda === 'menunggu_konfirmasi') {
            return $this->confirmDendaPaid($id);
        }
        return redirect()->back()->with('error', 'Hanya dapat mengonfirmasi pembayaran yang telah diklaim user.');
    }

    public function confirmDendaPaid($id)
    {
        // HANYA Admin & Super Admin yang dapat konfirmasi pembayaran denda
        if (!auth()->user()->isAdmin() && !auth()->user()->isSuperAdmin()) {
            abort(403, 'Hanya Admin dan Super Admin yang dapat konfirmasi pembayaran denda.');
        }
        
        $pengembalian = Pengembalian::with('peminjaman')->findOrFail($id);

        if ($pengembalian->total_denda <= 0) {
            return redirect()->back()->with('error', 'Tidak ada denda yang perlu dibayar.');
        }

        if ($pengembalian->status_denda === 'sudah_bayar') {
            return redirect()->back()->with('success', 'Denda sudah dikonfirmasi sebelumnya.');
        }

        if ($pengembalian->status_denda !== 'menunggu_konfirmasi') {
            return redirect()->back()->with('error', 'User belum mengklaim telah membayar. Konfirmasi hanya untuk klaim yang menunggu verifikasi.');
        }

        $pengembalian->update(['status_denda' => 'sudah_bayar']);

        LogActivity::logActivity(auth()->id(), 'Mengonfirmasi pembayaran denda untuk pengembalian #' . $pengembalian->id);

        return redirect()->back()->with('success', 'Pembayaran denda berhasil dikonfirmasi. User dapat meminjam kembali.');
    }
}
