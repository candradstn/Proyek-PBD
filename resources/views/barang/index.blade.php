@extends('layouts.app')

@section('content')
@php
    $bukanKasir = strtolower(trim(session('nama_role', ''))) !== 'kasir';
    $labelJenis = [
        'M' => 'Makanan/Minuman',
        'O' => 'Obat-obatan',
        'A' => 'ATK',
        'P' => 'Perabotan'
    ];
@endphp

<div class="d-flex justify-content-between align-items-center mb-3">
    <h3>Data Master Barang</h3>
    @if($bukanKasir)
        <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#modalTambahBarang">
            + Tambah Barang
        </button>
    @endif
</div>

<div class="card shadow-sm">
    <div class="card-body">
        <table class="table table-bordered table-hover align-middle">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Nama Barang</th>
                    <th>Jenis</th>
                    <th>Satuan</th>
                    <th>Harga Dasar</th>
                    <th>Harga Jual (+Margin)</th>
                    <th>Stok Tersedia</th>
                    <th>Status</th>
                    @if($bukanKasir)
                        <th class="text-center">Aksi</th>
                    @endif
                </tr>
            </thead>
            <tbody>
                @foreach($barang as $item)
                <tr>
                    <td>{{ $item->idbarang }}</td>
                    <td>{{ $item->nama }}</td>
                    <td>{{ $labelJenis[$item->jenis] ?? $item->jenis }}</td>
                    <td>{{ $item->nama_satuan }}</td>
                    <td>Rp {{ number_format($item->harga_dasar, 0, ',', '.') }}</td>
                    <td class="text-success fw-bold">Rp {{ number_format($item->harga_jual_margin, 0, ',', '.') }}</td>
                    <td>
                        <span class="badge bg-info text-dark">{{ $item->stok_tersedia }}</span>
                    </td>
                    <td>
                        <span class="badge {{ $item->status == 1 ? 'bg-success' : 'bg-secondary' }}">
                            {{ $item->status == 1 ? 'Aktif' : 'Nonaktif' }}
                        </span>
                    </td>
                    @if($bukanKasir)
                    <td class="text-center">
                        <button class="btn btn-sm btn-warning" data-bs-toggle="modal" data-bs-target="#modalEditBarang{{ $item->idbarang }}">
                            Edit
                        </button>
                        <form action="{{ url('/barang/'.$item->idbarang) }}" method="POST" class="d-inline" onsubmit="return confirm('Yakin hapus barang {{ $item->nama }}?')">
                            @csrf
                            @method('DELETE')
                            <button type="submit" class="btn btn-sm btn-danger">Hapus</button>
                        </form>
                    </td>
                    @endif
                </tr>
                @endforeach
            </tbody>
        </table>
    </div>
</div>

@if($bukanKasir)
    @foreach($barang as $item)
    <div class="modal fade" id="modalEditBarang{{ $item->idbarang }}" tabindex="-1">
        <div class="modal-dialog">
            <form action="{{ url('/barang/'.$item->idbarang) }}" method="POST" class="modal-content">
                @csrf
                @method('PUT')
                <div class="modal-header">
                    <h5 class="modal-title">Edit Barang: {{ $item->nama }}</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label">Nama Barang</label>
                        <input type="text" name="nama" class="form-control" value="{{ $item->nama }}" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Jenis Barang</label>
                        <select name="jenis" class="form-select" required>
                            @if(!array_key_exists($item->jenis, $labelJenis))
                                <option value="{{ $item->jenis }}" selected>{{ $item->jenis }}</option>
                            @endif
                            @foreach($labelJenis as $kode => $namaJenis)
                                <option value="{{ $kode }}" {{ $item->jenis == $kode ? 'selected' : '' }}>
                                    {{ $kode }} - {{ $namaJenis }}
                                </option>
                            @endforeach
                        </select>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Satuan</label>
                        <select name="idsatuan" class="form-select" required>
                            @foreach($satuan as $s)
                                <option value="{{ $s->idsatuan }}" {{ $item->nama_satuan == $s->nama_satuan ? 'selected' : '' }}>
                                    {{ $s->nama_satuan }}
                                </option>
                            @endforeach
                        </select>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Harga Dasar (Rp)</label>
                        <input type="number" name="harga" class="form-control" value="{{ $item->harga_dasar }}" min="0" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Status</label>
                        <select name="status" class="form-select" required>
                            <option value="1" {{ $item->status == 1 ? 'selected' : '' }}>Aktif</option>
                            <option value="0" {{ $item->status == 0 ? 'selected' : '' }}>Nonaktif</option>
                        </select>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="submit" class="btn btn-primary">Simpan Perubahan</button>
                </div>
            </form>
        </div>
    </div>
    @endforeach

    <div class="modal fade" id="modalTambahBarang" tabindex="-1">
        <div class="modal-dialog">
            <form action="{{ url('/barang') }}" method="POST" class="modal-content">
                @csrf
                <div class="modal-header">
                    <h5 class="modal-title">Tambah Barang Baru</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label">Nama Barang</label>
                        <input type="text" name="nama" class="form-control" placeholder="Contoh: Pulpen Hitam" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Jenis Barang</label>
                        <select name="jenis" class="form-select" required>
                            @foreach($labelJenis as $kode => $namaJenis)
                                <option value="{{ $kode }}">{{ $kode }} - {{ $namaJenis }}</option>
                            @endforeach
                        </select>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Satuan</label>
                        <select name="idsatuan" class="form-select" required>
                            @foreach($satuan as $s)
                                <option value="{{ $s->idsatuan }}">{{ $s->nama_satuan }}</option>
                            @endforeach
                        </select>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Harga Dasar (Rp)</label>
                        <input type="number" name="harga" class="form-control" min="0" placeholder="Contoh: 5000" required>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="submit" class="btn btn-primary">Simpan Barang</button>
                </div>
            </form>
        </div>
    </div>
@endif
@endsection
