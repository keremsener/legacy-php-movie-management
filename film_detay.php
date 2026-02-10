
	<style type="text/css">
		*{
			box-sizing: border-box


			;
		}
		.detay{
			background-color: #333;
			color:#aaa;
	width: 100%;
	margin: auto;
	padding: 10px;
	gap:15px;
	display: flex;
	justify-content: space-between;
		}
		.detay i{
			color:#fff;
		}
		.icerik{
			width: 70%;
		}

	</style>
</head>
<body>
 <?php 
    $sorgu=$conn->prepare("select * from film where film_id=?");
    $sorgu->execute([
    	$_GET["ID"]
    ]);

    $film=$sorgu->fetch();
     echo"  <div class='detay'>
	<img src='".$film["resim"]."'>
	<div class='icerik'>
		<p >Filmin Adı:".$film["filmin_adi"]."</p>
		<p>Yönetmeni:".$film["yonetmeni"]."</p>
		<p>Türü:".$film["turu"]."</p>
		
		<p>Oyuncular:".$film["oyuncular"]."</p>
		<p>Özet:".$film["ozet"]."</p>
      <p><i class='fa-regular fa-clock'></i> Süresi:".$film["sure"]."</p>
		<p><i class='fa-regular fa-calendar-days'></i> Vizyon Tarihi:".date('d-m-Y',strtotime($film["gosterim_tarihi"]))."</p>
	</div>
</div>";

  ?>	 




  

