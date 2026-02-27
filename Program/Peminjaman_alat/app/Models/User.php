<?php

namespace App\Models;

// use Illuminate\Contracts\Auth\MustVerifyEmail;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Illuminate\Database\Eloquent\SoftDeletes;

class User extends Authenticatable
{
    /** @use HasFactory<\Database\Factories\UserFactory> */
    use HasFactory, Notifiable, SoftDeletes;

    /**
     * The attributes that are mass assignable.
     *
     * @var list<string>
     */
    protected $fillable = [
        'name',
        'email',
        'password',
        'role',
    ];

    /**
     * The attributes that should be hidden for serialization.
     *
     * @var list<string>
     */
    protected $hidden = [
        'password',
        'remember_token',
    ];

    /**
     * Get the attributes that should be cast.
     *
     * @return array<string, string>
     */
    protected function casts(): array
    {
        return [
            'email_verified_at' => 'datetime',
            'password' => 'hashed',
        ];
    }

    public function peminjaman()
    {
        return $this->hasMany(Peminjaman::class);
    }

    public function logActivities()
    {
        return $this->hasMany(LogActivity::class);
    }

    // Role checking methods - Method untuk mengecek role user
    // =============================================================================
    
    // Cek apakah user adalah Super Admin - Role tertinggi dengan akses penuh
    public function isSuperAdmin(): bool
    {
        return $this->role === 'super_admin';
    }

    // Cek apakah user adalah Admin - Role tingkat menengah dengan akses management
    public function isAdmin(): bool
    {
        return $this->role === 'admin';
    }

    // Cek apakah user adalah Petugas - Role untuk operasional harian
    public function isPetugas(): bool
    {
        return $this->role === 'petugas';
    }

    // Cek apakah user adalah User biasa - Role untuk pengguna umum
    public function isUser(): bool
    {
        return $this->role === 'user';
    }

    // Permission checking methods - Method untuk mengecek hak akses user
    // =============================================================================
    
    // Permission untuk mengelola users (CRUD)
    // Super Admin dan Admin dapat mengelola users
    public function canManageUsers(): bool
    {
        return $this->isSuperAdmin() || $this->isAdmin();
    }

    // Permission untuk menyetujui peminjaman
    // Super Admin dan Petugas dapat menyetujui peminjaman
    public function canApprovePeminjaman(): bool
    {
        return $this->isSuperAdmin() || $this->isPetugas();
    }

    // Permission untuk mengelola alat (CRUD)
    // Hanya Admin yang dapat mengelola alat
    public function canManageAlat(): bool
    {
        return $this->isAdmin();
    }

    // Permission untuk mengelola kategori (CRUD)
    // Hanya Admin yang dapat mengelola kategori
    public function canManageKategori(): bool
    {
        return $this->isAdmin();
    }

    // Permission untuk mencetak laporan
    // Hanya Petugas yang dapat mencetak laporan
    public function canPrintReports(): bool
    {
        return $this->isPetugas();
    }

    // Permission untuk melihat semua log aktivitas
    // Hanya Super Admin yang dapat melihat semua log
    public function canViewAllLogs(): bool
    {
        return $this->isSuperAdmin();
    }

    // Permission untuk melihat log admin dan user
    // Admin dan Petugas dapat melihat log terbatas
    public function canViewAdminUserLogs(): bool
    {
        return $this->isAdmin() || $this->isPetugas();
    }
}
