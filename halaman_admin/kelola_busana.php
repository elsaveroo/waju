<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Kelola Busana</title>

  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/css/bootstrap.min.css" rel="stylesheet">
  
  <!-- Font Awesome -->
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" rel="stylesheet">

  <style>
    body {
      font-family: 'poppins';
      background: radial-gradient(circle, #e2fffe, #c8fffe);
    }
    .sidebar {
      height: 100vh;
      position: fixed;
      left: 0;
      top: 0;
      background-color: #6be6ff;
      padding-top: 70px;
      border-right: 1px solid #ddd;
      font-family: 'poppins';
    }
    .sidebar ul {
      list-style-type: none;
      padding: 0;
    }
    .sidebar ul li a {
      display: block;
      padding: 10px 20px;
      color: #333;
      text-decoration: none;
    }
    .sidebar ul li a:hover, .sidebar ul li a.active {
      background-color: #2bc1c1;
      color: #fff;
    }
    .content {
      margin-left: 250px;
      padding: 20px;
      font-family: 'poppins';
    }
    .table thead {
      background-color: #a7f2ff;
      color: #0c5460;
    }
    .sidebar {
      z-index: 10;
    }
    .navbar {
      z-index: 100;
      position: fixed;
      width: 100%
    }
  </style>
</head>
<body>
  <!-- Navbar -->
  <nav class="navbar navbar-expand-lg" style="background-color: #2bc1c1; box-shadow: 0px 2px 5px rgba(0, 0, 0, 0.2);">
    <div class="container-fluid">
      <a class="navbar-brand" href="#">
        <img src="logo2.svg" alt="Logo" width="100" height="40" class="d-inline-block align-text-top">
      </a>
      <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
        <span class="navbar-toggler-icon" style="color: #fff;"></span>
      </button>
      <div class="collapse navbar-collapse" id="navbarNav">
        <ul class="navbar-nav ms-auto">
          <li class="nav-item"><a class="nav-link" href="#"><i class="fas fa-envelope" style="color: #fff;"></i></a></li>
          <li class="nav-item"><a class="nav-link" href="#"><i class="fas fa-bell" style="color: #fff;"></i></a></li>
          <li class="nav-item"><a class="nav-link" href="pengaturan.html"><i class="fas fa-user-circle" style="color: #fff;"></i></a></li>
          <li class="nav-item"><a class="nav-link" href="#"><i class="fas fa-sign-out-alt" style="color: #fff;"></i></a></li>
        </ul>
      </div>
    </div>
  </nav>

  <!-- Sidebar -->
  <div class="sidebar">
    <ul>
      <li><a href="dashboard.html" id="menuDashboard"><i class="fas fa-tachometer-alt"></i> Dashboard</a></li>
      <li><a href="kelola_busana.html" class="active" id="menuKelolaBusana"><i class="fas fa-box"></i> Kelola Busana</a></li>
      <li><a href="pesanan.html" id="menuPesanan"><i class="fas fa-shopping-cart"></i> Pesanan</a></li>
      <li><a href="pelanggan.html" id="menuPelanggan"><i class="fas fa-users"></i> Pelanggan</a></li>
      <li><a href="pengaturan.html" id="menuPengaturan"><i class="fas fa-cogs"></i> Pengaturan</a></li>
    </ul>
  </div>

  <!-- Main Content -->
  <div class="content" style="padding-top: 100px;">
    <h4><i class="fas fa-box" id="pageTitle" class="mb-4"> Kelola Busana</i></h4><hr>

    <!-- Tambah Busana -->
    <button class="btn btn-primary mb-3" id="tombol_tambah_busana">Tambah Busana</button>

    <!-- Tabel Busana -->
    <div class="table-responsive">
      <table class="table table-bordered">
        <thead>
          <tr>
            <th>No</th>
            <th>Nama Busana</th>
            <th>Kategori</th>
            <th>Harga Sewa</th>
            <th>Stok</th>
            <th>Ukuran</th>
            <th>Foto</th>
            <th>Aksi</th>
          </tr>
        </thead>
        <tbody>
          <tr>
            <td>1</td>
            <td>Kebaya Modern</td>
            <td>Formal</td>
            <td>Rp 150,000</td>
            <td>10</td>
            <td>S, L, M</td>
            <td><img src="uploads/foto1.jpg" alt="Foto" width="100"></td>
            <td>
              <button class="btn btn-warning btn-sm edit-btn" data-id="1">Edit</button>
              <button class="btn btn-danger btn-sm delete-btn" data-id="1">Hapus</button>
            </td>
          </tr>
        </tbody>
      </table>
    </div>

    <!-- Modal Tambah Busana -->
    <div class="modal fade" id="modal_tambah_busana" tabindex="-1" aria-labelledby="tambahBusanaModalLabel" aria-hidden="true">
      <div class="modal-dialog">
        <div class="modal-content col-12"> 
            <div class="form-container pb-3 pt-5">
              <form class="d-flex justify-content-center" method="post" action="../mysql_database/update_data_admin.php" enctype="multipart/form-data">
                <input type="hidden" name="id_toko" value="<?php echo $_SESSION['id']; ?>">
                <input type="hidden" name="nama_toko_lama" value="<?php echo $_SESSION['nama_toko']; ?>">
                
                <div class="col-md-10">
                  
                  <div class="col d-flex justify-content-center align-item-center p-0">
                    <!-- Gambar Profil -->
                    <img class="mb-3 shadow-lg" alt="Foto Profil" height="400" width="300" id="profile-image" src="../img/icon/preview_img.svg" width="100" style="aspect-ratio: 3/4; object-fit: cover;">
                  </div>
                  
                  <div class="col d-flex justify-content-center align-item-center p-0">
                    <!-- Tombol Pilih Gambar -->
                    <button class="btn btn-outline-secondary mt-2" onclick="document.getElementById('upload_pp_pengguna').click();" type="button">
                      Pilih Gambar
                    </button>
                  </div>
                  
                  <div class="col d-flex justify-content-center align-item-center p-0">
                    <!-- Input file yang disembunyikan -->
                    <input name="foto_toko" accept=".jpg, .jpeg, .png" id="upload_pp_pengguna" name="upload_pp_pengguna" onchange="previewImage(event)" style="display: none;" type="file"/>
                  </div>
                  
                  <div class="col d-flex justify-content-center align-item-center text-center p-0 mb-2">
                    <!-- Keterangan Gambar -->
                    <p class="mt-2" style="font-size: 12px; color: #6c757d;">
                      Rasio Foto 1:1
                      <br/>
                      Ukuran gambar: maks. 1 MB
                      <br/>
                      Format gambar: JPG, JPEG, PNG.
                    </p>
                  </div>
                  
                  <!-- Input Nama Baju -->
                  <div class="mb-3">
                    <div class="container row d-flex p-0">
                      <div class="col-md-3 p-0">
                        <label class="form-label text-wrap lh-base" for="nama_baju">nama_baju</label>
                      </div>
                      <div class="col-md-9 p-0">
                        <textarea class="form-control" name="nama_baju" id="nama_baju" maxlength="100" placeholder="50 karakter nama baju anda..." style="font-style: italic;" required value=""></textarea>
                      </div>
                    </div>
                  </div>
                  
                  <!-- Input Deskripsi Baju -->
                  <div class="mb-3">
                    <div class="container row d-flex p-0">
                      <div class="col-md-3 p-0">
                        <label class="form-label text-wrap lh-base" for="deskripsi_toko">Deskripsi Toko</label>
                      </div>
                      <div class="col-md-9 p-0">
                        <textarea class="form-control" name="deskripsi_toko" id="deskripsi_toko" maxlength="100" placeholder="100 Karakter deskripsi toko..." style="font-style: italic;" required value="><?= $data['deskripsi_toko'] ?></textarea>
                      </div>
                    </div>
                  </div>                
                  
                  <!-- Input Email -->
                  <div class="mb-3">
                    <div class="container row d-flex p-0">
                      <div class="col-md-3 p-0">
                        <label class="form-label" for="email_toko">Email</label>
                      </div>
                      <div class="col-md-9 p-0">
                        <input class="form-control" name="email_toko" id="email_toko" type="email" placeholder="Email Anda..." style="font-style: italic;" value="<?= $data['email_toko'] ?>" required/>
                      </div>
                    </div>  
                  </div>
                  
                  <!-- Input Alamat -->
                  <div class="mb-3">
                    <div class="container row d-flex p-0">
                      <div class="col-md-3 p-0">
                        <label class="form-label" for="alamat_toko">Alamat</label>
                      </div>
                      <div class="col-md-9 p-0">
                        <input class="form-control" name="alamat_toko" id="alamat" type="text" placeholder="Alamat Toko Anda..." style="font-style: italic;" value="<?= $data['alamat_toko'] ?>" required/>
                      </div>
                    </div>  
                  </div>
                  
                  <!-- Input Jam Buka -->
                  <div class="mb-3">
                    <div class="container row d-flex p-0">
                      <div class="col-md-3 ps-0">
                        <label class="form-label" for="jam_buka">Jam Buka</label>
                      </div>
                      <div class="col-md-3 ps-0">
                        <input class="form-control" name="jam_buka" id="jam_buka" type="numeric" onkeypress="return numbersonly(this, event)" placeholder="00" style="font-style: italic;" value="<?= $data['jam_buka'] ?>" maxlength="2" min="0" max="24" min-length="1" required/>
                      </div>
                      <div class="col-md-3 pe-0">
                        <label class="form-label" for="jam_buka">Jam Tutup</label>
                      </div>
                      <div class="col-md-3 pe-0">
                        <input class="form-control" name="jam_tutup" id="jam_buka" type="numeric" onkeypress="return numbersonly(this, event)" placeholder="00" style="font-style: italic;" value="<?= $data['jam_tutup'] ?>" maxlength="2" min="0" max="24" min-length="1" required/>
                      </div>  
                    </div>  
                  </div>
                  
                  <div class="mb-n1">

                    <div class="container row d-flex p-0">
                      <div class="col-md-3 ps-0">
                        </div>
                        <div class="col-md-9 ps-0">
                          <p class="fs-6 fst-italic fw-light">*Format Waktu 24-Jam dan Zona Waktu WIB</p>
                        </div>  
                      </div>  
                    </div>
                    
                    <div class="d-flex justify-content-end mt-3 mr-2">
                      <button class="btn btn-custom" type="submit">SIMPAN</button>
                    </div>
                  </div>
                </div>
              </form>
            </div>
        </div>
      </div>
    </div>

    <!-- Modal Edit Busana -->
    <div class="modal fade" id="editBusanaModal" tabindex="-1" aria-labelledby="editBusanaModalLabel" aria-hidden="true">
      <div class="modal-dialog">
        <div class="modal-content">
          <div class="modal-header">
            <h5 class="modal-title" id="editBusanaModalLabel">Edit Busana</h5>
            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
          </div>
          <div class="modal-body">
            <form>
              <div class="mb-3">
                <label for="editNamaBusana" class="form-label">Nama Busana</label>
                <input type="text" class="form-control" id="editNamaBusana">
              </div>
              <div class="mb-3">
                <label for="editKategoriBusana" class="form-label">Kategori</label>
                <input type="text" class="form-control" id="editKategoriBusana">
              </div>
              <div class="mb-3">
                <label for="editHargaSewa" class="form-label">Harga Sewa</label>
                <input type="number" class="form-control" id="editHargaSewa">
              </div>
              <div class="mb-3">
                <label for="editStok" class="form-label">Stok</label>
                <input type="number" class="form-control" id="editStok">
              </div>
            </form>
          </div>
          <div class="modal-footer">
            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Tutup</button>
            <button type="button" class="btn btn-primary">Simpan Perubahan</button>
          </div>
        </div>
      </div>
    </div>

  <!-- Bootstrap JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/js/bootstrap.bundle.min.js"></script>

      <!-- Java script --> <!--------------------------------------------------------------------------------> 

        <script>

        // Fungsi untuk membuka dan menutup modal
        var ModalTambahBusana = document.getElementById("modal_tambah_busana");
        var TombolTambahBusana = document.getElementById("tombol_tambah_busana");
        var TombolTutupTambah = document.getElementsByClassName("tutup_modal_tambah")[0];

        // Menampilkan modal setelah klik tombol tambah ke keranjang
        TombolTambahBusana.onclick = function() {
        ModalTambahBusana.style.display = "block";
        }

        // Ketika pengguna mengklik tombol "Tutup" (X), sembunyikan modal
        TombolTutupTambah.onclick = function() {
        ModalTambahBusana.style.display = "none";
        }

        // Ketika pengguna mengklik di luar modal, tutup modal
        window.onclick = function(event) {
        if (event.target == ModalTambahBusana) {
        ModalTambahBusana.style.display = "none";
        }
        }
        </script>

  <!-- Custom JS -->
  <script>
    document.addEventListener("DOMContentLoaded", () => {
      // Handle edit button click
      document.querySelectorAll(".edit-btn").forEach(button => {
        button.addEventListener("click", () => {
          const id = button.getAttribute("data-id");
          // Isi modal edit dengan data item terkait
          document.getElementById("editNamaBusana").value = "Kebaya Modern"; // Contoh data
          document.getElementById("editKategoriBusana").value = "Formal";
          document.getElementById("editHargaSewa").value = "150000";
          document.getElementById("editStok").value = "10";

          // Tampilkan modal edit
          const editModal = new bootstrap.Modal(document.getElementById("editBusanaModal"));
          editModal.show();
        });
      });

      // Handle delete button click
      document.querySelectorAll(".delete-btn").forEach(button => {
        button.addEventListener("click", () => {
          const id = button.getAttribute("data-id");
          if (confirm(`Apakah Anda yakin ingin menghapus item dengan ID: ${id}?`)) {
            alert(`Item dengan ID: ${id} telah dihapus.`);
            // Tambahkan logika hapus di sini
          }
        });
      });
    });
  </script>

<script>
  // Fungsi untuk menampilkan gambar yang dipilih
        function previewImage(event) {
            const reader = new FileReader();
            reader.onload = function(){
                const output = document.getElementById('profile-image');
                const sidebarOutput = document.getElementById('sidebar-profile-image');
                output.src = reader.result;
                sidebarOutput.src = reader.result;
            };
            reader.readAsDataURL(event.target.files[0]);
        }
</script>

</body>
</html>
