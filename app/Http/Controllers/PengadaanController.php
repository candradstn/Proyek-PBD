<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class PengadaanController extends Controller
{
    public function index()
    {
        $pengadaan = DB::select("SELECT * FROM v_pengadaan ORDER BY idpengadaan DESC");

        $vendor = DB::select("SELECT * FROM vendor WHERE status = 1");

        return view('pengadaan.index', compact('pengadaan', 'vendor'));
    }

    public function store(Request $request)
    {
        DB::insert("
            INSERT INTO pengadaan (`timestamp`, user_iduser, `status`, vendor_idvendor, subtotal_nilai, ppn, total_nilai)
            VALUES (NOW(), ?, 'P', ?, 0, 0, 0)
        ", [
            session('iduser'),
            $request->vendor_idvendor
        ]);

        $id = DB::getPdo()->lastInsertId();
        return redirect('/pengadaan/' . $id)->with('Nota Pengadaan berhasil dibuat! Silakan masukkan barang.');
    }

    public function show($id)
    {
        $po = DB::selectOne("SELECT * FROM v_pengadaan WHERE idpengadaan = ?", [$id]);

        $barang = DB::select("SELECT * FROM v_barang_vendor WHERE idvendor = ?", [$po->vendor_idvendor]);

        $detail = DB::select("SELECT * FROM v_detail_pengadaan WHERE idpengadaan = ?", [$id]);

        return view('pengadaan.show', compact('po', 'barang', 'detail'));
    }

    public function storeDetail(Request $request, $id)
    {
        DB::statement("CALL sp_detailpengadaan(?, ?, ?)", [
            $id,
            $request->idbarang,
            $request->jumlah
        ]);

        return redirect('/pengadaan/' . $id)->with('Barang berhasil ditambahkan via Stored Procedure!');
    }

    public function destroy($id)
    {
        $po = DB::selectOne("SELECT status FROM pengadaan WHERE idpengadaan = ?", [$id]);
        if (!$po || $po->status != 'P') {
            return redirect('/pengadaan')->with('error', 'Gagal! Pengadaan yang sudah Selesai tidak boleh dihapus.');
        }

        $cek_terima = DB::selectOne("SELECT COUNT(*) AS total FROM penerimaan WHERE idpengadaan = ?", [$id]);
        if ($cek_terima->total > 0) {
            return redirect('/pengadaan')->with('error', 'Gagal! PO ini sudah punya dokumen Penerimaan jadi tidak boleh dihapus.');
        }

        try {
            DB::delete("DELETE FROM detail_pengadaan WHERE idpengadaan = ?", [$id]);
            DB::delete("DELETE FROM pengadaan WHERE idpengadaan = ?", [$id]);
            return redirect('/pengadaan')->with('Nota Pengadaan berhasil dihapus!');
        } catch (\Exception $e) {
            return redirect('/pengadaan')->with('error', 'Gagal menghapus nota pengadaan.');
        }
    }
}
