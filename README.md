# PROYEK KUNJUNGAN WISATA BALI
## Dari Data Mentah sampai Dataset Final

**Mata Kuliah:** BIFP-243 Akuisisi dan Manajemen Data  
**Program Studi:** Informatika – INSTIKI  
**Dosen Pengampu:** Dr. I Gede Totok Suryawan, S.Kom., M.T.  
**Nama:** Maryo Julio Rusbugowa Ndada  
**NIM:** 2501010227  
**Kelas:** F

---

## 1. Deskripsi Proyek

Proyek Kunjungan Wisata Bali merupakan kegiatan praktikum mata kuliah Akuisisi dan Manajemen Data. Proyek ini bertujuan untuk mempelajari proses pengolahan data, mulai dari data mentah hingga menghasilkan dataset final dan database SQLite.

Seluruh data yang digunakan dalam proyek ini merupakan data contoh fiktif untuk keperluan praktikum dan tidak memuat data pribadi.

## 2. Kondisi Awal Proyek

Pada kondisi awal, hanya folder `data/raw/` yang sudah berisi data. Sementara itu, folder lainnya masih kosong dan akan terisi secara otomatis setelah setiap notebook dijalankan sesuai urutan.

### Struktur Folder Proyek

```text
Proyek_Kunjungan_Wisata_Bali/
│
├── data/
│   ├── raw/
│   │   ├── transaksi_wisata_raw_2026-12-11.csv
│   │   ├── transaksi_wisata_raw_2026-12-11.provenance.json
│   │   └── event_budaya_latihan.csv
│   │
│   ├── interim/
│   ├── processed/
│   └── final/
│
├── docs/
│   └── erd_contoh.png
│
├── src/
│   ├── 01_skema.sql
│   ├── 02_...
│   ├── 03_...
│   └── 04_query_analitik.sql
│
├── notebooks/
│   ├── 08_cleaning.ipynb
│   ├── 09_transformasi.ipynb
│   ├── 10_dataset_final.ipynb
│   └── 11_sqlite.ipynb
│
├── reports/
│   └── figures/
│
└── logs/
```

Keterangan:
- `data/raw/` berisi data mentah yang tidak boleh diubah.
- `data/interim/` menyimpan hasil pembersihan data.
- `data/processed/` menyimpan data yang sudah melalui proses transformasi.
- `data/final/` menyimpan dataset akhir dan database SQLite.
- `docs/` berisi dokumentasi proyek.
- `src/` berisi file SQL.
- `notebooks/` berisi empat notebook untuk proses pengolahan data.
- `reports/figures/` digunakan untuk menyimpan gambar atau visualisasi hasil proyek.
- `logs/` digunakan untuk menyimpan catatan proses pengerjaan.

## 3. Urutan Pelaksanaan Proyek

Proses pengerjaan proyek dilakukan menggunakan empat notebook yang harus dijalankan secara berurutan.

| No. | Notebook | Masukan | Keluaran Utama |
|---|---|---|---|
| 1 | `08_cleaning.ipynb` | Data mentah dari folder `data/raw/` | `transaksi_bersih.csv` sebanyak 60 baris dan `cleaning_log.csv` |
| 2 | `09_transformasi.ipynb` | `transaksi_bersih.csv` | `transaksi_transformed.csv` sebanyak 26 kolom, data wide dan long, `mapping_kategori.json`, serta `scaler_params.json` |
| 3 | `10_dataset_final.ipynb` | `transaksi_transformed.csv` | Dataset final versi `v1.0.0` dan `v1.0.1`, `data_dictionary.csv`, `metadata.json`, dan `CHANGELOG.md` |
| 4 | `11_sqlite.ipynb` | Dataset final versi `v1.0.1` | Database `kunjungan_wisata.db` dan `hasil_uji_constraint.csv` |

### Penjelasan Setiap Tahapan

**1. Data Cleaning**

Tahap pertama dilakukan menggunakan notebook `08_cleaning.ipynb`. Proses ini bertujuan untuk membersihkan data mentah, menghapus data duplikat, serta melakukan validasi tanggal, nilai wajib, data numerik, dan kategori. Hasil akhirnya adalah data bersih sebanyak 60 baris.

**2. Transformasi Data**

Tahap kedua menggunakan notebook `09_transformasi.ipynb`. Pada tahap ini dilakukan pembentukan fitur turunan, encoding kategori, serta penyusunan data dalam bentuk wide dan long. Hasil transformasi menghasilkan dataset dengan 26 kolom.

**3. Pembuatan Dataset Final**

Tahap ketiga menggunakan notebook `10_dataset_final.ipynb`. Data hasil transformasi disusun menjadi dataset final dengan dua versi, yaitu `v1.0.0` dan `v1.0.1`. Pada tahap ini juga dibuat dokumentasi berupa data dictionary, metadata, dan changelog.

**4. Pembuatan Database SQLite**

Tahap terakhir menggunakan notebook `11_sqlite.ipynb`. Data final versi `v1.0.1` dimasukkan ke dalam database SQLite. Selanjutnya dilakukan pengujian constraint untuk memastikan struktur dan aturan database berjalan dengan baik.

## 4. Langkah Menjalankan Proyek Menggunakan Google Colab dan Google Drive

Berikut langkah-langkah untuk menjalankan proyek menggunakan Google Colab:

1. Ekstrak file ZIP proyek yang sudah disediakan.
2. Unggah folder `Proyek_Kunjungan_Wisata_Bali` ke Google Drive, misalnya ke dalam folder `My Drive/DAM/`.
3. Buka folder `notebooks/` melalui Google Drive.
4. Klik kanan pada notebook yang ingin dijalankan, kemudian pilih **Open with Google Colaboratory**.
5. Pada sel Langkah 0, sesuaikan variabel `FOLDER_PROYEK` dengan lokasi folder proyek di Google Drive.
6. Jalankan sel pertama dan berikan izin akses Google Drive apabila diminta.
7. Jalankan setiap sel kode secara berurutan.
8. Setelah proses selesai, periksa folder keluaran untuk memastikan file hasil pengolahan data sudah tersimpan.

Contoh lokasi folder proyek:

```python
FOLDER_PROYEK = "/content/drive/MyDrive/DAM/Proyek_Kunjungan_Wisata_Bali"
```

### Menjalankan Menggunakan Jupyter, Anaconda, atau VS Code

Apabila menggunakan Jupyter, Anaconda, atau VS Code, notebook dapat dibuka langsung dari folder `notebooks/`. Pengaturan lokasi proyek pada Langkah 0 perlu disesuaikan dengan lingkungan kerja yang digunakan. Perintah khusus Google Colab pada sel tersebut tidak digunakan di luar Colab.

## 5. Aturan dan Ketentuan Proyek

Dalam pelaksanaan proyek, terdapat beberapa aturan yang harus diperhatikan:

1. **Data mentah tidak boleh diubah.** Folder `data/raw/` bersifat read-only sehingga file di dalamnya tidak boleh diedit atau ditimpa.
2. **Checksum harus tetap terjaga.** Nilai checksum yang terdapat pada file provenance digunakan untuk membuktikan bahwa data mentah tidak mengalami perubahan.
3. **Keamanan informasi.** Dilarang menuliskan API key atau password secara langsung di dalam notebook.
4. **Penamaan file harus konsisten.** Nama file menggunakan huruf kecil dan garis bawah (*underscore*).
5. **Format tanggal data mentah.** File data mentah harus menggunakan format tanggal `YYYY-MM-DD`.
6. **Penomoran versi dataset final.** Dataset final harus menggunakan format versi `vX.Y.Z`, contohnya `v1.0.0` dan `v1.0.1`.

## 6. Penutup

Melalui proyek ini, mahasiswa diharapkan dapat memahami tahapan pengelolaan data secara sistematis, mulai dari data mentah, pembersihan data, transformasi data, pembuatan dataset final, hingga penyimpanan data ke dalam database SQLite.

Seluruh proses tersebut dilakukan menggunakan notebook Python dan Google Colab dengan penyimpanan hasil pada Google Drive. Dengan mengikuti tahapan dan ketentuan yang telah ditetapkan, proyek dapat diselesaikan secara terstruktur dan menghasilkan dataset yang
