<?php

return [
    /*
    |--------------------------------------------------------------------------
    | Pengaturan Denda Keterlambatan Peminjaman Alat
    |--------------------------------------------------------------------------
    |
    | File ini berisi pengaturan untuk perhitungan denda keterlambatan peminjaman alat.
    | Anda dapat mengubah tarif denda sesuai kebijakan yang berlaku.
    |
    | CARA MENGUBAH TARIF DENDA:
    | 1. Ubah nilai 'denda_keterlambatan_per_hari' di bawah ini
    | 2. Atau ubah di file .env dengan variabel DENDA_KETERLAMBATAN_PER_HARI
    |
    | CONTOH PERHITUNGAN:
    | - Tarif: Rp 5.000 per hari
    | - Terlambat 2 hari = 2 x 5.000 = Rp 10.000
    | - Terlambat 5 hari = 5 x 5.000 = Rp 25.000
    |
    */

    // Tarif denda keterlambatan per hari (dalam Rupiah)
    // UNTUK MENGUBAH: Ganti angka 5000 dengan tarif yang diinginkan
    // CONTOH: 7000 untuk Rp 7.000 per hari
    'denda_keterlambatan_per_hari' => env('DENDA_KETERLAMBATAN_PER_HARI', 5000),

    /*
    |--------------------------------------------------------------------------
    | Pengaturan Tambahan Denda
    |--------------------------------------------------------------------------
    |
    | Pengaturan tambahan untuk fleksibilitas perhitungan denda
    |
    */

    // Apakah denda hanya dihitung hari kerja (Senin-Jumat)?
    // true = hanya hari kerja, false = semua hari termasuk weekend
    'hitung_hari_kerja_saja' => false,

    // Grace period (hari toleransi sebelum denda dihitung)
    // 0 = tidak ada toleransi, 1 = toleransi 1 hari, dst
    'grace_period_hari' => 0,

    // Maksimal denda keterlambatan (0 = tanpa batas)
    // CONTOH: 100000 untuk maksimal Rp 100.000
    'maksimal_denda_keterlambatan' => 0,

    // Pengaturan denda kerusakan (opsional)
    'denda_kerusakan' => [
        // Tarif otomatis untuk kerusakan ringan (0 = input manual)
        'rusak_ringan' => 0,
        // Tarif otomatis untuk kerusakan berat (0 = input manual)
        'rusak_berat' => 0,
    ],
];
