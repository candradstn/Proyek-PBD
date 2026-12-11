<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;

class AuthController extends Controller
{
    public function showLogin()
    {
        if (session()->has('iduser')) {
            return strtolower(session('nama_role')) === 'kasir'
                ? redirect('/penjualan')
                : redirect('/barang');
        }

        return view('auth.login');
    }

    public function login(Request $request)
    {
        $user = DB::selectOne("SELECT * FROM v_user WHERE username = ?", [
            $request->username
        ]);

        if (!$user) {
            return redirect('/login')->with('error', 'Username tidak ditemukan!');
        }

        if (str_starts_with($user->password, '$2y$')) {
            $passwordCocok = Hash::check($request->password, $user->password);
        } else {
            $passwordCocok = ($request->password === $user->password);
        }

        if (!$passwordCocok) {
            return redirect('/login')->with('error', 'Password salah!');
        }

        session([
            'iduser'    => $user->iduser,
            'username'  => $user->username,
            'idrole'    => $user->idrole,
            'nama_role' => $user->nama_role,
        ]);

        if (strtolower(trim($user->nama_role)) === 'kasir') {
            return redirect('/penjualan')->with('Selamat datang, ' . $user->username . '!');
        }

        return redirect('/barang')->with('Selamat datang, ' . $user->username . '!');
    }

    public function logout(Request $request)
    {
        $request->session()->flush();
        return redirect('/login')->with('success', 'Anda berhasil logout.');
    }
}
