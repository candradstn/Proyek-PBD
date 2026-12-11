@extends('layouts.app')

@section('content')
@if(session('error'))
    <div class="alert alert-danger">{{ session('error') }}</div>
@endif

<div class="d-flex justify-content-between align-items-center mb-3">
    <h3>Kasir Penjualan Barang</h3>
    <form action="{{ url('/penjualan') }}" method="POST">
        @csrf
        <button type="submit" class="btn btn-primary">+ Buat Transaksi Penjualan Baru</button>
    </form>
</div>

<div class="card shadow-sm">
    <div class="card-body">
        <table class="table table-bordered table-hover align-middle">
            <thead class="table-dark">
                <tr>
                    <th>No. Struk</th>
                    <th>Waktu Penjualan</th>
                    <th>Margin Dipakai</th>
                    <th>Kasir</th>
                    <th>Subtotal</th>
                    <th>PPN (11%)</th>
                    <th>Total Bayar</th>
                    <th class="text-center">Aksi</th>
                    <th>Delete</th>
                </tr>
            </thead>
            <tbody>
                @forelse($penjualan as $pj)
                <tr>
                    <td>#{{ $pj->idpenjualan }}</td>
                    <td>{{ $pj->waktu_penjualan }}</td>
                    <td><span class="badge bg-info text-dark">{{ $pj->persen_margin }}%</span></td>
                    <td>{{ $pj->kasir }}</td>
                    <td>Rp {{ number_format($pj->subtotal_nilai, 0, ',', '.') }}</td>
                    <td>Rp {{ number_format($pj->ppn, 0, ',', '.') }}</td>
                    <td class="fw-bold text-success">Rp {{ number_format($pj->total_nilai, 0, ',', '.') }}</td>
                    <td class="text-center">
                        <a href="{{ url('/penjualan/'.$pj->idpenjualan) }}" class="btn btn-sm btn-primary">Buka Kasir</a>
                    </td>
                    <td>
                        <form action="{{ url('/penjualan/'.$pj->idpenjualan) }}" method="POST" class="d-inline" onsubmit="return confirm('Yakin hapus struk penjualan ini?')">
                            @csrf @method('DELETE') <button type="submit" class="btn btn-sm btn-danger">Hapus</button>
                        </form>
                    </td>
                </tr>
                @empty
                <tr>
                    <td colspan="8" class="text-center text-muted">Belum ada transaksi penjualan.</td>
                </tr>
                @endforelse
            </tbody>
        </table>
    </div>
</div>
@endsection
