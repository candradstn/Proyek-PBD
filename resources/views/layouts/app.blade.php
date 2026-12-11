<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sistem Informasi Toserba</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { min-height: 100vh; background-color: #f8f9fa; }
        .sidebar { width: 250px; min-height: 100vh; background-color: #212529; color: #fff; flex-shrink: 0; }
        .sidebar a { color: #dee2e6; text-decoration: none; padding: 10px 15px; display: block; border-radius: 5px; margin-bottom: 4px; }
        .sidebar a:hover, .sidebar a.active { background-color: #343a40; color: #fff; }
        .sidebar-heading { font-size: 0.75rem; text-transform: uppercase; color: #6c757d; padding: 10px 15px 5px; letter-spacing: 0.5px; }
    </style>
</head>
<body>

@php
    $role = strtolower(trim(session('nama_role', '')));
@endphp

<div class="d-flex">
    <div class="sidebar p-3 d-flex flex-column justify-content-between">
        <div>
            <h4 class="border-bottom border-secondary pb-3 mb-3">Sistem Informasi Toserba</h4>

            <div class="sidebar-heading">DATA MASTER</div>
            <a href="{{ url('/barang') }}">📦 Data Barang</a>

            @if(in_array($role, ['super admin', 'admin gudang']))
                <a href="{{ url('/satuan') }}">📏 Data Satuan</a>
                <a href="{{ url('/vendor') }}">🏢 Data Vendor</a>
            @endif

            @if($role === 'super admin')
                <a href="{{ url('/margin') }}">📈 Margin Penjualan</a>
                <a href="{{ url('/user') }}">👤 Kelola User</a>
            @endif

            <div class="sidebar-heading mt-3">TRANSAKSI & STOK</div>

            @if(in_array($role, ['super admin', 'admin gudang']))
                <a href="{{ url('/pengadaan') }}">🛒 Pengadaan (PO)</a>
                <a href="{{ url('/penerimaan') }}">📥 Penerimaan Barang</a>
            @endif

            @if(in_array($role, ['super admin', 'kasir']))
                <a href="{{ url('/penjualan') }}">💰 Kasir Penjualan</a>
            @endif

            @if(in_array($role, ['super admin', 'admin gudang']))
                <a href="{{ url('/retur') }}">↩️ Retur Barang</a>
                <a href="{{ url('/kartu-stok') }}">📋 Kartu Stok</a>
            @endif
        </div>

        <div class="border-top border-secondary pt-3 mt-4">
            <div class="px-2 small mb-2">
                Login sebagai: <strong>{{ session('username') }}</strong><br>
                <span class="badge bg-info text-dark mt-1">{{ session('nama_role') }}</span>
            </div>
            <form action="{{ url('/logout') }}" method="POST" class="px-2">
                @csrf
                <button type="submit" class="btn btn-sm btn-outline-danger w-100">Logout</button>
            </form>
        </div>
    </div>

    <div class="flex-grow-1 p-4">
        @if(session('success'))
            <div class="alert alert-success alert-dismissible fade show">
                {{ session('success') }}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        @endif

        @if(session('error'))
            <div class="alert alert-danger alert-dismissible fade show">
                {{ session('error') }}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        @endif

        @yield('content')
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
