<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class VendorController extends Controller
{
    public function index()
    {
        $vendor = DB::select("SELECT * FROM v_vendor ORDER BY ID ASC");
        return view('vendor.index', compact('vendor'));
    }

    public function store(Request $request)
    {
        DB::insert("
            INSERT INTO vendor (nama_vendor, badan_hukum, status)
            VALUES (?, ?, ?)
        ", [
            $request->nama_vendor,
            $request->badan_hukum,
            1
        ]);

        return redirect('/vendor')->with('success', 'Data vendor berhasil ditambahkan!');
    }

    public function update(Request $request, $id)
    {
        DB::update("
            UPDATE vendor
            SET nama_vendor = ?, badan_hukum = ?
            WHERE idvendor = ?
        ", [
            $request->nama_vendor,
            $request->badan_hukum,
            $id
        ]);

        return redirect('/vendor')->with('success', 'Data vendor berhasil diperbarui!');
    }

    public function destroy($id)
    {
        try {
            DB::delete("DELETE FROM vendor WHERE idvendor = ?", [$id]);
            return redirect('/vendor')->with('success', 'Data vendor berhasil dihapus!');
        } catch (\Exception $e) {
            return redirect('/vendor')->with('error', 'Gagal menghapus! Vendor ini sudah memiliki riwayat transaksi pengadaan.');
        }
    }
}
