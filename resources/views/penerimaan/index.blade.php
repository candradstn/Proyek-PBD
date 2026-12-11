@extends('layouts.app')

@section('content')
<div class="d-flex justify-content-between align-items-center mb-3">
    <h3>Data Transaksi Penerimaan Barang</h3>
    <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#modalTambahTerima">
        + Buat Penerimaan dari PO
    </button>
</div>

<div class="card shadow-sm">
    <div class="card-body">
        <table class="table table-bordered table-hover align-middle">
            <thead class="table-dark">
                <tr>
                    <th>ID Terima</th>
                    <th>Waktu Terima</th>
                    <th>Ref No. PO</th>
                    <th>Vendor</th>
                    <th>Diterima Oleh</th>
                    <th>Status</th>
                    <th>Aksi</th>
                    <th>Delete</th> 
                </tr>
            </thead>
            <tbody>
                @foreach($penerimaan as $pr)
                <tr>
                    <td>#{{ $pr->idpenerimaan }}</td>
                    <td>{{ $pr->waktu_penerimaan }}</td>
                    <td><span class="badge bg-secondary">PO #{{ $pr->idpengadaan }}</span></td>
                    <td>{{ $pr->nama_vendor }} ({{ $pr->badan_hukum }})</td>
                    <td>{{ $pr->diterima_oleh }}</td>
                    <td>
                        <span class="badge bg-success">
                            {{ $pr->status == 'D' ? 'Diterima' : $pr->status }}
                        </span>
                    </td>
                    <td class="text-center">
                        <a href="{{ url('/penerimaan/'.$pr->idpenerimaan) }}" class="btn btn-sm btn-info">
                            Detail / Input Barang Datang
                        </a>
                    </td>
                    <td>
                        <form action="{{ url('/penerimaan/'.$pr->idpenerimaan) }}" method="POST" class="d-inline" onsubmit="return confirm('Yakin hapus dokumen penerimaan ini?')">
                            @csrf @method('DELETE') <button type="submit" class="btn btn-sm btn-danger">Hapus</button>
                        </form>
                    </td>
                </tr>
                @endforeach
            </tbody>
        </table>
    </div>
</div>

<div class="modal fade" id="modalTambahTerima" tabindex="-1">
    <div class="modal-dialog">
        <form action="{{ url('/penerimaan') }}" method="POST" class="modal-content">
            @csrf
            <div class="modal-header">
                <h5 class="modal-title">Buat Penerimaan Barang</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <div class="mb-3">
                    <label class="form-label">Pilih Nomor Pengadaan (PO)</label>
                    <select name="idpengadaan" class="form-select" required>
                        @foreach($pengadaan as $po)
                            <option value="{{ $po->idpengadaan }}">
                                PO #{{ $po->idpengadaan }} - {{ $po->nama_vendor }} (Total: Rp {{ number_format($po->total_nilai, 0, ',', '.') }})
                            </option>
                        @endforeach
                    </select>
                </div>
            </div>
            <div class="modal-footer">
                <button type="submit" class="btn btn-primary">Lanjut Terima Barang &rarr;</button>
            </div>
        </form>
    </div>
</div>
@endsection
