-- Ringkasan pengunjung dan pendapatan per destinasi
SELECT nama_destinasi,
       SUM(jumlah_pengunjung) AS total_pengunjung,
       SUM(total_bayar) AS total_pendapatan
FROM transaksi_wisata
GROUP BY nama_destinasi
ORDER BY total_pendapatan DESC;

-- Ringkasan kunjungan per tanggal
SELECT tanggal_kunjungan, SUM(jumlah_pengunjung) AS total_pengunjung
FROM transaksi_wisata
GROUP BY tanggal_kunjungan
ORDER BY tanggal_kunjungan;
