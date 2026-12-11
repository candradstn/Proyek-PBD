@extends('layouts.app')

@section('content')
@if(session('error'))
    <div class="alert alert-danger">{{ session('error') }}</div>
@endif

<div class="d-flex justify-content-between align-items-center mb-3">
    <div>
        <h3 class="mb-0">Rincian Retur #{{ $retur->idretur }}</h3>
        <small class="text-muted">
            Ref: <strong>Penerimaan #{{ $retur->idpenerimaan }} (PO #{{ $retur->idpengadaan }})</strong> | Vendor: <strong>{{ $retur->nama_vendor }} ({{ $retur->badan_hukum }})</strong>
        </small>
    </div>
    <a href="{{ url('/retur') }}" class="btn btn-secondary">&larr; Kembali ke Daftar Retur</a>
</div>

<div class="row">
    <div class="col-md-4">
        <div class="card shadow-sm">
            <div class="card-header bg-danger text-white fw-bold">
                Input Barang yang Dikembalikan
            </div>
            <div class="card-body">
                @if(count($barang_terima) > 0)
                <form action="{{ url('/retur/'.$retur->idretur.'/detail') }}" method="POST">
                    @csrf
                    <div class="mb-3">
                        <label class="form-label">Pilih Barang dari Penerimaan Ini</label>
                        <select name="iddetail_penerimaan" class="form-select" required>
                            @foreach($barang_terima as $bt)
                                <option value="{{ $bt->iddetail_penerimaan }}">
                                    {{ $bt->nama_barang }} (Bisa Diretur: {{ $bt->sisa_retur }} {{ $bt->nama_satuan }})
                                </option>
                            @endforeach
                        </select>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Jumlah Diretur</label>
                        <input type="number" name="jumlah" class="form-control" min="1" placeholder="Masukkan jumlah cacat..." required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Alasan Retur</label>
                        <input type="text" name="alasan" class="form-control" placeholder="Contoh: Kemasan rusak / cacat produksi" required>
                    </div>
                    <button type="submit" class="btn btn-danger w-100">
                        + Simpan Retur Barang
                    </button>
                </form>
                @else
                <div class="alert alert-info mb-0 text-center">
                    Tidak ada sisa barang yang dapat diretur dari <strong>Penerimaan #{{ $retur->idpenerimaan }}</strong>.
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
                            <th>Jumlah Diretur</th>
                            <th>Alasan Pengembalian</th>
                        </tr>
                    </thead>
                    <tbody>
                        @forelse($detail as $d)
                        <tr>
                            <td>{{ $d->nama_barang }}</td>
                            <td class="fw-bold text-danger">{{ $d->jumlah }} {{ $d->nama_satuan }}</td>
                            <td>{{ $d->alasan }}</td>
                        </tr>
                        @empty
                        <tr>
                            <td colspan="3" class="text-center text-muted">Belum ada barang yang diretur pada dokumen ini.</td>
                        </tr>
                        @endforelse
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>
@endsection
