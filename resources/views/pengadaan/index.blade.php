@extends('layouts.app')

@section('content')
<div class="d-flex justify-content-between align-items-center mb-3">
    <h3>Data Transaksi Pengadaan (PO)</h3>
    <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#modalTambahPO">
        + Buat Pengadaan Baru
    </button>
</div>

<div class="card shadow-sm">
    <div class="card-body">
        <table class="table table-bordered table-hover align-middle">
            <thead class="table-dark">
                <tr>
                    <th>ID PO</th>
                    <th>Waktu</th>
                    <th>Nama Vendor</th>
                    <th>Dibuat Oleh</th>
                    <th>Subtotal</th>
                    <th>PPN (11%)</th>
                    <th>Total Nilai</th>
                    <th>Status</th>
                    <th class="text-center">Aksi</th>
                    <th>Delete</th>
                </tr>
            </thead>
            <tbody>
                @foreach($pengadaan as $p)
                <tr>
                    <td>#{{ $p->idpengadaan }}</td>
                    <td>{{ $p->waktu_pengadaan }}</td>
                    <td>{{ $p->nama_vendor }} ({{ $p->badan_hukum }})</td>
                    <td>{{ $p->dibuat_oleh }}</td>
                    <td>Rp {{ number_format($p->subtotal_nilai, 0, ',', '.') }}</td>
                    <td>Rp {{ number_format($p->ppn, 0, ',', '.') }}</td>
                    <td class="fw-bold text-primary">Rp {{ number_format($p->total_nilai, 0, ',', '.') }}</td>
                    <td>
                        <span class="badge {{ $p->status == 'P' ? 'bg-warning text-dark' : 'bg-success' }}">
                            {{ $p->status == 'P' ? 'Proses' : 'Selesai' }}
                        </span>
                    </td>
                    <td class="text-center">
                        <a href="{{ url('/pengadaan/'.$p->idpengadaan) }}" class="btn btn-sm btn-info">
                            Detail / Pilih Barang
                        </a>
                    </td>
                    <td>
                        @if($p->status == 'P')
                        <form action="{{ url('/pengadaan/'.$p->idpengadaan) }}" method="POST" class="d-inline" onsubmit="return confirm('Yakin hapus nota PO ini?')">
                            @csrf @method('DELETE') <button type="submit" class="btn btn-sm btn-danger">Hapus</button>
                        </form>
                        @endif
                    </td>
                </tr>
                @endforeach
            </tbody>
        </table>
    </div>
</div>

<div class="modal fade" id="modalTambahPO" tabindex="-1">
    <div class="modal-dialog">
        <form action="{{ url('/pengadaan') }}" method="POST" class="modal-content">
            @csrf
            <div class="modal-header">
                <h5 class="modal-title">Buat Pengadaan Baru</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <div class="mb-3">
                    <label class="form-label">Pilih Vendor Tujuan</label>
                    <select name="vendor_idvendor" class="form-select" required>
                        @foreach($vendor as $v)
                            <option value="{{ $v->idvendor }}">
                                {{ $v->nama_vendor }} ({{ $v->badan_hukum }})
                            </option>
                        @endforeach
                    </select>
                </div>
            </div>
            <div class="modal-footer">
                <button type="submit" class="btn btn-primary">Lanjut Pilih Barang &rarr;</button>
            </div>
        </form>
    </div>
</div>
@endsection
