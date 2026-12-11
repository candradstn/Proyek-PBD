<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;

class UserController extends Controller
{
    public function index()
    {
        $users = DB::select("SELECT * FROM v_user ORDER BY iduser ASC");
        $roles = DB::select("SELECT * FROM role ORDER BY idrole ASC");

        return view('user.index', compact('users', 'roles'));
    }

    public function store(Request $request)
    {
        $cek = DB::selectOne("SELECT iduser FROM user WHERE username = ?", [$request->username]);
        if ($cek) {
            return redirect('/user')->with('error', 'Gagal! Username "' . $request->username . '" sudah digunakan.');
        }

        DB::insert("
            INSERT INTO user (username, password, idrole)
            VALUES (?, ?, ?)
        ", [
            $request->username,
            Hash::make($request->password),
            $request->idrole
        ]);

        return redirect('/user')->with('success', 'User baru berhasil ditambahkan!');
    }

    public function update(Request $request, $id)
    {
        $cek = DB::selectOne("SELECT iduser FROM user WHERE username = ? AND iduser != ?", [$request->username, $id]);
        if ($cek) {
            return redirect('/user')->with('error', 'Gagal! Username "' . $request->username . '" sudah dipakai akun lain.');
        }

        if (!empty($request->password)) {
            DB::update("
                UPDATE user
                SET username = ?, password = ?, idrole = ?
                WHERE iduser = ?
            ", [
                $request->username,
                Hash::make($request->password),
                $request->idrole,
                $id
            ]);
        } else {
            DB::update("
                UPDATE user
                SET username = ?, idrole = ?
                WHERE iduser = ?
            ", [
                $request->username,
                $request->idrole,
                $id
            ]);
        }

        return redirect('/user')->with('success', 'Data user berhasil diperbarui!');
    }

    public function destroy($id)
    {
        if ($id == session('iduser')) {
            return redirect('/user')->with('error', 'Gagal! Anda tidak dapat menghapus akun yang sedang digunakan login.');
        }

        try {
            DB::delete("DELETE FROM user WHERE iduser = ?", [$id]);
            return redirect('/user')->with('User berhasil dihapus!');
        } catch (\Exception $e) {
            return redirect('/user')->with('error', 'Gagal menghapus! User ini sudah memiliki riwayat transaksi di sistem.');
        }
    }
}
