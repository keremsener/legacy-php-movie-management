<?php 
$sorgu=$conn->prepare("select * from film where onay=? order by gosterim_tarihi  desc");
$sorgu->execute([1]);


while($film=$sorgu->fetch()) {

   echo"<div class='book'>
        <img src='".$film["resim"]."' alt=''>
        <div class='book-info'>
            <h2 class='book-title' style='font-size:18px'>Filmin Adı:".$film["filmin_adi"]."</h2>
            <p class='author'>Türü:".$film["turu"]." </p>
            <p class='price'>Gösterim Tarihi:".date('d-m-Y',strtotime($film["gosterim_tarihi"]))." </p>
            <a href='index.php?sayfa=filmdetay&ID=".$film["film_id"]."' class='details-link'>Detaylar</a>
        </div>
        </div>";
}



 ?>


