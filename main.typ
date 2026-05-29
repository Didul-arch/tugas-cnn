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
  judul: "Laporan Kerja Praktikum CNN",
  nama: "Syafiq Syadidul Azmi",
  nim: "G6401231075",
  program-studi: "ILMU KOMPUTER",
  fakultas: "SEKOLAH SAINS DATA MATEMATIKA DAN INFORMATIKA",
  tahun: "2026",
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

Berdasarkan grafik pelatihan, model menunjukkan konvergensi yang baik. Akurasi training terus meningkat hingga mencapai 99,85%, sementara akurasi validasi stabil di angka 94,22%. Nilai loss training dan validasi sama-sama menurun secara konsisten, namun jarak antara kurva training dan validasi mulai terlihat lebih jelas sehingga ada kemungkinan overfitting ringan.

Evaluasi akhir dilakukan menggunakan classification report pada data validasi (294 sampel: 144 kucing, 150 anjing). Hasil evaluasi ditunjukkan pada tabel berikut.

#figure(
  table(
    columns: (auto, auto, auto, auto, auto),
    align: center,
    table.header([*Kelas*], [*Precision*], [*Recall*], [*F1-Score*], [*Support*]),
    [cats], [0.92], [0.97], [0.94], [144],
    [dogs], [0.97], [0.92], [0.94], [150],
    [*accuracy*], [], [], [*0.94*], [*294*],
    [macro avg], [0.94], [0.94], [0.94], [294],
    [weighted avg], [0.94], [0.94], [0.94], [294],
  ),
  caption: [Hasil evaluasi model pada data validasi],
)

Model berhasil mengklasifikasikan anjing dan kucing dengan akurasi keseluruhan sebesar 94%. Kelas kucing memiliki precision 0,92 dan recall 0,97, sedangkan kelas anjing memiliki precision 0,97 dan recall 0,92. Hasil ini menunjukkan bahwa performa model cukup baik dan lebih seimbang, meskipun masih ada beberapa sampel yang tertukar di antara kedua kelas.

Secara umum, akurasi training meningkat dari epoch ke epoch, sedangkan akurasi validasi juga mengikuti pola yang sama meskipun kenaikannya tidak selalu setajam training. Hal ini didukung oleh penurunan loss training yang konsisten selama pelatihan, sehingga model dapat dikatakan belajar dengan baik. Namun, masih terdapat gap antara training dan validation, karena akurasi training lebih tinggi daripada akurasi validasi. Gap ini belum terlalu besar, sehingga model masih tergolong cukup general dan belum menunjukkan overfitting yang parah.

Pada citra yang salah klasifikasi, penyebab yang paling mungkin adalah kemiripan visual antar kelas, misalnya pose hewan, pencahayaan, latar belakang, atau sebagian tubuh hewan yang tertutup. Selain itu, variasi ekspresi, sudut pengambilan gambar, dan kualitas citra juga dapat membuat model kesulitan membedakan fitur penting. Dengan kata lain, misclassification terjadi ketika ciri visual yang dipelajari model tidak cukup kuat untuk membedakan contoh tertentu dari data validasi.

#figure(
  image("assets/test_predictions.png"),
  caption: [Hasil prediksi model pada citra uji baru],
)

Berdasarkan citra uji baru, model masih melakukan kesalahan klasifikasi pada kedua gambar. Citra kucing diprediksi sebagai anjing dengan confidence yang tinggi, sedangkan citra anjing diprediksi sebagai kucing dengan confidence yang lebih rendah. Hasil ini menunjukkan bahwa model belum sepenuhnya stabil ketika dihadapkan pada gambar baru yang memiliki karakteristik visual tertentu, sehingga ciri yang dipelajari dari data latih belum selalu cukup kuat untuk membedakan kedua kelas secara konsisten.

== Pertanyaan
=== Bagaimana perubahan akurasi dan loss selama training?
Akurasi training cenderung meningkat seiring bertambahnya epoch, sedangkan loss training menurun karena model semakin mampu menyesuaikan bobotnya terhadap data latih. Pola pada validasi juga mengikuti arah yang sama, walaupun biasanya lebih berfluktuasi dan nilainya sedikit lebih rendah daripada training.

=== Apakah model menunjukkan tanda overfitting? Jelaskan berdasarkan grafik.
Berdasarkan grafik terbaru, model mulai menunjukkan kemungkinan overfitting ringan karena akurasi training jauh lebih tinggi daripada akurasi validasi dan gap keduanya terlihat cukup jelas. Percobaan pada citra baru juga mendukung hal ini karena kedua gambar test masih salah diklasifikasikan, salah satunya bahkan dengan confidence tinggi. Jadi, model belum overfitting berat, tetapi ada tanda bahwa generalisasinya belum sepenuhnya stabil.

=== Mengapa beberapa citra salah diklasifikasikan?
Beberapa citra salah diklasifikasikan karena model belum selalu mampu menangkap fitur pembeda yang cukup kuat. Kesalahan ini biasanya muncul ketika citra memiliki kemiripan visual yang tinggi antar kelas atau ketika objek terlihat tidak jelas.

=== Faktor apa yang mungkin memengaruhi performa model? Apakah pencahayaan, sudut objek, latar belakang, atau variasi pose berpengaruh?
Ya, semua faktor tersebut berpengaruh. Pencahayaan, sudut objek, latar belakang, dan variasi pose dapat mengubah tampilan visual citra sehingga model lebih sulit mengenali pola yang konsisten. Kualitas citra dan keberadaan noise juga ikut memengaruhi hasil klasifikasi.

=== Jika jumlah epoch ditambah, apa kemungkinan dampaknya?
Jika jumlah epoch ditambah, akurasi training mungkin masih meningkat, tetapi performa validasi belum tentu ikut membaik. Apabila pelatihan terlalu lama, model justru bisa mulai menyesuaikan diri terlalu spesifik terhadap data latih sehingga risiko overfitting meningkat.

=== Jika ukuran citra diubah dari 128 x 128 menjadi 64 x 64, apa kemungkinan konsekuensinya?
Jika ukuran citra diperkecil menjadi 64 x 64, detail visual akan berkurang sehingga informasi penting pada citra bisa hilang. Akibatnya, model berpotensi lebih sulit membedakan kelas dan akurasi dapat menurun, meskipun proses komputasi menjadi lebih ringan.

=== Mengapa klasifikasi citra nyata sering lebih sulit daripada contoh dataset yang sederhana?
Klasifikasi citra nyata lebih sulit karena data nyata biasanya lebih beragam, lebih kompleks, dan tidak selalu bersih seperti contoh dataset sederhana. Variasi pencahayaan, pose, latar belakang, occlusion, dan noise membuat model harus belajar dari kondisi yang jauh lebih tidak seragam.

== Percobaan Lanjutan
Pada percobaan lanjutan, model dimodifikasi dengan menambahkan data augmentation, dropout, serta satu convolution layer tambahan, lalu dilatih selama 15 epoch. Hasil pengujian menunjukkan akurasi training sebesar 99,42% dan akurasi validation sebesar 96,60%. Dibandingkan model sebelumnya, performa validasi sedikit meningkat dan model menjadi lebih kuat dalam mengenali pola umum data, meskipun masih terlihat gap antara training dan validation yang menandakan model belum sepenuhnya bebas dari overfitting ringan.

#figure(
  image("assets/model-summary-lanjutan.png"),
  caption: [Arsitektur model CNN setelah modifikasi pada percobaan lanjutan],
)

Hasil uji ulang pada dua citra baru juga menunjukkan bahwa model eksperimen menjadi lebih baik pada salah satu sampel. Gambar kucing berhasil diprediksi dengan benar, sedangkan gambar anjing masih salah diklasifikasikan menjadi kucing. Penambahan data augmentation membantu karena membuat model lebih sering melihat variasi citra selama training, sehingga model tidak terlalu menghafal pola yang terlalu spesifik. Dropout diperlukan ketika model mulai terlalu cocok dengan data latih atau ketika arsitektur menjadi cukup besar sehingga risiko overfitting meningkat. Namun, model yang lebih kompleks tidak selalu lebih baik, karena penambahan layer dan parameter bisa membuat proses training lebih sulit, lebih lama konvergen, dan justru menurunkan generalisasi jika data pendukungnya tidak cukup.

#figure(
  image("assets/test_predictions_experimen.png"),
  caption: [Hasil prediksi model eksperimen pada citra uji baru],
)
