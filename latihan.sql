SELECT *
FROM orders
WHERE YEAR(order_date) = 2025;
Tugas:

Jelaskan mengapa ini full-scan.

Tulis query yang memanfaatkan indeks pada order_date tanpa fungsi di kolom.

Mengapa ini full-table scan?
Fungsi di kolom: YEAR(order_date) memaksa engine untuk menghitung fungsi YEAR() pada setiap baris, baru kemudian membandingkannya dengan 2025.

Tak ada indeks yang terpakai: Karena ada fungsi di kolom, indeks di order_date (jika ada) tidak bisa digunakan—MySQL/PostgreSQL akan memindai semua baris untuk mengecek nilai satu per satu.


Cara optimasi
create index  idx_orders_order_date
    on orders(order_date)

SELECT *
FROM orders
WHERE order_date >= '2025-01-01'
  AND order_date <  '2026-01-01';


EXPLAIN
SELECT *
FROM orders
WHERE order_date >= '2025-01-01'
  AND order_date <  '2026-01-01';






Soal 2 – Ganti Subquery dengan JOIN
Tabel employees(emp_id, name, dept_id) dan departments(dept_id, dept_name).

sql
Salin
Edit
-- Unoptimized
SELECT e.name,
       (SELECT d.dept_name
        FROM departments d
        WHERE d.dept_id = e.dept_id) AS department
FROM employees e;
Tugas:

Tunjukkan bagaimana subquery di-per-baris mempengaruhi performa.

Tuliskan ulang menggunakan JOIN.

Untuk setiap baris di tabel employees (katakanlah ada N baris), database akan menjalankan subquery yang mencari di departments baris dengan dept_id = e.dept_id.

Ini artinya total ada N eksekusi subquery—walau biasanya di-cache, tetap ada overhead parsing dan lookup yang jauh lebih besar daripada sekali baca seluruh tabel.

Jika employees berisi 1.000.000 baris, secara kasar engine akan melakukan 1.000.000 kali pencarian kecil di departments, alih-alih satu operasi JOIN yang bisa memanfaatkan indeks B-tree untuk merge join atau hash join sekaligus.

Query dengan JOIN yang Lebih Optimal
Dengan mengganti subquery menjadi INNER JOIN, engine cukup:

Membaca tabel employees.

Melakukan join antara employees dan departments berdasarkan dept_id, memanfaatkan indeks di kedua kolom jika ada.

Mengembalikan hasil dalam satu pass.

sql
Salin
Edit
SELECT e.name,
       d.dept_name AS department
FROM employees e
         JOIN departments d
              ON e.dept_id = d.dept_id;
Keuntungan: kompleksitas paling rendah—engine hanya perlu membaca kedua tabel sekaligus, bukan memanggil ulang logika pencarian per baris.

Execution plan: akan menunjukkan type: ref atau type: eq_ref dengan key: PRIMARY (atau indeks dept_id), bukan type: correlated_subquery atau ALL.





Soal 3 – Pindahkan Filter dari HAVING ke WHERE
Tabel sales(date, product_id, qty).

sql
Salin
Edit
-- Unoptimized
SELECT product_id, SUM(qty) AS total_qty
FROM sales
GROUP BY product_id
HAVING SUM(qty) > 1000;
Tugas:

Jelaskan kapan WHERE lebih baik daripada HAVING.

Tulis query yang memfilter data sebelum agregasi.


Kapan WHERE lebih baik daripada HAVING:

WHERE dieksekusi sebelum langkah GROUP BY, sehingga memfilter baris individu lebih dulu—mengurangi jumlah data yang harus di‐group.

HAVING dieksekusi setelah agregasi, untuk memfilter hasil grup berdasarkan fungsi agregat (mis. SUM(), COUNT()).

Prinsip umum: kalau kondisinya tidak bergantung pada hasil agregat, pindahkan ke WHERE agar engine bekerja lebih efisien.

Di sini filter SUM(qty) > 1000 memang memerlukan agregasi, sehingga harus pakai HAVING. Namun, jika kondisinya pada kolom mentah—misalnya hanya ingin memperhitungkan transaksi dengan qty > 10—maka WHERE sebelum GROUP BY lebih pas:

-- Filter baris per-transaksi sebelum agregasi
select product_id, sum(qty) as total_qty
    from sales
    where qty > 10
    group by product_id

Kondisi qty > 10 dievaluasi sekali per baris, memotong semua transaksi kecil, sehingga SUM() hanya dijalankan pada data relevan.


    Soal 4 – Batasi Kolom yang Diambil
Tabel customers(id, name, address, email, phone, created_at).

sql
Salin
Edit
-- Unoptimized
SELECT *
FROM customers
WHERE created_at >= '2025-01-01';
Tugas:

Sebutkan kerugian SELECT *.

Tulis ulang query hanya memilih kolom yang diperlukan misalnya id, name, email


Kerugian SELECT *:

I/O dan bandwidth lebih besar
Mengambil semua kolom membuat database membaca dan mengirimkan data yang mungkin tidak diperlukan, menambah beban I/O dan lalu lintas jaringan.

Penggunaan memori klien meningkat
Aplikasi harus memuat lebih banyak kolom ke memori, padahal hanya beberapa yang dipakai.

Sulit maintenance & keamanan
Jika struktur tabel berubah (mis. kolom ditambah/dihapus), aplikasi bisa tiba-tiba menampilkan kolom yang tak diinginkan atau gagal. Juga dapat mengekspos data sensitif.

Menghambat index-only scan
Dengan memilih semua kolom, optimizer sering harus membaca seluruh baris, meski hanya beberapa kolom terindeks yang sebenarnya diperlukan.




