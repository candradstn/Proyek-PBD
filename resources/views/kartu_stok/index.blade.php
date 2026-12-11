@extends('layouts.app')

@section('content')
<h3 class="mb-3">Monitoring Kartu Stok</h3>
<div class="card shadow-sm">
    <div class="card-body">
        <table class="table table-bordered table-striped align-middle">
            <thead class="table-dark">
                <tr>
                    <th>ID Log</th>
                    <th>Waktu</th>
                    <th>Nama Barang</th>
                    <th>Jenis Transaksi</th>
                    <th>Masuk</th>
                    <th>Keluar</th>
                    <th>Sisa Stock Akhir</th>
                </tr>
            </thead>
            <tbody>
                @forelse($kartu_stok as $ks)
                <tr>
                    <td>#{{ $ks->idkartu_stok }}</td>
                    <td>{{ $ks->created_at }}</td>
                    <td>{{ $ks->nama_barang }}</td>
                    <td>
                        @if($ks->jenis_transaksi == 'M')
                            <span class="badge bg-success">M - Penerimaan</span>
                        @elseif($ks->jenis_transaksi == 'R')
                            <span class="badge bg-danger">R - Retur Vendor</span>
                        @else
                            <span class="badge bg-primary">K - Penjualan Kasir</span>
                        @endif
                    </td>
                    <td class="text-success fw-bold">+{{ $ks->masuk }}</td>
                    <td class="text-danger fw-bold">-{{ $ks->keluar }}</td>
                    <td class="fw-bold">{{ $ks->stock }}</td>
                </tr>
                @empty
                <tr>
                    <td colspan="7" class="text-center text-muted">Belum ada riwayat pergerakan stok.</td>
                </tr>
                @endforelse
            </tbody>
        </table>
    </div>
</div>
@endsection
