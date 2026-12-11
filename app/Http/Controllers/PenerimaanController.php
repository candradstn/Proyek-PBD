<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class PenerimaanController extends Controller
{
    public function index()
    {
        $penerimaan = DB::select("SELECT * FROM v_penerimaan ORDER BY idpenerimaan DESC");

        $pengadaan = DB::select("
            SELECT * FROM v_pengadaan
            WHERE total_nilai > 0 AND status = 'P'
            ORDER BY idpengadaan DESC
        ");

        return view('penerimaan.index', compact('penerimaan', 'pengadaan'));
    }

    public function store(Request $request)
    {
        DB::insert("
            INSERT INTO penerimaan (created_at, `status`, idpengadaan, iduser)
            VALUES (NOW(), 'D', ?, ?)
        ", [
            $request->idpengadaan, session('iduser')
        ]);

        $id = DB::getPdo()->lastInsertId();
        return redirect('/penerimaan/' . $id)->with('success', 'Dokumen Penerimaan dibuat! Silakan input barang yang diterima.');
    }

    public function show($id)
    {
        $terima = DB::selectOne("SELECT * FROM v_penerimaan WHERE idpenerimaan = ?", [$id]);

        $barang_po = DB::select("
            SELECT * FROM v_detail_pengadaan
            WHERE idpengadaan = ? AND sisa_terima > 0
        ", [$terima->idpengadaan]);

        $detail = DB::select("SELECT * FROM v_detail_penerimaan WHERE idpenerimaan = ?", [$id]);

        return view('penerimaan.show', compact('terima', 'barang_po', 'detail'));
    }

    public function storeDetail(Request $request, $id)
    {
        $terima = DB::selectOne("SELECT idpengadaan FROM penerimaan WHERE idpenerimaan = ?", [$id]);

        $cek_po = DB::selectOne("
            SELECT nama_barang, sisa_terima
            FROM v_detail_pengadaan
            WHERE idpengadaan = ? AND idbarang = ?
        ", [$terima->idpengadaan, $request->barang_idbarang]);

        if (!$cek_po || $request->jumlah_terima > $cek_po->sisa_terima) {
            return redirect('/penerimaan/' . $id)->with(
                'error',
                'Gagal! Jumlah terima melebihi sisa pesanan PO (Maksimal: ' . ($cek_po->sisa_terima ?? 0) . ').'
            );
        }

        $subtotal = $request->jumlah_terima * $request->harga_satuan_terima;

        DB::insert("
            INSERT INTO detail_penerimaan (idpenerimaan, barang_idbarang, jumlah_terima, harga_satuan_terima, sub_total_terima)
            VALUES (?, ?, ?, ?, ?)
        ", [
            $id,
            $request->barang_idbarang,
            $request->jumlah_terima,
            $request->harga_satuan_terima,
            $subtotal
        ]);

        return redirect('/penerimaan/' . $id)->with('success', 'Barang berhasil diterima!');
    }

    public function destroy($id)
    {
        $cek = DB::selectOne("SELECT COUNT(*) AS total FROM detail_penerimaan WHERE idpenerimaan = ?", [$id]);
        if ($cek->total > 0) {
            return redirect('/penerimaan')->with('error', 'Gagal! Dokumen penerimaan yang sudah berisi barang tidak boleh dihapus karena stok sudah tercatat di Kartu Stok.');
        }

        DB::delete("DELETE FROM penerimaan WHERE idpenerimaan = ?", [$id]);
        return redirect('/penerimaan')->with('Dokumen penerimaan kosong berhasil dihapus!');
    }
}
