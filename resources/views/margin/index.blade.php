@extends('layouts.app')

@section('content')
<div class="d-flex justify-content-between align-items-center mb-3">
    <h3>Data Master Margin Penjualan</h3>
    <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#modalTambah">
        + Tambah Margin
    </button>
</div>

<div class="card shadow-sm">
    <div class="card-body">
        <table class="table table-bordered table-hover align-middle">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Persen Margin</th>
                    <th>Status</th>
                    <th>Waktu Dibuat</th>
                    <th>Dibuat Oleh</th>
                    <th class="text-center">Aksi</th>
                    <th>Delete  </th>
                </tr>
            </thead>
            <tbody>
                @foreach($margin as $item)
                <tr>
                    <td>{{ $item->ID }}</td>
                    <td class="fw-bold text-success">{{ $item->{'Persen Margin'} }}%</td>
                    <td>
                        <span class="badge {{ $item->{'Status Margin'} == 1 ? 'bg-success' : 'bg-danger' }}">
                            {{ $item->{'Status Margin'} == 1 ? 'Aktif' : 'Nonaktif' }}
                        </span>
                    </td>
                    <td>{{ $item->{'Waktu Dibuat'} }}</td>
                    <td>{{ $item->{'Dibuat Oleh'} }}</td>
                    <td class="text-center">
                        <button class="btn btn-sm btn-warning" data-bs-toggle="modal" data-bs-target="#modalEdit{{ $item->ID }}">Edit</button>
                    </td>
                    <td>
                        <form action="{{ url('/margin/'.$item->ID) }}" method="POST" class="d-inline" onsubmit="return confirm('Yakin hapus margin ini?')"> @csrf @method('DELETE') <button type="submit" class="btn btn-sm btn-danger">Hapus</button> </form>
                    </td>
                </tr>
                @endforeach
            </tbody>
        </table>
    </div>
</div>

@foreach($margin as $item)
<div class="modal fade" id="modalEdit{{ $item->ID }}" tabindex="-1">
    <div class="modal-dialog">
        <form action="{{ url('/margin/'.$item->ID) }}" method="POST" class="modal-content">
            @csrf
            @method('PUT')
            <div class="modal-header">
                <h5 class="modal-title">Edit Margin</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <div class="mb-3">
                    <label class="form-label">Persen Margin (%)</label>
                    <input type="number" step="0.01" name="persen" value="{{ $item->{'Persen Margin'} }}" class="form-control" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Status Margin</label>
                    <select name="status" class="form-select" required>
                        <option value="1" {{ $item->{'Status Margin'} == 1 ? 'selected' : '' }}>Aktif</option>
                        <option value="0" {{ $item->{'Status Margin'} == 0 ? 'selected' : '' }}>Nonaktif</option>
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

<div class="modal fade" id="modalTambah" tabindex="-1">
    <div class="modal-dialog">
        <form action="{{ url('/margin') }}" method="POST" class="modal-content">
            @csrf
            <div class="modal-header">
                <h5 class="modal-title">Tambah Margin Baru</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <div class="mb-3">
                    <label class="form-label">Persen Margin (%)</label>
                    <input type="number" step="0.01" name="persen" class="form-control" placeholder="Contoh: 25 untuk margin 25%" required>
                </div>
            </div>
            <div class="modal-footer">
                <button type="submit" class="btn btn-primary">Simpan</button>
            </div>
        </form>
    </div>
</div>
@endsection
