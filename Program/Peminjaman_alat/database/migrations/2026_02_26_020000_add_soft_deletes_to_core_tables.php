<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        // Add soft deletes to users table if not exists
        if (!Schema::hasColumn('users', 'deleted_at')) {
            Schema::table('users', function (Blueprint $table) {
                $table->softDeletes();
            });
        }

        // Add soft deletes to alats table if not exists
        if (!Schema::hasColumn('alats', 'deleted_at')) {
            Schema::table('alats', function (Blueprint $table) {
                $table->softDeletes();
            });
        }

        // Add soft deletes to kategoris table if not exists
        if (!Schema::hasColumn('kategoris', 'deleted_at')) {
            Schema::table('kategoris', function (Blueprint $table) {
                $table->softDeletes();
            });
        }

        // Add soft deletes to peminjamen table if not exists
        if (!Schema::hasColumn('peminjamen', 'deleted_at')) {
            Schema::table('peminjamen', function (Blueprint $table) {
                $table->softDeletes();
            });
        }

        // Add soft deletes to pengembalian table if not exists
        if (!Schema::hasColumn('pengembalian', 'deleted_at')) {
            Schema::table('pengembalian', function (Blueprint $table) {
                $table->softDeletes();
            });
        }
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('users', function (Blueprint $table) {
            $table->dropSoftDeletes();
        });

        Schema::table('alats', function (Blueprint $table) {
            $table->dropSoftDeletes();
        });

        Schema::table('kategoris', function (Blueprint $table) {
            $table->dropSoftDeletes();
        });

        Schema::table('peminjamen', function (Blueprint $table) {
            $table->dropSoftDeletes();
        });

        Schema::table('pengembalian', function (Blueprint $table) {
            $table->dropSoftDeletes();
        });
    }
};

