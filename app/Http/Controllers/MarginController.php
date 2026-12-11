<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class MarginController extends Controller
{
    public function index()
    {
        $margin = DB::select("SELECT * FROM v_margin ORDER BY ID DESC");
        return view('margin.index', compact('margin'));
    }

    public function store(Request $request)
    {
        DB::statement("CALL sp_tambah_margin(?, ?)", [
            $request->persen,
            session('iduser')
        ]);

        return redirect('/margin')->with('success', 'Margin penjualan berhasil ditambahkan via Stored Procedure!');
    }

    public function update(Request $request, $id)
    {
        DB::statement("CALL sp_update_margin(?, ?, ?)", [
            $id,
            $request->persen,
            $request->status
        ]);

        return redirect('/margin')->with('success', 'Margin penjualan berhasil diperbarui via Stored Procedure!');
    }

    public function destroy($id)
    {
        $cek = DB::selectOne("SELECT status FROM margin_penjualan WHERE idmargin_penjualan = ?", [$id]);
        if ($cek && $cek->status == 1) {
            return redirect('/margin')->with('error', 'Gagal! Margin yang sedang AKTIF tidak boleh dihapus. Aktifkan margin lain terlebih dahulu.');
        }

        try {
            DB::delete("DELETE FROM margin_penjualan WHERE idmargin_penjualan = ?", [$id]);
            return redirect('/margin')->with('success', 'Data margin berhasil dihapus!');
        } catch (\Exception $e) {
            return redirect('/margin')->with('error', 'Gagal menghapus! Margin ini sudah pernah dipakai pada transaksi penjualan.');
        }
    }
}
