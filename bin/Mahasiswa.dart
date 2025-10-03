class Mahasiswa {
  // Properties (atribut)
  String nama;
  String nim;
  String jurusan;
  int angkatan;

  // Constructor
  Mahasiswa({
    required this.nama,
    required this.nim,
    required this.jurusan,
    required this.angkatan,
  });

  // Method
  void tampilkanData() {
    print("Nama     : $nama");
    print("NIM      : $nim");
    print("Jurusan  : $jurusan");
    print("Angkatan : $angkatan");
  }
}

class AsistenDosen extends Mahasiswa {
  String mataKuliah;

  AsistenDosen({
    required String nama,
    required String nim,
    required String jurusan,
    required int angkatan,
    required this.mataKuliah,
  }) : super(
          nama: nama,
          nim: nim,
          jurusan: jurusan,
          angkatan: angkatan,
        );

  // Override method
  @override
  void tampilkanData() {
    super.tampilkanData();
    print("Asisten MK: $mataKuliah");
  }
}

abstract class Pendaftaran {
  void daftarMatkul(String matkul);
}

class MahasiswaAktif extends Mahasiswa implements Pendaftaran {
  List<String> matkulDiambil = [];

  MahasiswaAktif({
    required String nama,
    required String nim,
    required String jurusan,
    required int angkatan,
  }) : super(
          nama: nama,
          nim: nim,
          jurusan: jurusan,
          angkatan: angkatan,
        );

  @override
  void daftarMatkul(String matkul) {
    matkulDiambil.add(matkul);
    print("$nama berhasil daftar mata kuliah $matkul");
  }
}

void main() {
  // Buat object mahasiswa biasa
  print("----------------------------------------");
  var mhs1 = Mahasiswa(
    nama: "Evan Alfeus Hendri",
    nim: "1123150186",
    jurusan: "Teknik Informatika",
    angkatan: 2022,
  );
  mhs1.tampilkanData();

  print("----------------------------------------");

  // Buat object asisten dosen
  var asdos = AsistenDosen(
    nama: "Az-zahra Nurfadilla Puspita Ayu",
    nim: "1123150106",
    jurusan: "Teknik Informatika",
    angkatan: 2021,
    mataKuliah: "Pemrograman Mobile",
  );
  asdos.tampilkanData();

  print("----------------------------------------");

  // Mahasiswa aktif implementasi interface
  var mhs2 = MahasiswaAktif(
    nama: "Vibra Ayu Karisma",
    nim: "1123150115",
    jurusan: "Teknik Informatika",
    angkatan: 2023,
  );
  mhs2.daftarMatkul("Aplikasi Mobile");
  mhs2.daftarMatkul("Pemograman Basis Data");
  mhs2.tampilkanData();
  print("Matkul yang diambil: ${mhs2.matkulDiambil}");
}
