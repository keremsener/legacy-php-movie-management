
	 
	<link rel="stylesheet" type="text/css" href="stil.css">
  <script src="ckeditor/ckeditor.js"></script>
  <style type="text/css">
    
  </style>

<?php 
 
    if (isset($_POST['kaydet'])) {
      
     	
       $sorgu=$conn->prepare("UPDATE  film SET
         filmin_adi=?,
         gosterim_tarihi=?,
         sure=?,
         turu=?,
         yonetmeni=?,
         oyuncular=?,
         resim=?,
         ozet=?
         where film_id=?

        
         

       	");

       	$kontrol=$sorgu->execute([
         $_POST["filminadi"],
         $_POST["g_tarihi"],
         $_POST["suresi"],
         $_POST["turu"],
         $_POST["yonetmen"],
         $_POST['oyuncular'],
         $_POST['resim'],
         $_POST["ozet"],
         $_GET["ID"]
         
        ]);
        
        if ($kontrol) {
        	echo"<p style='text-align:center'>Film Başarılı Güncellendi.</p>";
        	header("refresh:1;url=index.php");
          echo"
          <script>
          Swal.fire({
            title: 'Good job!',
            text: 'You clicked the button!',
            icon: 'success'
          }); </script>";
        }
        else{
        	echo"<p>Hata Oluştu</p>";
        }
     } 
     $sorgu2=$conn->prepare("select * from film where film_id=?");
     $sorgu2->execute([
       $_GET["ID"]
     ]);
 
     $film=$sorgu2->fetch();

 echo"
 <div class='form'>
	<h1 style='color:#f90'>FİLM KAYDETME FORMU</h1>
	<form method='POST'>
		<input type='text' class='formelemani' name='filminadi'value='".$film["filmin_adi"]."'>
		<label>Filmin Türü</label>
		<select name='turu' class='formelemani'>
      <option>".$film["turu"]." </option>
			<option>Komedi</option>
			<option>Macera</option>
			<option>Bilim Kurgu</option>
			<option>Romantik</option>
			<option>Animasyon</option>
      <option>Gizem</option>
      <option>Belgesel</option>
    
					</select>
		<label>Gösterim Tarihi</label>
		<input type='date' name='g_tarihi' class='formelemani' value='".$film["gosterim_tarihi"]."'>
		<input class='formelemani' type='text' name='oyuncular'  value='".$film["oyuncular"]."'>
    <input class='formelemani' type='text' name='yonetmen'  value='".$film["yonetmeni"]."'>
		<input class='formelemani' type='text' name='suresi'  value='".$film["sure"]."'>
		<input class='formelemani' type='text' name='resim' value='".$film["resim"]."'>
		<label>ÖZET</label>
		<textarea class='formelemani ckeditor '   name='ozet' cols='35' rows='5'>
			".$film["ozet"]."
		</textarea>
         <button name='kaydet' class='formelemani' style='color:#fff;background-color: #f90;cursor: pointer;'>FİLMİ KAYDET</button>

	</form>
</div>
	
 "


 ?>
	


