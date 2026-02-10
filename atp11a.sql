-- phpMyAdmin SQL Dump
-- version 4.8.5
-- https://www.phpmyadmin.net/
--
-- Anamakine: 127.0.0.1:3306
-- Üretim Zamanı: 19 Mar 2024, 11:38:58
-- Sunucu sürümü: 5.7.26
-- PHP Sürümü: 7.2.18

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Veritabanı: `atp11a`
--

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `film`
--

DROP TABLE IF EXISTS `film`;
CREATE TABLE IF NOT EXISTS `film` (
  `film_id` int(11) NOT NULL AUTO_INCREMENT,
  `filmin_adi` varchar(100) COLLATE utf8_turkish_ci DEFAULT NULL,
  `gosterim_tarihi` date DEFAULT NULL,
  `sure` varchar(15) COLLATE utf8_turkish_ci DEFAULT NULL,
  `turu` varchar(25) COLLATE utf8_turkish_ci DEFAULT NULL,
  `yonetmeni` varchar(25) COLLATE utf8_turkish_ci DEFAULT NULL,
  `oyuncular` varchar(100) COLLATE utf8_turkish_ci DEFAULT NULL,
  `resim` varchar(50) COLLATE utf8_turkish_ci DEFAULT NULL,
  `ozet` text COLLATE utf8_turkish_ci,
  `onay` char(1) COLLATE utf8_turkish_ci DEFAULT NULL,
  PRIMARY KEY (`film_id`)
) ENGINE=MyISAM AUTO_INCREMENT=31 DEFAULT CHARSET=utf8 COLLATE=utf8_turkish_ci;

--
-- Tablo döküm verisi `film`
--

INSERT INTO `film` (`film_id`, `filmin_adi`, `gosterim_tarihi`, `sure`, `turu`, `yonetmeni`, `oyuncular`, `resim`, `ozet`, `onay`) VALUES
(4, 'Küçük Kadınlar', '2020-02-21', ' 135', 'Dram', 'Greta Gerwig', 'Emma Watson, Saoirse Ronan, Florence Pugh', 'img/kucuk-kadinlar.png', '																																																																																							Küçük Kadınlar, İç Savaş sonrası Amerika\'da yaşamlarını sürdürmeye çalışan dört kız kardeşin hikayesini anlatıyor. Meg, Jo, Beth ve Amy birbirinden tamamen farklı karaktere sahip dört kız kardeştir. Çocukluk dönmelerini geride bırakıp kadınlığa geçiş süreçlerinde kardeşler türlü dertlerle boğuşur. Babaları Amerikan İç Savaşı\'na katılan dört genç kız, anneleri ile birlikte yaşam mücadelesi vermeye başlar. Bu zorlu süreçte en büyük kazançları birbirlerinin yanında olmalarıdır. Her türlü zorluğu birlikte göğüsleyen kardeşler bu süreçte asıl mutluluğun sevgi olduğunu anlar.																																																																																							', '1'),
(5, 'Yeni Baştan Başla', '2020-02-14', '115', 'Dram', 'Nicolas Bedos', 'Doria Tillier, Daniel Auteuil, Guillaume Canet', 'img/yeni-bastan.png', '															Zamanda geriye dÃ¶nebilmek ve ilk aÅŸkla yeniden birlikte olmak. Filmin altmÄ±ÅŸlÄ± yaÅŸlarÄ±nÄ± geÃ§en baÅŸkarakteri Victor, iÅŸte tam da bÃ¶yle bir fÄ±rsata denk geliyor. Ã–zel bir firmanÄ±n desteÄŸiyle hayatÄ±nÄ±n en anlamlÄ± dÃ¶nemine, 40 yÄ±l Ã¶ncesine, hayatÄ±nÄ±n aÅŸkÄ±yla tanÄ±ÅŸtÄ±ÄŸÄ± gÃ¼nlere geri dÃ¶nÃ¼yor. Tabii profesyonel bir oyuncu, makyaj, tarihÃ§i ve set ekibinin yardÄ±mÄ±yla. Bu tatlÄ± romantik komedi FransÄ±z oyuncu, oyun yazarÄ±, tiyatro yÃ¶netmeni ve komedyen Nicolas Bedosâ€™nun ikinci filmi. Cannes Film Festivaliâ€™nin bu gizli yÄ±ldÄ±zÄ±, hem eÄŸlenceli hem dÃ¼ÅŸÃ¼ndÃ¼rÃ¼cÃ¼ hem de duygu dolu.				\r\n																								', '0'),
(12, 'Bayi Toplantısı', '2020-02-21', '115', 'Komedi', 'Bedran Güzel', ' Safa Sarı, Büşra Pekin, Onur Buldu, İbrahim Büyükak, Doğu Demirkol', 'img/bayi-toplantisi.png', '			 Küçük Esnaf, Yol Arkadaşım, Yol Arkadaşım 2’nin senaristi İbrahim Büyükak ve yönetmeni Bedran Güzel’den yepyeni bir komedi! Bayi Toplantısı için Anadolu’dan İstanbul‘a gelen üç beyaz eşyacının, üç günde hayatı ne kadar karışabilir? Namık, Sadık ve Adem hayatlarının sıkıntılı dönemlerini yaşarken yolları bir bayi toplantısında kesişir. Beklenmedik olaylar sonucu kendilerini çılgın bir soygun planının içinde bulurlar. Üç bayinin kurtulmak için birbirlerine güvenmekten ve hızlı hareket etmekten başka şansları yoktur. Küçük esnafların büyük hikâyesi hepimizi çok eğlendirecek...			\r\n						', '1'),
(13, 'The Call of the Wild', '2020-02-21', '110', 'Macera', 'Chris Sanders', 'Karen Gillan, Cara Gee, Harrison Ford', 'img/vahsetin-cagrisi.png', 'Beyaz Diş, Martin Eden, Demiryolu Serserileri gibi unutulmaz eserleri edebiyat dünyasına kazandıran Amerikalı yazar Jack London‘ın bir diğer romanı olan bu filmde, kızak çekmesi için Alaska’ya götürülen Buck adlı bir köpeğin yaşadıkları anlatılıyor. California’daki huzurlu hayatından koparılıp Alaska’da zorlu bir hayata uyum sağlamak zorunda Buck, zamanla bu vahşi dünyada kendi yerini buluyor.			\r\n									', '1'),
(14, 'Akıllı Balık', '2020-02-14', '60', 'Animasyon', 'June Taylor', '', 'img/akilli-balik.png', 'AKILLI BALIK okuluna hoş geldiniz. Genç balıklar okula gitmeyi çok seviyorlar. Çünkü onlar için okul, sevimli baloncuklarla ve mutlu dalgalarla eğlenip öğrendikleri macera dolu bir yer. İki kafadar balık Bella ve Milo okulun en iyi öğretmenine sahiptir. Onlara her gün yeni bir macera ile hayatı öğreten bilgi dolu bir öğretmenleri var. AKILLI BALIK küçüklerin eğlenceli ruhuna hitap ederken hem denizin macera dolu dünyasını keşfettiriyor hem de eğitici bir deneyim sunuyor.				\r\n						', '1'),
(23, 'Joker', '2019-10-04', '122', 'Suç', 'Todd Phillips', ' Joaquin Phoenix, Robert De Niro, Zazie Beetz', 'img/Joker_yeni.jpg', 'Joaquin Phoenix\'in başrolünde olduğu Joker, başarısız bir komedyen olan Arthur Fleck\'in, zihninin psikolojik olarak yavaş yavaş tekinsiz sulara yelken açmasıyla bildiğimiz anlamıyla Joker karakterine dönüşümünü konu ediniyor.				\r\n						', '1'),
(24, 'Vikingler Büyük Macera', '2020-02-21', '77', 'Animasyon', ' Éric Cazes', '', 'img/vikingler-buyuk-macera.png', '			Kendilerine has kültürleri, birbirleriyle kurdukları bağlar ve farklılıklarıyla çok sevdiğimiz Vikingler\'in animasyon filmi 21 Şubat\'ta vizyona girecek. Sevilen çizgi dizi serisinin yaratıcıları tarafından beyaz perdede ilk kez izleyeceğimiz animasyon filmi; aile sevgisi, dostluk ve cesaret temalarıyla dikkat çekiyor. 1980\'li yıllarda Türkiye\'de ilk kez yayınlanan ve çok sevilen çizgi filmler listesinin başında yer alan Vikingler o günden bugüne bir çok kuşağın beğenisini kazanmaya devam ediyor. Viki ve dostları Ylvi, Squirrel, Leif şef Halvar ve ekibiyle bilirkte yepyeni bir maceraya yelken açacaklar üstelik Viki\'nin annesi Ylva\'yı kurtarmak için!				\r\n						', '1'),
(25, 'Patron Gibi', '2020-02-28', '83', 'Komedi', 'Miguel Arteta', 'Rose Bryne, Salma Hayek, Lisa Kudrow', 'img/patron-gibi.png', '												Like a Boss, birlikte şirket kuran iki arkadaşın hikayesini konu ediyor. Yakın arkadaş olan Mia ve Mel, birlikte çalışmaya karar verir. Birbirlerinden oldukça farklı karakterlere sahip olan kadınlar, sıfırdan bir kozmetik şirketi kurar. Başlarda her şey yolunda gider. Mia ve Mel, yönettikleri şirketleri sayesinde hayatlarının en güzel dönemini yaşar. Ancak bir süre sonra bu iş, iki kadının dostluklarını tehlikeye sokar.				\r\n															', '1'),
(28, 'Oppenheimer', '2024-03-15', '3 sa', 'Bilim Kurgu', 'Christopher Nolan', 'Cillian Murphy, Emily Blunt, Matt Damon', 'img/Oppenheimer.png', 'Oppenheimer, Amerikalı fizikçi Julius Robert Oppenheimer\'ın hayatına odaklanıyor. Filmde Julius Robert Oppenheimer’ın, İkinci Dünya Savaşı sırasında atom bombasının geliştirilme sürecindeki rolü gözler önüne seriliyor.			\r\n		', '0'),
(29, 'Bana Beni Anlat', '2024-03-22', '1 sa 34 dk', 'Komedi', 'Fuat Yılmaz', 'Hande Arısoy, Eren Pekgöz, Cem Belevi', 'img/bana-beni-anlat.png', '<p>Film &Ouml;zeti</p>\r\n\r\n<p>Bana Beni Anlat, ge&ccedil;irdiği kaza sonucu unutkanlık hastalığına yakalanan gen&ccedil; bir adamın hikayesini konu ediyor. 30&rsquo;lu yaşlarının başında olan &Ccedil;ınar&rsquo;ın hayatı ge&ccedil;irdiği trafik kazası sonrası alt &uuml;st olur. Aldığı darbeler nedeniyle &Ccedil;ınar, demans hastalığının bir t&uuml;r&uuml;ne yakalanır. Hastalığın etkisiyle &Ccedil;ınar, okuduğu ya da izlediği şeylerin bilin&ccedil; altına yerleşmesiyle her g&uuml;n farklı bir mesleğe ilgi duyar. Bir g&uuml;n itfaiyeci olmak isterken başka bir g&uuml;n imam olmayı planlar. Kazada ailesini kaybedince amcası ile birlikte yaşamaya başlayan &Ccedil;ınar&#39;ın bu s&uuml;recinde destek olması i&ccedil;in bir yardımcı aranır. En b&uuml;y&uuml;k hayali oyuncu olmak olan ancak bir t&uuml;rl&uuml; hayallerine ulaşamayan hemşire &Ouml;yk&uuml;, işi kabul etmek zorunda kalır. İkisi arasında &ccedil;ok ge&ccedil;meden bambaşka bir bağ oluşacaktır.</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p>Bana Beni Anlat, ge&ccedil;irdiği kaza sonucu unutkanlık hastalığına yakalanan gen&ccedil; bir adamın hikayesini konu ediyor. 30&rsquo;lu yaşlarının başında olan &Ccedil;ınar&rsquo;ın hayatı ge&ccedil;irdiği trafik kazası sonrası alt &uuml;st olur. Aldığı darbeler nedeniyle &Ccedil;ınar, demans hastalığının bir t&uuml;r&uuml;ne yakalanır. Hastalığın etkisiyle &Ccedil;ınar, okuduğu ya da izlediği şeylerin bilin&ccedil; altına yerleşmesiyle her g&uuml;n farklı bir mesleğe ilgi duyar. Bir g&uuml;n itfaiyeci olmak isterken başka bir g&uuml;n imam olmayı planlar. Kazada ailesini kaybedince amcası ile birlikte yaşamaya başlayan &Ccedil;ınar&#39;ın bu s&uuml;recinde destek olması i&ccedil;in bir yardımcı aranır. En b&uuml;y&uuml;k hayali oyuncu olmak olan ancak bir t&uuml;rl&uuml; hayallerine ulaşamayan hemşire &Ouml;yk&uuml;, işi kabul etmek zorunda kalır. İkisi arasında &ccedil;ok ge&ccedil;meden bambaşka bir bağ oluşacaktır.</p>\r\n', '0'),
(30, 'Neandria', '2024-03-18', '1 sa 30 dk', 'Romantik', 'Reha Erdem', 'İzzy İsmail, Ahmet Rıfat Şungar, Deniz İlhan', 'img/neandria.png', '<p>Bir ekolojik olarak s&uuml;rd&uuml;r&uuml;lebilir film yapım girişimi olan Neandria, antik kentin yakınlarındaki yoksul bir k&ouml;yde, annesiyle birlikte yaşayan ve atletizm yarışlarına hazırlanan Suna adlı bir gen&ccedil; kadını odağına alıyor.</p>\r\n\r\n<p>Bir ekolojik olarak s&uuml;rd&uuml;r&uuml;lebilir film yapım girişimi olan Neandria, antik kentin yakınlarındaki yoksul bir k&ouml;yde, annesiyle birlikte yaşayan ve atletizm yarışlarına hazırlanan Suna adlı bir gen&ccedil; kadını odağına alıyor.</p>\r\n', '0');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
