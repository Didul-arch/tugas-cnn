#import "lib/format_ppki.typ": *

#show: ppki.with(
  judul: "Judul Laporan Praktikum",
  nama-penulis: "Nama Lengkap",
  nim: "NXXXXXXXXX",
  program-studi: "Program Studi",
  fakultas: "Nama Fakultas/Sekolah",
  tahun: "20XX",
  jenis-karya: "laporan-akhir",
)

#halaman-sampul(
  judul: "JUDUL LAPORAN PRAKTIKUM",
  nama: "NAMA LENGKAP",
  nim: "NXXXXXXXXX",
  program-studi: "PROGRAM STUDI",
  fakultas: "Nama Fakultas/Sekolah",
  tahun: "20XX",
  logo: image("assets/logo-ipb.png", width: 2.5cm),
)

#show: bagian-awal

#daftar-isi()

#show: bagian-isi

= BAGIAN 1
Pada bagian ini, filter pada model (pada layer konvolusi) ditambahkan secara perlahan dari 16 menjadi 32 hingga 64.
#figure(
  image("assets/model-summary.png"),
  caption: [Model Summary],
)

Hasil yang diberikan menunjukkan bahwa feature map yang dihasilkan dari masing masing layer konvolusi memiliki ukuran spasial yang semakin kecil. Semakin dalam layer konvolusi, semakin banyak filter yang digunakan, sehingga feature map yang dihasilkan memiliki dimensi yang lebih kecil. Hal ini menunjukkan bahwa model dapat menangkap fitur yang lebih kompleks dan abstrak dari data input seiring dengan bertambahnya kedalaman jaringan.

== Mengapa CNN Lebih Cocok Untuk Citra dibanding Neural Network Biasa?
CNN lebih cocok untuk citra dibanding Neural Network karena CNN dirancang untuk menangani data yang memiliki struktur spasial, seperti citra. Lapisan konvolusi pada CNN memungkinkan model untuk menangkap fitur lokal dalam citra seperti tepi, tekstur, dan pola tertentu yang penting untuk pengenalan objek.

== Apa fungsi kernel dalam convolution?
Kernel dalam convolution berfungsi untuk mengekstraksi fitur dari citra input. Kernel adalah matriks kecil yang digunakan untuk melakukan operasi konvolusi pada citra. Saat kernel digeser melintasi citra, ia melakukan operasi perkalian elemen-wise antara kernel dan bagian citra yang sedang diproses, menghasilkan nilai output yang merepresentasikan fitur tertentu dalam citra tersebut.

== Mengapa ReLU penting dalam CNN?
ReLU penting dalam CNN karena memperkenalkan non-linearitas pada model. ReLU memungkinkan model untuk belajar dan merepresentasikan hubungan yang kompleks dalam data. Tanpa non-linearitas, model hanya akan mampu merepresentasikan hubungan linear, yang tidak cukup untuk menangkap pola yang kompleks dalam citra.

== Apa manfaat pooling?
Pooling digunakan untuk mengubah dimensi spasial menjadi lebih kecil, sehingga mengurangi jumlah parameter dan komputasi dalam model. Pooling juga membantu membuat model lebih _firm_ terhadap perubahan kecil dalam posisi fitur dalam citra, sehingga meningkatkan kemampuan generalisasi model.

== Mengapa output flatten diperlukan sebelum dense layer?
Output flatten diperlukan sebelum dense layer karena dense layer membutuhkan input dalam bentuk vektor satu dimensi. Setelah melalui beberapa lapisan konvolusi dan pooling, output masih dalam bentuk matriks atau tensor dengan dimensi yang lebih tinggi. Flattening mengubah output tersebut menjadi vektor satu dimensi yang dapat diproses oleh dense layer untuk melakukan klasifikasi atau regresi.

== Apa perbedaan sigmoid dan softmax?
Sigmoid digunakan untuk masalah klasifikasi biner, di mana outputnya adalah probabilitas antara 0 dan 1 untuk kelas positif. Softmax digunakan untuk masalah klasifikasi multi-kelas, di mana outputnya adalah probabilitas untuk setiap kelas yang saling eksklusif, dan jumlah total probabilitas untuk semua kelas adalah 1.

== Mengapa jumlah filter biasanya bertambah pada layer yang lebih dalam?
Jumlah filter biasanya bertambah pada layer yang lebih dalam karena lapisan yang lebih dalam bertanggung jawab untuk menangkap fitur yang lebih kompleks dan abstrak dari data input. Dengan menambahkan lebih banyak filter, model dapat belajar untuk mengenali berbagai pola dan fitur yang lebih rumit, sehingga meningkatkan kemampuan model untuk melakukan klasifikasi atau tugas lainnya dengan lebih baik.

= BAGIAN 2
Pada bagian 2, praktikan diminta untuk membuat model CNN untuk klasifikasi citra (anjing dan kucing) dengan menggunakan dataset yang diambil dari kaggle. Dataset terdiri dari 500 gambar anjing dan 500 gambar kucing yang digenerate melalui Gen AI, lalu data dibagi menjadi data latih (70%) dan data validasi (30%).

#figure(
  image("assets/dataset.png"),
  caption: [Dataset yang digunakan],
)
#figure(
  image("assets/sample_images.png"),
  caption: [Contoh gambar dari dataset],
)
#pagebreak()

Model yang dibuat memiliki arsitektur yang terdiri dari beberapa lapisan konvolusi, pooling, dan dense. Model ini dirancang untuk menangkap fitur yang relevan dari gambar anjing dan kucing untuk melakukan klasifikasi dengan baik.
#figure(
  image("assets/model-summary2.png"),
  caption: [Arsitektur model CNN yang dibuat],
)
Model dilatih selama 10 epoch dengan menggunakan optimizer Adam dan fungsi loss binary crossentropy. Callback EarlyStopping diterapkan dengan memantau val_accuracy (patience=5) dan restore_best_weights=True untuk mencegah overfitting serta memastikan bobot terbaik tersimpan.

#figure(
  image("assets/training_history.png"),
  caption: [Grafik akurasi dan loss selama pelatihan],
)

Berdasarkan grafik pelatihan, model menunjukkan konvergensi yang baik. Akurasi training terus meningkat hingga mencapai 99,71%, sementara akurasi validasi stabil di angka 95,58%. Nilai loss training dan validasi sama-sama menurun secara konsisten, yang mengindikasikan bahwa model mampu belajar dengan baik tanpa tanda-tanda overfitting yang signifikan.

Evaluasi akhir dilakukan menggunakan classification report pada data validasi (294 sampel: 144 kucing, 150 anjing). Hasil evaluasi ditunjukkan pada tabel berikut.

#figure(
  table(
    columns: (auto, auto, auto, auto, auto),
    align: center,
    table.header([*Kelas*], [*Precision*], [*Recall*], [*F1-Score*], [*Support*]),
    [Cats], [0.97], [0.94], [0.95], [144],
    [Dogs], [0.94], [0.97], [0.96], [150],
    [*Accuracy*], [], [], [*0.96*], [*294*],
    [Macro Avg], [0.96], [0.96], [0.96], [294],
    [Weighted Avg], [0.96], [0.96], [0.96], [294],
  ),
  caption: [Hasil evaluasi model pada data validasi],
)

Model berhasil mengklasifikasikan anjing dan kucing dengan akurasi keseluruhan sebesar 96%. Kelas kucing memiliki precision lebih tinggi (0,97) namun recall sedikit lebih rendah dibanding kelas anjing, yang berarti model sedikit lebih sering salah mengklasifikasikan kucing sebagai anjing dibanding sebaliknya. Secara keseluruhan, performa model cukup seimbang antara kedua kelas.
= KESIMPULAN

Tuliskan kesimpulan singkat di sini.