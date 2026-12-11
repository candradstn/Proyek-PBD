<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class PenjualanController extends Controller
{
    public function index()
    {
        $penjualan = DB::select("SELECT * FROM v_penjualan ORDER BY idpenjualan DESC");
        return view('penjualan.index', compact('penjualan'));
    }

    public function store()
    {
        $margin = DB::selectOne("SELECT idmargin_penjualan FROM margin_penjualan WHERE status = 1 LIMIT 1");

        if (!$margin) {
            return redirect('/margin')->with('error', 'Harap aktifkan minimal 1 margin penjualan terlebih dahulu!');
        }

        DB::insert("
            INSERT INTO penjualan (created_at, subtotal_nilai, ppn, total_nilai, iduser, idmargin_penjualan)
            VALUES (NOW(), 0, 0, 0, ?, ?)
        ", [session('iduser'), $margin->idmargin_penjualan]);

        $id = DB::getPdo()->lastInsertId();
        return redirect('/penjualan/' . $id);
    }

    public function show($id)
    {
        $nota = DB::selectOne("SELECT * FROM v_penjualan WHERE idpenjualan = ?", [$id]);

        $barang = DB::select("
            SELECT idbarang, nama AS nama_barang, fn_hargajual(idbarang) AS harga_jual, fn_stokbarang(idbarang) AS stok
            FROM barang
            WHERE status = 1 AND fn_stokbarang(idbarang) > 0
        ");

        $detail = DB::select("SELECT * FROM v_detail_penjualan WHERE idpenjualan = ?", [$id]);

        return view('penjualan.show', compact('nota', 'barang', 'detail'));
    }

    public function storeDetail(Request $request, $id)
    {
        $stok_tersedia = DB::selectOne("SELECT fn_stokbarang(?) AS stok", [$request->idbarang])->stok;

        if ($request->jumlah > $stok_tersedia) {
            return redirect('/penjualan/' . $id)->with(
                'error',
                'Gagal! Stok barang tidak mencukupi (Sisa stok di gudang: ' . $stok_tersedia . ').'
            );
        }

        DB::statement("CALL sp_detailpenjualan(?, ?, ?)", [
            $id,
            $request->idbarang,
            $request->jumlah
        ]);

        return redirect('/penjualan/' . $id)->with('Barang berhasil dijual! Stok otomatis terpotong di Kartu Stok.');
    }

    public function destroy($id)
    {
        $cek = DB::selectOne("SELECT COUNT(*) AS total FROM detail_penjualan WHERE penjualan_idpenjualan = ?", [$id]);
        if ($cek->total > 0) {
            return redirect('/penjualan')->with('error', 'Gagal! Struk penjualan yang sudah memiliki transaksi tidak boleh dihapus karena stok sudah terpotong di Kartu Stok.');
        }

        DB::delete("DELETE FROM penjualan WHERE idpenjualan = ?", [$id]);
        return redirect('/penjualan')->with('Struk penjualan kosong berhasil dihapus!');
    }
}
