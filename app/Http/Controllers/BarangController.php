<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class BarangController extends Controller
{
    public function index()
    {
        $barang = DB::select("
            SELECT * FROM v_barang
        ");

        $satuan = DB::select("SELECT * FROM satuan WHERE status = 1");

        return view('barang.index', compact('barang', 'satuan'));
    }

    public function store(Request $request)
    {
        DB::insert("
            INSERT INTO barang (jenis, nama, idsatuan, status, harga)
            VALUES (?, ?, ?, ?, ?)
        ", [
            $request->jenis,
            $request->nama,
            $request->idsatuan,
            1,
            $request->harga
        ]);

        return redirect('/barang')->with('success', 'Data barang berhasil ditambahkan!');
    }

    public function update(Request $request, $id)
    {
        DB::update("
            UPDATE barang
            SET jenis = ?, nama = ?, idsatuan = ?, status = ?, harga = ?
            WHERE idbarang = ?
        ", [
            $request->jenis,
            $request->nama,
            $request->idsatuan,
            $request->status,
            $request->harga,
            $id
        ]);

        return redirect('/barang')->with('success', 'Data barang berhasil diperbarui!');
    }

    public function destroy($id)
    {
        try {
            DB::delete("DELETE FROM barang WHERE idbarang = ?", [$id]);
            return redirect('/barang')->with('success', 'Data barang berhasil dihapus!');
        } catch (\Exception $e) {
            return redirect('/barang')->with('error', 'Gagal menghapus! Barang ini sudah pernah dipakai dalam transaksi. Silakan nonaktifkan statusnya saja lewat tombol Edit.');
        }
    }
}
