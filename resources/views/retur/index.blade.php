@extends('layouts.app')

@section('content')
<div class="d-flex justify-content-between align-items-center mb-3">
    <h3>Data Transaksi Retur Barang</h3>
    <button class="btn btn-danger" data-bs-toggle="modal" data-bs-target="#modalTambahRetur">
        + Buat Retur dari Penerimaan
    </button>
</div>

<div class="card shadow-sm">
    <div class="card-body">
        <table class="table table-bordered table-hover align-middle">
            <thead class="table-dark">
                <tr>
                    <th>ID Retur</th>
                    <th>Waktu Retur</th>
                    <th>Ref Penerimaan & PO</th>
                    <th>Vendor Tujuan</th>
                    <th>Petugas</th>
                    <th class="text-center">Aksi</th>
                    <th>Delete</th>
                </tr>
            </thead>
            <tbody>
                @forelse($retur as $r)
                <tr>
                    <td>#{{ $r->idretur }}</td>
                    <td>{{ $r->waktu_retur }}</td>
                    <td>
                        <span class="badge bg-success">Terima #{{ $r->idpenerimaan }}</span>
                        <span class="badge bg-secondary">PO #{{ $r->idpengadaan }}</span>
                    </td>
                    <td>{{ $r->nama_vendor }} ({{ $r->badan_hukum }})</td>
                    <td>{{ $r->dibuat_oleh }}</td>
                    <td class="text-center">
                        <a href="{{ url('/retur/'.$r->idretur) }}" class="btn btn-sm btn-warning">
                            Detail / Input Barang Cacat
                        </a>
                    </td>
                    <td>
                        <form action="{{ url('/retur/'.$r->idretur) }}" method="POST" class="d-inline" onsubmit="return confirm('Yakin hapus dokumen retur ini?')">
                            @csrf @method('DELETE')<button type="submit" class="btn btn-sm btn-danger">Hapus</button>
                        </form>
                    </td>
                </tr>
                @empty
                <tr>
                    <td colspan="6" class="text-center text-muted">Belum ada data transaksi retur.</td>
                </tr>
                @endforelse
            </tbody>
        </table>
    </div>
</div>

<div class="modal fade" id="modalTambahRetur" tabindex="-1">
    <div class="modal-dialog">
        <form action="{{ url('/retur') }}" method="POST" class="modal-content">
            @csrf
            <div class="modal-header">
                <h5 class="modal-title">Buat Retur Barang</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <div class="mb-3">
                    <label class="form-label">Pilih Dokumen Penerimaan</label>
                    <select name="idpenerimaan" class="form-select" required>
                        @foreach($penerimaan as $pr)
                            <option value="{{ $pr->idpenerimaan }}">
                                Penerimaan #{{ $pr->idpenerimaan }} (PO #{{ $pr->idpengadaan }} - {{ $pr->nama_vendor }})
                            </option>
                        @endforeach
                    </select>
                </div>
            </div>
            <div class="modal-footer">
                <button type="submit" class="btn btn-danger">Lanjut Pilih Barang Cacat &rarr;</button>
            </div>
        </form>
    </div>
</div>
@endsection
