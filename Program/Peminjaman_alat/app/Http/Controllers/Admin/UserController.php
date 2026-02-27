<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\User;
use App\Models\LogActivity;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Validator;

class UserController extends Controller
{
    // =============================================================================
    // USER MANAGEMENT CONTROLLER
    // Controller untuk mengelola data users (CRUD)
    // Hanya Super Admin dan Admin yang dapat mengakses
    // =============================================================================

    /**
     * Display a listing of the resource.
     * Menampilkan halaman daftar semua user
     * 
     * @return \Illuminate\View\View
     */
    public function index()
    {
        // Security check - Hanya Super Admin dan Admin yang dapat melihat daftar user
        if (!auth()->user()->canManageUsers()) {
            abort(403, 'Hanya Super Admin dan Admin yang dapat mengelola users.');
        }

        // Query untuk mengambil semua user kecuali super_admin
        // Menggunakan pagination 10 data per halaman untuk optimasi performa
        $users = User::where('role', '!=', 'super_admin')->paginate(10);
        
        // Log aktivitas - Mencatat admin yang melihat daftar user
        LogActivity::logActivity(auth()->id(), 'Melihat daftar user');
        
        // Return view dengan data users
        return view('admin.users.index', compact('users'));
    }

    /**
     * Show the form for creating a new resource.
     * Menampilkan form untuk membuat user baru
     * 
     * @return \Illuminate\View\View
     */
    public function create()
    {
        // Security check - Hanya Super Admin dan Admin yang dapat membuat user
        if (!auth()->user()->canManageUsers()) {
            abort(403, 'Hanya Super Admin dan Admin yang dapat membuat users.');
        }
        
        // Return view create user
        return view('admin.users.create');
    }

    /**
     * Store a newly created resource in storage.
     * Memproses pembuatan user baru dengan validasi
     * 
     * @param \Illuminate\Http\Request $request
     * @return \Illuminate\Http\RedirectResponse
     */
    public function store(Request $request)
    {
        // Security check - Hanya Super Admin dan Admin yang dapat membuat user
        if (!auth()->user()->canManageUsers()) {
            abort(403, 'Hanya Super Admin dan Admin yang dapat membuat users.');
        }

        // Validasi input dari form
        // - name: wajib, max 255 karakter
        // - email: wajib, format email, unique di tabel users
        // - password: wajib, min 8 karakter, konfirmasi harus sama
        // - role: wajib, hanya boleh 'admin' atau 'user'
        $validator = Validator::make($request->all(), [
            'name' => 'required|string|max:255',
            'email' => 'required|string|email|max:255|unique:users',
            'password' => 'required|string|min:8|confirmed',
            'role' => 'required|in:admin,user',
        ]);

        // Jika validasi gagal, kembali ke form dengan error messages
        if ($validator->fails()) {
            return redirect()->back()->withErrors($validator)->withInput();
        }

        // Membuat user baru dengan password yang di-hash otomatis
        User::create([
            'name' => $request->name,
            'email' => $request->email,
            'password' => Hash::make($request->password), // Hash password untuk keamanan
            'role' => $request->role,
        ]);

        // Log aktivitas - Mencatat pembuatan user baru
        LogActivity::logActivity(auth()->id(), 'Membuat user baru: ' . $request->name);
        
        // Redirect ke halaman index dengan pesan sukses
        return redirect()->route('admin.users.index')->with('success', 'User berhasil dibuat.');
    }

    /**
     * Display the specified resource.
     * Menampilkan detail user spesifik
     * 
     * @param string $id
     * @return \Illuminate\View\View
     */
    public function show(string $id)
    {
        // Security check - Hanya Super Admin dan Admin yang dapat melihat detail user
        if (!auth()->user()->canManageUsers()) {
            abort(403, 'Hanya Super Admin dan Admin yang dapat melihat detail user.');
        }

        // Cari user berdasarkan ID, jika tidak ada akan 404
        $user = User::findOrFail($id);
        
        // Return view dengan data user
        return view('admin.users.show', compact('user'));
    }

    /**
     * Show the form for editing the specified resource.
     * Menampilkan form edit user dengan data yang sudah ada
     * 
     * @param string $id
     * @return \Illuminate\View\View
     */
    public function edit(string $id)
    {
        // Security check - Hanya Super Admin dan Admin yang dapat mengedit user
        if (!auth()->user()->canManageUsers()) {
            abort(403, 'Hanya Super Admin dan Admin yang dapat mengedit users.');
        }

        // Cari user yang akan diedit
        $user = User::findOrFail($id);

        // Security tambahan - Hanya super admin yang boleh mengedit super admin
        if ($user->role === 'super_admin' && !auth()->user()->isSuperAdmin()) {
            abort(403);
        }
        
        // Return view edit dengan data user
        return view('admin.users.edit', compact('user'));
    }

    /**
     * Update the specified resource in storage.
     * Memproses update data user dengan validasi
     * 
     * @param \Illuminate\Http\Request $request
     * @param string $id
     * @return \Illuminate\Http\RedirectResponse
     */
    public function update(Request $request, string $id)
    {
        // Security check - Hanya Super Admin dan Admin yang dapat mengupdate user
        if (!auth()->user()->canManageUsers()) {
            abort(403, 'Hanya Super Admin dan Admin yang dapat mengupdate users.');
        }

        // Cari user yang akan diupdate
        $user = User::findOrFail($id);

        // Security tambahan - Hanya super admin yang boleh mengedit super admin
        if ($user->role === 'super_admin' && !auth()->user()->isSuperAdmin()) {
            abort(403);
        }
        
        // Validasi input update
        // - name: wajib, max 255 karakter
        // - email: wajib, format email, unique kecuali user yang sama
        // - role: wajib, hanya boleh 'admin' atau 'user' (super_admin tidak lewat form)
        $validator = Validator::make($request->all(), [
            'name' => 'required|string|max:255',
            'email' => 'required|string|email|max:255|unique:users,email,' . $id,
            'role' => 'required|in:admin,user',
        ]);

        // Jika validasi gagal, kembali ke form edit dengan error
        if ($validator->fails()) {
            return redirect()->back()->withErrors($validator)->withInput();
        }

        // Update data user (name, email, role)
        $user->update([
            'name' => $request->name,
            'email' => $request->email,
            'role' => $request->role,
        ]);

        // Update password hanya jika diisi (opsional)
        if ($request->filled('password')) {
            $user->update([
                'password' => Hash::make($request->password), // Hash password baru
            ]);
        }

        // Log aktivitas - Mencatat update user
        LogActivity::logActivity(auth()->id(), 'Mengupdate user: ' . $user->name);
        
        // Redirect ke halaman index dengan pesan sukses
        return redirect()->route('admin.users.index')->with('success', 'User berhasil diupdate.');
    }

    /**
     * Remove the specified resource from storage.
     * Menghapus user dari database (soft delete)
     * 
     * @param string $id
     * @return \Illuminate\Http\RedirectResponse
     */
    public function destroy(string $id)
    {
        // Cari user yang akan dihapus
        $user = User::findOrFail($id);
        $userName = $user->name;

        // Security check - Hanya super admin yang boleh menghapus user
        // Dan tidak boleh menghapus super admin lain
        if (!auth()->user()->isSuperAdmin() || $user->role === 'super_admin') {
            abort(403);
        }
        
        // Soft delete user (tidak permanent delete)
        $user->delete();
        
        // Log aktivitas - Mencatat hapus user
        LogActivity::logActivity(auth()->id(), 'Menghapus user: ' . $userName);
        
        // Redirect ke halaman index dengan pesan sukses
        return redirect()->route('admin.users.index')->with('success', 'User berhasil dihapus.');
    }
}
