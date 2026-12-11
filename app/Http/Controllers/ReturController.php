<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class ReturController extends Controller
{
    public function index()
    {
        $retur = DB::select("SELECT * FROM v_retur ORDER BY idretur DESC");

        $penerimaan = DB::select("
            SELECT * FROM v_penerimaan
            WHERE idpenerimaan IN (
                SELECT idpenerimaan FROM v_detail_penerimaan WHERE sisa_retur > 0
            )
            ORDER BY idpenerimaan DESC
        ");

        return view('retur.index', compact('retur', 'penerimaan'));
    }

    public function store(Request $request)
    {
        DB::insert("
            INSERT INTO retur (created_at, idpenerimaan, iduser)
            VALUES (NOW(), ?, ?)
        ", [
            $request->idpenerimaan,session('iduser')
        ]);

        $id = DB::getPdo()->lastInsertId();
        return redirect('/retur/' . $id)->with('Dokumen Retur dibuat! Silakan pilih barang yang cacat/dikembalikan.');
    }

    public function show($id)
    {
        $retur = DB::selectOne("SELECT * FROM v_retur WHERE idretur = ?", [$id]);

        $barang_terima = DB::select("
            SELECT * FROM v_detail_penerimaan
            WHERE idpenerimaan = ? AND sisa_retur > 0
        ", [$retur->idpenerimaan]);

        $detail = DB::select("SELECT * FROM v_detail_retur WHERE idretur = ?", [$id]);

        return view('retur.show', compact('retur', 'barang_terima', 'detail'));
    }

    public function storeDetail(Request $request, $id)
    {
        $cek_terima = DB::selectOne("
            SELECT idbarang, nama_barang, sisa_retur
            FROM v_detail_penerimaan
            WHERE iddetail_penerimaan = ?
        ", [$request->iddetail_penerimaan]);

        if (!$cek_terima || $request->jumlah > $cek_terima->sisa_retur) {
            return redirect('/retur/' . $id)->with(
                'error',
                'Gagal! Jumlah retur melebihi jumlah barang yang diterima (Maksimal: ' . ($cek_terima->sisa_retur ?? 0) . ').'
            );
        }

        $stok_sekarang = DB::selectOne("SELECT fn_stokbarang(?) AS stok", [$cek_terima->idbarang])->stok;
        if ($request->jumlah > $stok_sekarang) {
            return redirect('/retur/' . $id)->with(
                'error',
                'Gagal! Sisa stok di gudang saat ini (' . $stok_sekarang . ') tidak mencukupi untuk diretur.'
            );
        }

        DB::insert("
            INSERT INTO detail_retur (jumlah, alasan, idretur, iddetail_penerimaan)
            VALUES (?, ?, ?, ?)
        ", [
            $request->jumlah,
            $request->alasan,
            $id,
            $request->iddetail_penerimaan
        ]);

        return redirect('/retur/' . $id)->with('Barang berhasil diretur! Trigger otomatis mengurangi stok di Kartu Stok.');
    }

    public function destroy($id)
    {
        $cek = DB::selectOne("SELECT COUNT(*) AS total FROM detail_retur WHERE idretur = ?", [$id]);
        if ($cek->total > 0) {
            return redirect('/retur')->with('error', 'Gagal! Dokumen retur yang sudah berisi barang tidak boleh dihapus karena pengurangan stok sudah tercatat di Kartu Stok.');
        }

        DB::delete("DELETE FROM retur WHERE idretur = ?", [$id]);
        return redirect('/retur')->with('Dokumen retur kosong berhasil dihapus!');
    }
}
