<?php
namespace App\Http\Controllers;
use Illuminate\Support\Facades\DB;

class KartuStokController extends Controller
{
    public function index()
    {
        $kartu_stok = DB::select("
            SELECT ks.*, b.nama AS nama_barang
            FROM kartu_stok ks
            JOIN barang b ON ks.idbarang = b.idbarang
            ORDER BY ks.idkartu_stok DESC
        ");
        return view('kartu_stok.index', compact('kartu_stok'));
    }
}
