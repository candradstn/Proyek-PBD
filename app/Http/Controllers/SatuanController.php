<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class SatuanController extends Controller
{
    public function index()
    {
        $satuan = DB::select("SELECT * FROM v_satuan");
        return view('satuan.index', compact('satuan'));
    }

    public function store(Request $request)
    {
        DB::insert("
            INSERT INTO satuan (nama_satuan, status)
            VALUES (?, ?)
        ", [
            $request->nama_satuan,
            1
        ]);

        return redirect('/satuan')->with('success', 'Data satuan berhasil ditambahkan!');
    }

    public function update(Request $request, $id)
    {
        DB::update("
            UPDATE satuan
            SET nama_satuan = ?
            WHERE idsatuan = ?
        ", [
            $request->nama_satuan,
            $id
        ]);

        return redirect('/satuan')->with('success', 'Data satuan berhasil diperbarui!');
    }

    public function destroy($id)
    {
        try {
            DB::delete("DELETE FROM satuan WHERE idsatuan = ?", [$id]);
            return redirect('/satuan')->with('success', 'Data satuan berhasil dihapus!');
        } catch (\Exception $e) {
            return redirect('/satuan')->with('error', 'Gagal menghapus! Satuan ini masih digunakan oleh data barang.');
        }
    }
}
