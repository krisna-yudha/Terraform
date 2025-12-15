# Dokumentasi Terraform

Dokumentasi singkat untuk proyek Terraform ini.

## Ringkasan

Proyek ini berisi konfigurasi Terraform untuk infrastruktur sederhana. Berkas utama ada di `main.tf` dan status Terraform disimpan di `terraform.tfstate`.

## Prasyarat

- Terraform (versi 1.0+ direkomendasikan)
- Akses ke provider cloud yang digunakan (credential sudah dikonfigurasi pada environment)

## Struktur Berkas

- `main.tf`: konfigurasi utama Terraform.
- `terraform.tfstate`: file state yang dihasilkan setelah `apply`.
- `terraform.tfstate.backup`: backup state otomatis.

## Langkah Cepat

1. Inisialisasi direktori Terraform:

```powershell
terraform init
```

2. Periksa perubahan yang akan diterapkan:

```powershell
terraform plan
```

3. Terapkan perubahan:

```powershell
terraform apply
```

4. Hapus sumber daya (opsional):

```powershell
terraform destroy
```

## Praktik Keamanan

- Jangan commit `terraform.tfstate` ke repositori publik — berisi informasi sensitif.
- Gunakan backend remote (mis. S3 + DynamoDB, Azure Storage, atau Google Cloud Storage) untuk state bersama.

## Catatan tentang State

File `terraform.tfstate` ada di root sekarang; jika proyek dikembangkan bersama, pertimbangkan mengonfigurasi backend remote untuk menghindari konflik.

## Cara Berkontribusi

- Tambahkan modul atau file konfigurasi baru dengan dokumentasi singkat.
- Jalankan `terraform fmt` sebelum mengajukan pull request.

## Kontak

Untuk pertanyaan terkait konfigurasi, hubungi pemilik repositori.

---

Jika Anda ingin dokumentasi lebih mendetail (variabel, output, provider, contoh penggunaan), beri tahu bagian mana yang mau diperluas.
