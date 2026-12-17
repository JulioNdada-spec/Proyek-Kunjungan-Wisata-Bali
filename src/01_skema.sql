CREATE TABLE IF NOT EXISTS transaksi_wisata (
  id_transaksi TEXT PRIMARY KEY,
  tanggal_kunjungan TEXT NOT NULL,
  nama_destinasi TEXT NOT NULL,
  jumlah_pengunjung INTEGER NOT NULL CHECK (jumlah_pengunjung > 0),
  harga_tiket REAL NOT NULL CHECK (harga_tiket >= 0),
  total_bayar REAL NOT NULL CHECK (total_bayar >= 0)
);
