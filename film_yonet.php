<style type="text/css">
    i{
        color:#f90;
        font-size: 20px;
    }
    body{
        background-color: rgb(0, 7, 31);
    }
    td{
        color:white;
    }
    
    a{
        text-decoration: none;
        color:orange;
    }
</style>
 <table class="custom-table">
     
            <tr>
            <th>S.N</th>
            <th>Resim</th>
            <th>Filmin Adı</th>
             <th>Türü</th>
            <th>Yönetmeni</th>
            <th>SİL</th>
            <th>ONAY</th>
            <th>DÜZENLE</th>
                
            </tr>
    
           <?php 
    $sorgu=$conn->prepare("select * from film order by film_id desc ");
        $sorgu->execute();
       $sayac=1;
      while ($film=$sorgu->fetch()) {
          if ($film["onay"]=="1") {
              $mesaj="<i style=' color: rgb(74, 207, 74);' class='fa-solid fa-thumbs-up'></i>";
          }
          else {
              $mesaj="<i style=' color: rgb(207, 74, 74);' class='fa-solid fa-thumbs-down'></i>";
          }
          echo" <tr>
            <td>".$sayac."</td>
            <td><img style='width:75px' src='".$film["resim"]."'></td>
            <td>".$film["filmin_adi"]."</td>
             <td>".$film["turu"]."</td>
            <td>".$film["yonetmeni"]."</td>
            <td><a href='film_sil.php?ID=".$film["film_id"]."'><i' class='fa-solid fa-trash'></i></a></td>
            <td><a href='film_onayla.php?ID=".$film["film_id"]."&ONAY=".$film["onay"]."'>".$mesaj."</a></td>
            <td><a href='index.php?sayfa=guncelle&ID=".$film["film_id"]."'><i style=' color: #007bff;' class='fa-solid fa-arrows-rotate'></i></a> </td>
            </tr>";
            $sayac++;
            
      }
            ?>
           
    
          
             
 
                 
   </table>
 