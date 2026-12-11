<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

class CekRole
{
    public function handle(Request $request, Closure $next, ...$roles): Response
    {
        $roleUser = strtolower(trim(session('nama_role', '')));
        $rolesDiizinkan = array_map(fn($r) => strtolower(trim($r)), $roles);

        if (!in_array($roleUser, $rolesDiizinkan)) {
            if ($roleUser === 'kasir') {
                return redirect('/penjualan')->with('error', 'Akses ditolak! Menu tersebut bukan wewenang Kasir.');
            }

            return redirect('/barang')->with('error', 'Akses ditolak! Role "' . session('nama_role') . '" tidak memiliki izin membuka halaman tersebut.');
        }

        return $next($request);
    }
}
