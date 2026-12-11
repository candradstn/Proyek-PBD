@extends('layouts.app')

@section('content')
<div class="d-flex justify-content-between align-items-center mb-3">
    <h3>Kelola Data User & Role</h3>
    <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#modalTambahUser">
        + Tambah User
    </button>
</div>

<div class="card shadow-sm">
    <div class="card-body">
        <table class="table table-bordered table-hover align-middle">
            <thead class="table-dark">
                <tr>
                    <th>ID User</th>
                    <th>Username</th>
                    <th>Role / Hak Akses</th>
                    <th class="text-center">Aksi</th>
                </tr>
            </thead>
            <tbody>
                @foreach($users as $u)
                <tr>
                    <td>#{{ $u->iduser }}</td>
                    <td class="fw-bold">
                        {{ $u->username }}
                    </td>
                    <td>
                        @if(strtolower($u->nama_role) == 'super admin')
                            <span class="badge bg-danger">{{ $u->nama_role }}</span>
                        @elseif(strtolower($u->nama_role) == 'admin gudang')
                            <span class="badge bg-warning text-dark">{{ $u->nama_role }}</span>
                        @else
                            <span class="badge bg-info text-dark">{{ $u->nama_role }}</span>
                        @endif
                    </td>
                    <td class="text-center">
                        <button class="btn btn-sm btn-warning" data-bs-toggle="modal" data-bs-target="#modalEditUser{{ $u->iduser }}">
                            Edit
                        </button>
                        @if($u->iduser != session('iduser'))
                        <form action="{{ url('/user/'.$u->iduser) }}" method="POST" class="d-inline" onsubmit="return confirm('Yakin hapus user {{ $u->username }}?')">
                            @csrf
                            @method('DELETE')
                            <button type="submit" class="btn btn-sm btn-danger">Hapus</button>
                        </form>
                        @endif
                    </td>
                </tr>

                <!-- Modal Edit User -->
                <div class="modal fade" id="modalEditUser{{ $u->iduser }}" tabindex="-1">
                    <div class="modal-dialog">
                        <form action="{{ url('/user/'.$u->iduser) }}" method="POST" class="modal-content">
                            @csrf
                            @method('PUT')
                            <div class="modal-header">
                                <h5 class="modal-title">Edit User: {{ $u->username }}</h5>
                                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                            </div>
                            <div class="modal-body">
                                <div class="mb-3">
                                    <label class="form-label">Username</label>
                                    <input type="text" name="username" class="form-control" value="{{ $u->username }}" required>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">Password Baru</label>
                                    <input type="password" name="password" class="form-control" placeholder="Kosongkan jika tidak ingin mengubah password">
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">Role</label>
                                    <select name="idrole" class="form-select" required>
                                        @foreach($roles as $r)
                                            <option value="{{ $r->idrole }}" {{ $u->idrole == $r->idrole ? 'selected' : '' }}>
                                                {{ $r->nama_role }}
                                            </option>
                                        @endforeach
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
            </tbody>
        </table>
    </div>
</div>

<!-- Modal Tambah User -->
<div class="modal fade" id="modalTambahUser" tabindex="-1">
    <div class="modal-dialog">
        <form action="{{ url('/user') }}" method="POST" class="modal-content">
            @csrf
            <div class="modal-header">
                <h5 class="modal-title">Tambah User Baru</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <div class="mb-3">
                    <label class="form-label">Username</label>
                    <input type="text" name="username" class="form-control" placeholder="Contoh: kasir2" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Password</label>
                    <input type="password" name="password" class="form-control" placeholder="Masukkan password..." required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Role</label>
                    <select name="idrole" class="form-select" required>
                        @foreach($roles as $r)
                            <option value="{{ $r->idrole }}">{{ $r->nama_role }}</option>
                        @endforeach
                    </select>
                </div>
            </div>
            <div class="modal-footer">
                <button type="submit" class="btn btn-primary">Simpan User</button>
            </div>
        </form>
    </div>
</div>
@endsection
