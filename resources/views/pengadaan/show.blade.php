@extends('layouts.app')

@section('content')
<div class="d-flex justify-content-between align-items-center mb-3">
    <div>
        <h3 class="mb-0">Rincian Pengadaan #{{ $po->idpengadaan }}</h3>
        <small class="text-muted">Vendor: <strong>{{ $po->nama_vendor }} ({{ $po->badan_hukum }})</strong> | Waktu: {{ $po->waktu_pengadaan }}</small>
    </div>
    <a href="{{ url('/pengadaan') }}" class="btn btn-secondary">&larr; Kembali ke Daftar PO</a>
</div>

<div class="row">
    <div class="col-md-4">
        <div class="card shadow-sm">
            <div class="card-header bg-primary text-white fw-bold">
                Tambah Barang Pesanan
            </div>
            <div class="card-body">
                @if($po->status == 'P')
                <form action="{{ url('/pengadaan/'.$po->idpengadaan.'/detail') }}" method="POST">
                    @csrf
                    <div class="mb-3">
                        <label class="form-label">Pilih Barang (Khusus Vendor Ini)</label>
                        <select name="idbarang" class="form-select" required>
                            @foreach($barang as $b)
                                <option value="{{ $b->idbarang }}">
                                    {{ $b->nama_barang }} - Rp {{ number_format($b->harga_beli, 0, ',', '.') }} / {{ $b->nama_satuan }}
                                </option>
                            @endforeach
                        </select>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Jumlah Pesan</label>
                        <input type="number" name="jumlah" class="form-control" min="1" placeholder="Masukkan jumlah..." required>
                    </div>
                    <button type="submit" class="btn btn-success w-100">
                        + Masukkan ke Daftar Pesanan
                    </button>
                </form>
                @else
                <div class="alert alert-success mb-0 text-center">
                    Pengadaan ini sudah <strong>Selesai</strong> diterima dan tidak dapat diubah lagi.
                </div>
                @endif
            </div>
        </div>
    </div>

    <div class="col-md-8">
        <div class="card shadow-sm">
            <div class="card-body">
                <table class="table table-bordered align-middle">
                    <thead class="table-dark">
                        <tr>
                            <th>Nama Barang</th>
                            <th>Harga Beli Satuan</th>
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
                            <td class="fw-bold">Rp {{ number_format($d->sub_total, 0, ',', '.') }}</td>
                        </tr>
                        @empty
                        <tr>
                            <td colspan="4" class="text-center text-muted">Belum ada barang yang dipilih pada pengadaan ini.</td>
                        </tr>
                        @endforelse
                    </tbody>
                    <tfoot class="table-light fw-bold">
                        <tr>
                            <td colspan="3" class="text-end">Subtotal Nilai:</td>
                            <td>Rp {{ number_format($po->subtotal_nilai, 0, ',', '.') }}</td>
                        </tr>
                        <tr>
                            <td colspan="3" class="text-end">PPN (11%):</td>
                            <td>Rp {{ number_format($po->ppn, 0, ',', '.') }}</td>
                        </tr>
                        <tr class="text-primary fs-5">
                            <td colspan="3" class="text-end">Total Nilai Pengadaan:</td>
                            <td>Rp {{ number_format($po->total_nilai, 0, ',', '.') }}</td>
                        </tr>
                    </tfoot>
                </table>
            </div>
        </div>
    </div>
</div>
@endsection
