<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\UserController;
use App\Http\Controllers\BarangController;
use App\Http\Controllers\SatuanController;
use App\Http\Controllers\VendorController;
use App\Http\Controllers\MarginController;
use App\Http\Controllers\PengadaanController;
use App\Http\Controllers\PenerimaanController;
use App\Http\Controllers\ReturController;
use App\Http\Controllers\PenjualanController;
use App\Http\Controllers\KartuStokController;

Route::get('/', fn() => redirect('/login'));
Route::get('/login', [AuthController::class, 'showLogin']);
Route::post('/login', [AuthController::class, 'login']);
Route::post('/logout', [AuthController::class, 'logout']);

Route::middleware(['ceklogin', 'cekrole:super admin'])->group(function () {

    Route::get('/margin', [MarginController::class, 'index']);
    Route::post('/margin', [MarginController::class, 'store']);
    Route::put('/margin/{id}', [MarginController::class, 'update']);
    Route::delete('/margin/{id}', [MarginController::class, 'destroy']);

    Route::get('/user', [UserController::class, 'index']);
    Route::post('/user', [UserController::class, 'store']);
    Route::put('/user/{id}', [UserController::class, 'update']);
    Route::delete('/user/{id}', [UserController::class, 'destroy']);
});

Route::middleware(['ceklogin', 'cekrole:super admin,admin gudang,kasir'])->group(function () {
    Route::get('/barang', [BarangController::class, 'index']);
});

Route::middleware(['ceklogin', 'cekrole:super admin,admin gudang'])->group(function () {
    Route::post('/barang', [BarangController::class, 'store']);
    Route::put('/barang/{id}', [BarangController::class, 'update']);
    Route::delete('/barang/{id}', [BarangController::class, 'destroy']);

    Route::get('/satuan', [SatuanController::class, 'index']);
    Route::post('/satuan', [SatuanController::class, 'store']);
    Route::put('/satuan/{id}', [SatuanController::class, 'update']);
    Route::delete('/satuan/{id}', [SatuanController::class, 'destroy']);

    Route::get('/vendor', [VendorController::class, 'index']);
    Route::post('/vendor', [VendorController::class, 'store']);
    Route::put('/vendor/{id}', [VendorController::class, 'update']);
    Route::delete('/vendor/{id}', [VendorController::class, 'destroy']);

    Route::get('/pengadaan', [PengadaanController::class, 'index']);
    Route::post('/pengadaan', [PengadaanController::class, 'store']);
    Route::get('/pengadaan/{id}', [PengadaanController::class, 'show']);
    Route::post('/pengadaan/{id}/detail', [PengadaanController::class, 'storeDetail']);
    Route::delete('/pengadaan/{id}', [PengadaanController::class, 'destroy']);

    Route::get('/penerimaan', [PenerimaanController::class, 'index']);
    Route::post('/penerimaan', [PenerimaanController::class, 'store']);
    Route::get('/penerimaan/{id}', [PenerimaanController::class, 'show']);
    Route::post('/penerimaan/{id}/detail', [PenerimaanController::class, 'storeDetail']);
    Route::delete('/penerimaan/{id}', [PenerimaanController::class, 'destroy']);

    Route::get('/retur', [ReturController::class, 'index']);
    Route::post('/retur', [ReturController::class, 'store']);
    Route::get('/retur/{id}', [ReturController::class, 'show']);
    Route::post('/retur/{id}/detail', [ReturController::class, 'storeDetail']);
    Route::delete('/retur/{id}', [ReturController::class, 'destroy']);

    Route::get('/kartu-stok', [KartuStokController::class, 'index']);
});

Route::middleware(['ceklogin', 'cekrole:super admin,kasir'])->group(function () {
    Route::get('/penjualan', [PenjualanController::class, 'index']);
    Route::post('/penjualan', [PenjualanController::class, 'store']);
    Route::get('/penjualan/{id}', [PenjualanController::class, 'show']);
    Route::post('/penjualan/{id}/detail', [PenjualanController::class, 'storeDetail']);
    Route::delete('/penjualan/{id}', [PenjualanController::class, 'destroy']);
});
