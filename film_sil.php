<?php 
include("baglanti.php");
$sorgu=$conn->prepare("delete from film where film_id=? ");
$sorgu->execute([$_GET['ID']]);
header("refresh:0;url=index.php?sayfa=yonet");

 ?>