<?php
session_start();
?>

<!DOCTYPE html>
<html lang="es">

<head>
  <title>Login | Conviventia</title>
  <!--ICONO DE LA VENTANA-->
  <link rel="shortcut icon" type="image/jpg" href="img/icono1.png">
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">

  <link href="login/css/css.css" rel="stylesheet">
  <link rel="stylesheet" href="scss/font-awesome.min.css">


  <link rel="stylesheet" href="login/css/style.css">

  <!-- SweetAlert CSS -->
  <link rel="stylesheet" href="scss/sweetalert2.min.css">

  <style>
    body {
      overflow-y: hidden;
    }

    .img.js-fullheight {
      background-attachment: fixed;
    }
  </style>
</head>

<body class="img js-fullheight" style="background-image: url(login/images/Imagen1.png);">
  <section class="ftco-section">
    <div class="container">
      <div class="row justify-content-center">
        <div class="col-md-3 text-center mb-5">
        </div>
      </div><br><br><br><br>
      <div class="row justify-content-center">
        <div class="col-md-3 col-lg-4">
          <div class="login-wrap p-0">
            <form method="post" action="botones/login.php">
              <div class="form-group">
                <label for="usuario">Usuario</label>
                <input type="text" name="usuario" id="usuario" class="form-control" placeholder="Usuario" autocomplete="off" required>
              </div>
              <div class="form-group">
                <label for="contraseña">Contraseña</label>
                <input id="password-field" name="contraseña" type="password" class="form-control" placeholder="Contraseña" autocomplete="off" required>
                <span toggle="#password-field" class="fa fa-fw fa-eye field-icon toggle-password"></span>
              </div>
              <div class="col-md-3 col-lg-4"></div>
              <div class="form-group">
                <center>
                  <strong>
                    <div class="form-group"><a tabindex="5" href="formularios/cambio.php">Olvidé mi Contraseña</a></div>
                  </strong>
                </center>


                <center>
                  <button type="submit" class="btn btn-primary submit px-6">Ingresar</button>
                </center>
              </div>

            </form>
            <?php
            if (isset($_SESSION['error_message'])) {
              echo "<script src='login/js/jquery.min.js'></script>";
              echo "<script src='login/js/popper.js'></script>";
              echo "<script src='login/js/bootstrap.min.js'></script>";
              echo "<script src='scss/sweetalert2.min.js'></script>";
              echo "<script>
                $(document).ready(function() {
                  Swal.fire({
                    title: 'Oh!',
                    text: '" . $_SESSION['error_message'] . "',
                    icon: 'error',
                    confirmButtonText: 'Aceptar'
                  }).then(function() {
                    // Redirigir después de cerrar la alerta
                    window.location.href = 'localhost:91/conviventia/index.php';
                  });
                });
              </script>";
              unset($_SESSION['error_message']);
            }
            ?>
          </div>
        </div>
      </div>
    </div>
  </section>
  <script src='login/js/jquery.min.js'></script>
  <script src='login/js/popper.js'></script>
  <script src='login/js/bootstrap.min.js'></script>
  <script src="login/js/main.js"></script>
</body>

</html>