<?php 
include("baglanti.php");
 ?>
<!DOCTYPE html>
<html>
<head>
	<meta charset="utf-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<title></title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" integrity="sha512-DTOQO9RWCH3ppGqcWaEA1BIZOC6xxalwEsw9c2QQeAIftl+Vegovlnee1c9QX4TctnWMn13TZye+giMm8e2LwA==" crossorigin="anonymous" referrerpolicy="no-referrer" />
<title>Film Tanıtım Sitesi</title>
    <link rel="stylesheet" href="stil.css">
</head>


<body>
    <header>
        <h1>Film Tanıtım Sitesi</h1>
        <nav>
            <ul>
                 
                <li><a href="index.php">Filmler</a></li>
                <li><a href="index.php?sayfa=filmekle">Film Ekle</a></li>
                <li><a href="index.php?sayfa=yonet">Film Yönet</a></li>
            </ul>
        </nav>
    </header>

    <section class="main-content">
      
      <?php 
          $sayfa=@$_GET["sayfa"]; 
          switch ($sayfa) {
              case 'filmekle':
                  include("film_ekle.php");
                  break;
             case 'yonet':
                 include("film_yonet.php");
                 break;
             case 'filmdetay':
                 include("film_detay.php");
                 break;
                 case 'guncelle':
                    include("film_guncelle.php");
                    break;
              
              default:
                  include("filmler.php");
                  break;
          }

       ?>
        
        
  
   
    
   
  
    
    </section>
    <footer>
        <p>&copy; 2024 Film Tanıtım Sitesi</p>
    </footer>
</body>
</html>

