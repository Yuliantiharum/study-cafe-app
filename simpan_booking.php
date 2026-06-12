<?php
error_reporting(E_ALL);
// เชื่อมต่อกับไฟล์ฐานข้อมูลที่คุณมีอยู่แล้ว
include 'koneksi.php';

// รับค่าที่ส่งมาจากหน้าฟอร์ม (ต้องตรงกับ name="..." ใน HTML ของคุณ)
$nama = $_POST['nama_mahasiswa']; 
$cafe = $_POST['nama_cafe'];
$kursi = $_POST['nomor_kursi'];
$waktu = $_POST['slot_waktu'];
$keperluan = $_POST['keperluan'];
$bayar = $_POST['total_bayar'];

// คำสั่ง SQL เพื่อนำข้อมูลเข้าไปเก็บในฐานข้อมูล
$sql = "INSERT INTO tabel_booking (nama_mahasiswa, nama_cafe, nomor_kursi, slot_waktu, keperluan, total_bayar) 
        VALUES ('$nama', '$cafe', '$kursi', '$waktu', '$keperluan', '$bayar')";

// ทำการบันทึก
if(mysqli_query($koneksi, $sql)) {
    echo "Memesan berhasil! Data berhasil disimpan";
} else {
    echo "Terjadi error: " . mysqli_error($koneksi);
}
?>