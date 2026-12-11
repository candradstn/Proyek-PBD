@extends('layouts.app')

@section('content')
@if(session('error'))
    <div class="alert alert-danger">{{ session('error') }}</div>
@endif

<div class="d-flex justify-content-between align-items-center mb-3">
    <div>
        <h3 class="mb-0">Kasir Struk #{{ $nota->idpenjualan }}</h3>
        <small class="text-muted">Margin Aktif: <strong>{{ $nota->persen_margin }}%</strong> | Kasir: {{ $nota->kasir }}</small>
    </div>
    <a href="{{ url('/penjualan') }}" class="btn btn-secondary">&larr; Selesai / Kembali</a>
</div>

<div class="row">
    <div class="col-md-5">
        <div class="card shadow-sm">
            <div class="card-header bg-primary text-white fw-bold">Pilih Barang Jual</div>
            <div class="card-body">
                @if(count($barang) > 0)
                <form action="{{ url('/penjualan/'.$nota->idpenjualan.'/detail') }}" method="POST">
                    @csrf
                    <div class="mb-3">
                        <label class="form-label">Barang Tersedia (Harga Sudah Termasuk Margin)</label>
                        <select name="idbarang" class="form-select" required>
                            @foreach($barang as $b)
                                <option value="{{ $b->idbarang }}">
                                    {{ $b->nama_barang }} - Rp {{ number_format($b->harga_jual, 0, ',', '.') }} (Stok: {{ $b->stok }})
                                </option>
                            @endforeach
                        </select>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Jumlah Beli</label>
                        <input type="number" name="jumlah" class="form-control" min="1" placeholder="Masukkan jumlah..." required>
                    </div>
                    <button type="submit" class="btn btn-primary w-100">+ Masukkan ke Struk</button>
                </form>
                @else
                <div class="alert alert-warning mb-0 text-center">
                    Tidak ada barang yang memiliki stok di gudang saat ini. Silakan lakukan Pengadaan dan Penerimaan terlebih dahulu.
                </div>
                @endif
            </div>
        </div>
    </div>

    <div class="col-md-7">
        <div class="card shadow-sm">
            <div class="card-body">
                <table class="table table-bordered align-middle">
                    <thead class="table-dark">
                        <tr>
                            <th>Nama Barang</th>
                            <th>Harga Jual (+Margin)</th>
                            <th>Jumlah</th>
                            <th>Subtotal</th>
                        </tr>
                    </thead>
                    <tbody>
                        @forelse($detail as $d)
                        <tr>
                            <td>{{ $d->nama_barang }}</td>
                            <td>Rp {{ number_format($d->harga_satuan, 0, ',', '.') }}</td>
                            <td>{{ $d->jumlah }} {{ $d->nama_satuan }}</td>
                            <td class="fw-bold">Rp {{ number_format($d->subtotal, 0, ',', '.') }}</td>
                        </tr>
                        @empty
                        <tr>
                            <td colspan="4" class="text-center text-muted">Belum ada barang pada struk ini.</td>
                        </tr>
                        @endforelse
                    </tbody>
                    <tfoot class="table-light fw-bold">
                        <tr>
                            <td colspan="3" class="text-end">Subtotal:</td>
                            <td>Rp {{ number_format($nota->subtotal_nilai, 0, ',', '.') }}</td>
                        </tr>
                        <tr>
                            <td colspan="3" class="text-end">PPN (11%):</td>
                            <td>Rp {{ number_format($nota->ppn, 0, ',', '.') }}</td>
                        </tr>
                        <tr class="text-success fs-5">
                            <td colspan="3" class="text-end">Total Bayar:</td>
                            <td>Rp {{ number_format($nota->total_nilai, 0, ',', '.') }}</td>
                        </tr>
                    </tfoot>
                </table>
            </div>
        </div>
    </div>
</div>
@endsection
