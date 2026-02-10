<link rel="stylesheet" type="text/css" href="stil.css">
<script src="ckeditor/ckeditor.js"></script>
<style type="text/css">
</style>

<?php 

if (isset($_POST['kaydet'])) {
    $sorgu = $conn->prepare("INSERT INTO film SET
         filmin_adi=?,
         gosterim_tarihi=?,
         sure=?,
         turu=?,
         yonetmeni=?,
         oyuncular=?,
         resim=?,
         ozet=?,
         onay=?
         ");

    $kontrol = $sorgu->execute([
        $_POST["filminadi"],
        $_POST["g_tarihi"],
        $_POST["suresi"],
        $_POST["turu"],
        $_POST["yonetmen"],
        $_POST['oyuncular'],
        $_POST['resim'],
        $_POST["ozet"],
        "0"
    ]);
    if ($kontrol) {
        echo "<p style='text-align:center'>Film Başarılı Bir şekilde kaydedildi</p>";
        header("refresh:2;url=index.php");
    } else {
        echo "<p>Hata Oluştu</p>";
    }
}


?>

<div class="form">
	<h1 style="color:#f90">FİLM KAYDETME FORMU</h1>
	<form method="POST">
		<input type="text" class="formelemani" name="filminadi" placeholder="Filmin Adını Girin" >
		<label>Filmin Türü</label>
		<select name="turu" class="formelemani">
			<option>Komedi</option>
			<option>Macera</option>
			<option>Bilim Kurgu</option>
			<option>Romantik</option>
			<option>Animasyon</option>
      <option>Gizem</option>
      <option>Belgesel</option>
    
					</select>
		<label>Gösterim Tarihi</label>
		<input type="date" name="g_tarihi" class="formelemani">
		<input type="text" class="formelemani" type="text" name="yonetmen" placeholder="Yönetmenin Adını Girin">
		<input class="formelemani" type="text" name="oyuncular" placeholder="Oyuncuları Girin">
		<input class="formelemani" type="text" name="suresi" placeholder="Süreyi Girin">
		<input class="formelemani" type="text" name="resim" value="img/">
		<label>ÖZET</label>
		<textarea class="formelemani ckeditor "   name="ozet" cols="35" rows="5">
			
		</textarea>
         <button name="kaydet" class="formelemani" style="color:#fff;background-color: #f90;cursor: pointer;">FİLMİ KAYDET</button>

	</form>
</div>
<link rel="stylesheet" type="text/css" href="stil.css">
<script src="ckeditor/ckeditor.js"></script>
<style type="text/css">
</style>