<script type="text/javascript" src="sweetalert2.all.min.js"></script>
<?php 
include("baglanti.php");
if ($_GET["ONAY"]==1) {
    $onay=0;
}
else {
    $onay=1;
}
$sorgu=$conn->prepare("update film set onay=? where film_id=?");
$sorgu->execute([$onay,$_GET["ID"]]);
header("refresh:0;url=index.php?sayfa=yonet");

 ?>
