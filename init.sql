CREATE DATABASE IF NOT EXISTS studycafe;
USE studycafe;

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS cafes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama_cafe VARCHAR(100) NOT NULL,
    lokasi VARCHAR(200),
    deskripsi TEXT,
    harga_per_jam DECIMAL(10,2) DEFAULT 0,
    foto VARCHAR(255),
    rating DECIMAL(3,2) DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama_mahasiswa VARCHAR(100) NOT NULL,
    nama_cafe VARCHAR(100) NOT NULL,
    nomor_kursi VARCHAR(10),
    slot_waktu VARCHAR(50),
    keperluan TEXT,
    total_bayar DECIMAL(10,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS reviews (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    cafe_id INT,
    rating INT CHECK (rating BETWEEN 1 AND 5),
    komentar TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (cafe_id) REFERENCES cafes(id)
);

-- Tabel booking alternatif yang dipakai simpan_booking.php
CREATE TABLE IF NOT EXISTS tabel_booking (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama_mahasiswa VARCHAR(100),
    nama_cafe VARCHAR(100),
    nomor_kursi VARCHAR(10),
    slot_waktu VARCHAR(50),
    keperluan TEXT,
    total_bayar DECIMAL(10,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
