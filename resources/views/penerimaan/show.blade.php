@extends('layouts.app')

@section('content')
@if(session('error'))
    <div class="alert alert-danger">{{ session('error') }}</div>
@endif

<div class="d-flex justify-content-between align-items-center mb-3">
    <div>
        <h3 class="mb-0">Rincian Penerimaan #{{ $terima->idpenerimaan }}</h3>
        <small class="text-muted">
            Referensi: <strong>PO #{{ $terima->idpengadaan }}</strong> | Vendor: <strong>{{ $terima->nama_vendor }} ({{ $terima->badan_hukum }})</strong>
        </small>
    </div>
    <a href="{{ url('/penerimaan') }}" class="btn btn-secondary">&larr; Kembali ke Daftar Penerimaan</a>
</div>

<div class="row">
    <div class="col-md-4">
        <div class="card shadow-sm">
            <div class="card-header bg-success text-white fw-bold">
                Input Barang Fisik yang Diterima
            </div>
            <div class="card-body">
                @if(count($barang_po) > 0)
                <form action="{{ url('/penerimaan/'.$terima->idpenerimaan.'/detail') }}" method="POST">
                    @csrf
                    <div class="mb-3">
                        <label class="form-label">Pilih Barang (Sesuai Sisa PO)</label>
                        <select name="barang_idbarang" class="form-select" required>
                            @foreach($barang_po as $b)
                                <option value="{{ $b->idbarang }}">
                                    {{ $b->nama_barang }} (Sisa PO: {{ $b->sisa_terima }} {{ $b->nama_satuan }} | Harga PO: Rp {{ number_format($b->harga_satuan, 0, ',', '.') }})
                                </option>
                            @endforeach
                        </select>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Jumlah Diterima</label>
                        <input type="number" name="jumlah_terima" class="form-control" min="1" placeholder="Masukkan jumlah datang..." required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Harga Satuan Terima (Rp)</label>
                        <input type="number" name="harga_satuan_terima" class="form-control" min="1" placeholder="Masukkan harga sesuai nota..." required>
                    </div>
                    <button type="submit" class="btn btn-success w-100">
                        + Simpan ke Penerimaan
                    </button>
                </form>
                @else
                <div class="alert alert-info mb-0 text-center">
                    Seluruh barang pada <strong>PO #{{ $terima->idpengadaan }}</strong> sudah diterima secara lengkap!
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
                            <th>Jumlah Diterima</th>
                            <th>Harga Satuan Terima</th>
                            <th>Subtotal Terima</th>
                        </tr>
                    </thead>
                    <tbody>
                        @forelse($detail as $d)
                        <tr>
                            <td>{{ $d->nama_barang }}</td>
                            <td>{{ $d->jumlah_terima }} {{ $d->nama_satuan }}</td>
                            <td>Rp {{ number_format($d->harga_satuan_terima, 0, ',', '.') }}</td>
                            <td class="fw-bold text-success">Rp {{ number_format($d->sub_total_terima, 0, ',', '.') }}</td>
                        </tr>
                        @empty
                        <tr>
                            <td colspan="4" class="text-center text-muted">Belum ada barang yang diinput pada penerimaan ini.</td>
                        </tr>
                        @endforelse
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>
@endsection
