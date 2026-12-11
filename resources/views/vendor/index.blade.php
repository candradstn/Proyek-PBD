@extends('layouts.app')

@section('content')
<div class="d-flex justify-content-between align-items-center mb-3">
    <h3>Data Master Vendor</h3>
    <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#modalTambah">
        + Tambah Vendor
    </button>
</div>

<div class="card shadow-sm">
    <div class="card-body">
        <table class="table table-bordered table-hover align-middle">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Nama Vendor</th>
                    <th>Badan Hukum</th>
                    <th class="text-center">Aksi</th>
                    <th>Delete</th>
                </tr>
            </thead>
            <tbody>
                @foreach($vendor as $item)
                <tr>
                    <td>{{ $item->ID }}</td>
                    <td>{{ $item->{'Nama Vendor'} }}</td>
                    <td>{{ $item->{'Badan Hukum'} }}</td>
                    <td class="text-center">
                        <button class="btn btn-sm btn-warning" data-bs-toggle="modal" data-bs-target="#modalEdit{{ $item->ID }}">Edit</button>
                    </td>
                    <td>
                        <form action="{{ url('/vendor/'.$item->ID) }}" method="POST" class="d-inline" onsubmit="return confirm('Yakin hapus Vendor ini?')"> @csrf @method('DELETE') <button type="submit" class="btn btn-sm btn-danger">Hapus</button> </form>
                    </td>
                </tr>
                @endforeach
            </tbody>
        </table>
    </div>
</div>

@foreach($vendor as $item)
<div class="modal fade" id="modalEdit{{ $item->ID }}" tabindex="-1">
    <div class="modal-dialog">
        <form action="{{ url('/vendor/'.$item->ID) }}" method="POST" class="modal-content">
            @csrf
            @method('PUT')
            <div class="modal-header">
                <h5 class="modal-title">Edit Vendor</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <div class="mb-3">
                    <label class="form-label">Nama Vendor</label>
                    <input type="text" name="nama_vendor" value="{{ $item->{'Nama Vendor'} }}" class="form-control" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Badan Hukum</label>
                    <select name="badan_hukum" class="form-select" required>
                        <option value="PT" {{ $item->{'Badan Hukum'} == 'PT' ? 'selected' : '' }}>PT</option>
                        <option value="CV" {{ $item->{'Badan Hukum'} == 'CV' ? 'selected' : '' }}>CV</option>
                        <option value="UD" {{ $item->{'Badan Hukum'} == 'UD' ? 'selected' : '' }}>UD</option>
                        <option value="Lainnya" {{ $item->{'Badan Hukum'} == 'Lainnya' ? 'selected' : '' }}>Lainnya</option>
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
        <form action="{{ url('/vendor') }}" method="POST" class="modal-content">
            @csrf
            <div class="modal-header">
                <h5 class="modal-title">Tambah Vendor Baru</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <div class="mb-3">
                    <label class="form-label">Nama Vendor</label>
                    <input type="text" name="nama_vendor" class="form-control" placeholder="Contoh: Indofood" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Badan Hukum</label>
                    <select name="badan_hukum" class="form-select" required>
                        <option value="PT">PT</option>
                        <option value="CV">CV</option>
                        <option value="UD">UD</option>
                        <option value="Lainnya">Lainnya</option>
                    </select>
                </div>
            </div>
            <div class="modal-footer">
                <button type="submit" class="btn btn-primary">Simpan</button>
            </div>
        </form>
    </div>
</div>
@endsection
