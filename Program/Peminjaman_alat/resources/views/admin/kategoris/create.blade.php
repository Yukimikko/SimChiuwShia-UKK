@extends('layouts.app')

@section('title', 'Tambah Kategori')

@section('content')
<div class="max-w-4xl mx-auto space-y-6">
    <!-- Header Section - Judul halaman dan navigasi kembali -->
    <div class="glass-card p-6">
        <div class="flex items-center justify-between">
            <div class="flex items-center space-x-4">
                <!-- Tombol kembali ke halaman daftar kategori -->
                <a href="{{ route('admin.kategoris.index') }}" 
                   class="p-2 rounded-lg bg-gray-800/50 hover:bg-gray-700/50 transition-all duration-200">
                    <svg class="w-5 h-5 text-gray-300" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" 
                              d="M10 19l-7-7m0 0l7-7m-7 7h18"/>
                    </svg>
                </a>
                <!-- Informasi halaman -->
                <div>
                    <h1 class="text-2xl font-bold text-white">Tambah Kategori</h1>
                    <p class="text-gray-400 text-sm">Buat kategori alat baru</p>
                </div>
            </div>
        </div>
    </div>

    <!-- Form Section - Form tambah kategori baru -->
    <div class="glass-card p-6">
        <form method="POST" action="{{ route('admin.kategoris.store') }}" class="space-y-6">
            <!-- CSRF Token untuk keamanan form -->
            @csrf

            <!-- Field Nama Kategori - Input wajib untuk nama kategori -->
            <div>
                <label class="block text-sm font-medium text-gray-300 mb-2">Nama Kategori</label>
                <input type="text" name="nama_kategori" required
                       value="{{ old('nama_kategori') }}"
                       placeholder="Masukkan nama kategori"
                       class="glass-input w-full px-4 py-3 rounded-lg text-white placeholder-gray-400">
                <!-- Error validation untuk nama kategori -->
                @error('nama_kategori')
                    <p class="mt-2 text-sm text-red-400">{{ $message }}</p>
                @enderror
            </div>

            <!-- Field Deskripsi - Textarea opsional untuk deskripsi kategori -->
            <div>
                <label class="block text-sm font-medium text-gray-300 mb-2">Deskripsi</label>
                <textarea name="deskripsi" rows="4"
                          placeholder="Masukkan deskripsi kategori (opsional)"
                          class="glass-input w-full px-4 py-3 rounded-lg text-white placeholder-gray-400">{{ old('deskripsi') }}</textarea>
                <!-- Error validation untuk deskripsi -->
                @error('deskripsi')
                    <p class="mt-2 text-sm text-red-400">{{ $message }}</p>
                @enderror
            </div>

            <!-- Form Actions Section - Tombol aksi form -->
            <div class="flex justify-end space-x-4">
                <!-- Tombol Batal - Kembali ke halaman index -->
                <a href="{{ route('admin.kategoris.index') }}" 
                   class="px-6 py-2 rounded-lg bg-gray-800/50 hover:bg-gray-700/50 text-white text-sm font-medium transition-all duration-200">
                    Batal
                </a>
                <!-- Tombol Simpan - Submit form -->
                <button type="submit" 
                        class="px-6 py-2 rounded-lg bg-blue-600/50 hover:bg-blue-500/50 text-white text-sm font-medium transition-all duration-200">
                    <svg class="w-4 h-4 mr-2 inline" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6v6m0 0v6m0-6h6m-6 0H6"></path>
                    </svg>
                    Simpan Kategori
                </button>
            </div>
        </form>
    </div>
</div>
@endsection
