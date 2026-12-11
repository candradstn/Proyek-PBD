@extends('layouts.app')

@section('content')
<div class="d-flex justify-content-between align-items-center mb-3">
    <h3>Data Master Satuan</h3>
    <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#modalTambah">
        + Tambah Satuan
    </button>
</div>

<div class="card shadow-sm">
    <div class="card-body">
        <table class="table table-bordered table-hover align-middle">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Nama Satuan</th>
                    <th class="text-center">Aksi</th>
                    <th>
                        Delete
                    </th>
                </tr>
            </thead>
            <tbody>
                @foreach($satuan as $item)
                <tr>
                    <td>{{ $item->ID }}</td>
                    <td>{{ $item->{'Nama Satuan'} }}</td>
                    <td class="text-center">
                        <button class="btn btn-sm btn-warning" data-bs-toggle="modal" data-bs-target="#modalEdit{{ $item->ID }}">Edit</button>
                    </td>
                    <td>
                        <form action="{{ url('/satuan/'.$item->ID) }}" method="POST" class="d-inline" onsubmit="return confirm('Yakin hapus satuan ini?')"> @csrf @method('DELETE') <button type="submit" class="btn btn-sm btn-danger">Hapus</button> </form>
                    </td>
                </tr>
                @endforeach
            </tbody>
        </table>
    </div>
</div>

@foreach($satuan as $item)
<div class="modal fade" id="modalEdit{{ $item->ID }}" tabindex="-1">
    <div class="modal-dialog">
        <form action="{{ url('/satuan/'.$item->ID) }}" method="POST" class="modal-content">
            @csrf
            @method('PUT')
            <div class="modal-header">
                <h5 class="modal-title">Edit Satuan</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <div class="mb-3">
                    <label class="form-label">Nama Satuan</label>
                    <input type="text" name="nama_satuan" value="{{ $item->{'Nama Satuan'} }}" class="form-control" required>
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
        <form action="{{ url('/satuan') }}" method="POST" class="modal-content">
            @csrf
            <div class="modal-header">
                <h5 class="modal-title">Tambah Satuan Baru</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <div class="mb-3">
                    <label class="form-label">Nama Satuan</label>
                    <input type="text" name="nama_satuan" class="form-control" placeholder="Contoh: Pcs, Box, Pack" required>
                </div>
            </div>
            <div class="modal-footer">
                <button type="submit" class="btn btn-primary">Simpan</button>
            </div>
        </form>
    </div>
</div>
@endsection
