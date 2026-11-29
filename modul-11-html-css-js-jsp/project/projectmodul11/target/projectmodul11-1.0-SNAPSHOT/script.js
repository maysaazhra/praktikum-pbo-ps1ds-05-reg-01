// =====================================
// 1. TIPE DATA DAN VARIABEL
// =====================================
var a;
var nama = "Budi";
console.log("Nilai a:", a);
console.log("Nama:", nama);

nama = "Rere";
console.log("Nama setelah diubah:", nama);
nama = 1;
console.log("Nama setelah menjadi angka:", nama);

var dataKosong = null;
var tanggal = new Date();
var pola = /sains/;
console.log("Null:", dataKosong);
console.log("Date:", tanggal.toString());
console.log("RegExp:", pola);

// =====================================
// 2. ARRAY
// =====================================
var data = ["satu", 2, true];
console.log("Isi array:", data.slice());

var arr2 = [[1, 2], ["satu", "dua"]];
console.log("Isi array dua dimensi:", arr2);
console.log("data[2]:", data[2]);
console.log("arr2[1][0]:", arr2[1][0]);
console.log("data[10]:", data[10]);

data.push("d");
console.log("Setelah push:", data.slice());
data.pop();
console.log("Setelah pop:", data.slice());
console.log("Panjang array:", data.length);

// =====================================
// 3. PENGENDALIAN STRUKTUR
// =====================================
var gelar;
var pendidikan = "S1";
if (pendidikan === "S1") {
    gelar = "Sarjana";
} else if (pendidikan === "S2") {
    gelar = "Master";
} else if (pendidikan === "S3") {
    gelar = "Doktor";
} else {
    gelar = "Tidak Diketahui";
}
console.log("Gelar:", gelar);

var angka = 1;
while (angka <= 3) {
    console.log("While ke-", angka);
    angka++;
}

var nomor = 1;
do {
    console.log("Do While ke-", nomor);
    nomor++;
} while (nomor <= 3);

for (var i = 0; i < 5; i++) {
    console.log("Perulangan For ke-", i);
}

var mahasiswa = {
    nama: "Maysa Azhra Fauziyyah",
    nim: "103132430005",
    jurusan: "Data Science",
    universitas: "Telkom University"
};
for (var properti in mahasiswa) {
    console.log(properti + ":", mahasiswa[properti]);
}

// =====================================
// 4. OBJEK
// =====================================
var objek_kosong = {};
var mobil = { "warna-badan": "merah", "nomor-polisi": "BK1234AB" };
console.log("Objek mobil:", mobil);

var jadwal = { platform: 34, telah_berangkat: false, tujuan: "Medan", asal: "Jakarta" };
console.log("Objek jadwal:", jadwal);

var jadwalDetail = {
    platform: 34,
    telah_berangkat: false,
    asal: { kode_kota: "MDN", nama_kota: "Medan", waktu: "2013-12-29 14:00" },
    tujuan: { kode_kota: "JKT", nama_kota: "Jakarta", waktu: "2013-12-29 17.30" }
};
console.log("Jadwal detail:", jadwalDetail);

// =====================================
// 5. AKSES NILAI PROPERTI
// =====================================
console.log("Warna mobil:", mobil["warna-badan"]);
console.log("Platform:", jadwal.platform);
console.log("Nomor kursi:", jadwal.nomor_kursi);

mobil["warna-badan"] = "pink";
console.log("Warna mobil setelah diubah:", mobil["warna-badan"]);
mobil["jumlah-roda"] = 4;
mobil.bahan_bakar = "Bensin";
console.log("Objek mobil setelah diperbarui:", mobil);

// =====================================
// 6. PROTOTYPE
// =====================================
var kendaraan = { nama: "Mobil", jumlahBan: 4 };
var truk = Object.create(kendaraan);
console.log("Nama truk:", truk.nama);
console.log("Jumlah ban truk:", truk.jumlahBan);

// =====================================
// 7. FUNCTION
// =====================================
function tambah(a, b) {
    var hasil = a + b;
    return hasil;
}
console.log("Hasil tambah:", tambah(3, 5));

var tambah2 = function (a, b) {
    return a + b;
};
console.log("Hasil tambah2:", tambah2(4, 6));

// =====================================
// 8. PEMANGGILAN FUNCTION
// =====================================
var simpan = tambah(3, 5);
console.log("Nilai simpan:", simpan);
console.log("Tambah simpan dengan 2:", tambah(simpan, 2));
console.log("Pemanggilan function bertingkat:", tambah(tambah(3, 5), 2));

var naikkan = function (n) {
    return n + 10;
};
console.log("Naikkan 10:", naikkan(10));
console.log("Naikkan 25:", naikkan(25));