-- 2026-12-29. All 8 shop pages vs WooCommerce /wp-json/wc/store/v1/products.
-- 86 product forms, 2 solutions excluded. Codes are explicit dropdown values,
-- including listed powers temporarily out of stock. No inventory edits.
-- Supplier Monthly category includes 3-month products. Yanna is separate from New Yanna.
-- PDF names retained for Aster, Aurora, Atlantis and Camarel (supplier Caramel).
begin;
lock table public.products, public.prescription_powers in share row exclusive mode;
create temporary table incoming on commit drop as select * from jsonb_to_recordset($rows$
[
{"supplier_id":3055,"slug":"strawberry-brown","name":"Strawberry","colour":"Brown","duration":"Yearly","dia":14.2,"source":"https://www.jeucons.my/product/strawberry-brown-14-2mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800,850,900,1000]},
{"supplier_id":3024,"slug":"rere-blue","name":"Rere","colour":"Blue","duration":"Yearly","dia":14.0,"source":"https://www.jeucons.my/product/rere-blue-14mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800]},
{"supplier_id":2978,"slug":"rere-brown","name":"Rere","colour":"Brown","duration":"Yearly","dia":14.0,"source":"https://www.jeucons.my/product/rere-brown-14mm/","codes":[0,100,150,200,250,300,400,450,500,550,600,650,700,750,800]},
{"supplier_id":2926,"slug":"mio-brown","name":"Mio","colour":"Brown","duration":"Monthly","dia":14.5,"source":"https://www.jeucons.my/product/mio-brown-14-5mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800,850,900,950,1000]},
{"supplier_id":2899,"slug":"cleo-hazel","name":"Cleo","colour":"Hazel","duration":"Yearly","dia":14.2,"source":"https://www.jeucons.my/product/2899/","codes":[0,100,150,200,250,300,350,400,450,500,550,600]},
{"supplier_id":2883,"slug":"cleo-grey","name":"Cleo","colour":"Grey","duration":"Yearly","dia":14.2,"source":"https://www.jeucons.my/product/2883/","codes":[0,100,150,200,250,300,350,400,450,500,550,600]},
{"supplier_id":2840,"slug":"younth-brown","name":"Younth","colour":"Brown","duration":"Yearly","dia":14.5,"source":"https://www.jeucons.my/product/younth-brown-14-5mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800,850,900,950,1000]},
{"supplier_id":2813,"slug":"butter-choco","name":"Butter","colour":"Choco","duration":"Yearly","dia":14.5,"source":"https://www.jeucons.my/product/butter-choco-14-5mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800,850,900,950,1000]},
{"supplier_id":2785,"slug":"younth-grey","name":"Younth","colour":"Grey","duration":"Yearly","dia":14.5,"source":"https://www.jeucons.my/product/younth-grey-14-5mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800,850,900,950,1000]},
{"supplier_id":2720,"slug":"ummi-choco","name":"Ummi","colour":"Choco","duration":"Monthly","dia":null,"source":"https://www.jeucons.my/product/ummi-choco/","codes":[0,100,125,150,175,200,225,250,275,300,325,350,375,400,425,450,475,500]},
{"supplier_id":2678,"slug":"droppie-grey","name":"Droppie","colour":"Grey","duration":"Yearly","dia":14.2,"source":"https://www.jeucons.my/product/droppie-grey/","codes":[0,100,150,200,250,300,350,400,450,500,550,600]},
{"supplier_id":2613,"slug":"bobo-black","name":"Bobo","colour":"Black","duration":"Monthly","dia":14.5,"source":"https://www.jeucons.my/product/bobo-black-14-5mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600]},
{"supplier_id":2546,"slug":"rosewood","name":"Rosewood","colour":"Unspecified","duration":"Yearly","dia":14.2,"source":"https://www.jeucons.my/product/rosewood-14-2mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800]},
{"supplier_id":2480,"slug":"sugarain-grey","name":"Sugarain","colour":"Grey","duration":"Monthly","dia":14.5,"source":"https://www.jeucons.my/product/sugarain-grey-14-5mm/","codes":[0,100,125,150,175,200,225,250,275,300,325,350,375,400,425,450,475,500,550,600,650,700,750,800]},
{"supplier_id":2449,"slug":"allure-brown","name":"Allure","colour":"Brown","duration":"Monthly","dia":14.5,"source":"https://www.jeucons.my/product/allure-brown-14-5mm/","codes":[0,100,150,200,250,300,350,400,450,500]},
{"supplier_id":2420,"slug":"atlantis-brown","name":"Atlantis","colour":"Brown","duration":"Monthly","dia":14.2,"source":"https://www.jeucons.my/product/jeucons-atlantis-14-2mm/","codes":[0,100,125,150,175,200,225,250,275,300,325,350,375,400,425,450,475,500,550,600,650,700,750,800]},
{"supplier_id":2388,"slug":"haru-brown","name":"Haru","colour":"Brown","duration":"Monthly","dia":14.2,"source":"https://www.jeucons.my/product/haru-brown-14-2mm/","codes":[0,100,125,150,175,200,225,250,275,300,325,350,375,400,425,450,475,500,550,600,650,700,750,800]},
{"supplier_id":2359,"slug":"glowy-brown","name":"Glowy","colour":"Brown","duration":"Monthly","dia":14.5,"source":"https://www.jeucons.my/product/jeu019-glowy-brown-14-5mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800,850,900,950,1000]},
{"supplier_id":2335,"slug":"glowy-pink","name":"Glowy","colour":"Pink","duration":"Monthly","dia":14.5,"source":"https://www.jeucons.my/product/2335/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800,850,900,950,1000]},
{"supplier_id":2302,"slug":"maxxi-brown","name":"Maxxi","colour":"Brown","duration":"Monthly","dia":14.2,"source":"https://www.jeucons.my/product/maxxi-brown-14-2mm/","codes":[0,100,125,150,175,200,225,250,275,300,325,350,375,400,425,450,475,500,550,600,650,700,750,800]},
{"supplier_id":2256,"slug":"smoky-blue","name":"Smoky","colour":"Blue","duration":"Monthly","dia":14.5,"source":"https://www.jeucons.my/product/jeu018-smoky-blue-14-5mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600]},
{"supplier_id":2192,"slug":"night-brown","name":"Night","colour":"Brown","duration":"Yearly","dia":14.5,"source":"https://www.jeucons.my/product/night-brown-14-5mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800,850,900,950,1000]},
{"supplier_id":2163,"slug":"night-grey","name":"Night","colour":"Grey","duration":"Yearly","dia":14.5,"source":"https://www.jeucons.my/product/night-grey-14-5mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800,850,900,950,1000]},
{"supplier_id":2130,"slug":"natural-black","name":"Natural","colour":"Black","duration":"Monthly","dia":14.2,"source":"https://www.jeucons.my/product/natural-black-14-2mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800]},
{"supplier_id":2095,"slug":"rose-violet","name":"Rose","colour":"Violet","duration":"Yearly","dia":14.2,"source":"https://www.jeucons.my/product/rose-violet-14-2mm-2/","codes":[0,100,125,150,175,200,225,250,275,300,325,350,375,400,425,450,475,500,550,600,650,700,750,800]},
{"supplier_id":2038,"slug":"sugarain-black","name":"Sugarain","colour":"Black","duration":"Monthly","dia":14.5,"source":"https://www.jeucons.my/product/sugarain-black-14-5mm/","codes":[0,100,125,150,175,200,225,250,275,300,325,350,375,400,425,450,475,500,550,600,650,700,750,800]},
{"supplier_id":2009,"slug":"mossy-choco","name":"Mossy","colour":"Choco","duration":"Monthly","dia":14.5,"source":"https://www.jeucons.my/product/mossy-choco-14-5mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800]},
{"supplier_id":1966,"slug":"lorra-pink","name":"Lorra","colour":"Pink","duration":"Monthly","dia":14.2,"source":"https://www.jeucons.my/product/jeucons-lorra-pink-14-2mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800,850,900,950,1000]},
{"supplier_id":1926,"slug":"king-black","name":"King","colour":"Black","duration":"Monthly","dia":14.5,"source":"https://www.jeucons.my/product/king-black-14-5mm/","codes":[0,100,125,150,175,200,225,250,275,300,325,350,375,400,425,450,475,500,550,600,650,700,750,800,850,900,950,1000]},
{"supplier_id":1907,"slug":"juicy-grey","name":"Juicy","colour":"Grey","duration":"Yearly","dia":14.5,"source":"https://www.jeucons.my/product/juicy-grey/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800]},
{"supplier_id":1849,"slug":"jelly-grey","name":"Jelly","colour":"Grey","duration":"Yearly","dia":14.5,"source":"https://www.jeucons.my/product/jelly-grey-14-5mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800]},
{"supplier_id":1815,"slug":"juicy-brown","name":"Juicy","colour":"Brown","duration":"Yearly","dia":14.5,"source":"https://www.jeucons.my/product/juicy-brown-14-5mm/","codes":[0,125,150,175,200,225,250,275,300,325,350,375,400,425,450,475,500,550,600,650,700,750,800]},
{"supplier_id":1778,"slug":"gloam-brown","name":"Gloam","colour":"Brown","duration":"Monthly","dia":14.5,"source":"https://www.jeucons.my/product/gloam-brown-14-5mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800,850,900,950,1000]},
{"supplier_id":1751,"slug":"gloam-grey","name":"Gloam","colour":"Grey","duration":"Monthly","dia":14.5,"source":"https://www.jeucons.my/product/gloam-grey-14-5mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800,850,900,950,1000]},
{"supplier_id":1718,"slug":"canna-grey","name":"Canna","colour":"Grey","duration":"Monthly","dia":14.2,"source":"https://www.jeucons.my/product/canna-grey-14-2mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800]},
{"supplier_id":1698,"slug":"canna-brown","name":"Canna","colour":"Brown","duration":"Monthly","dia":14.2,"source":"https://www.jeucons.my/product/canna-brown-14-2mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800]},
{"supplier_id":1672,"slug":"canna-pink","name":"Canna","colour":"Pink","duration":"Monthly","dia":14.2,"source":"https://www.jeucons.my/product/canna-pink-14-2mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800]},
{"supplier_id":1629,"slug":"vivi-brown","name":"Vivi","colour":"Brown","duration":"Monthly","dia":null,"source":"https://www.jeucons.my/product/vivi-brown-14-0mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800]},
{"supplier_id":1605,"slug":"vivi-grey","name":"Vivi","colour":"Grey","duration":"Monthly","dia":null,"source":"https://www.jeucons.my/product/vivi-grey-14mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800]},
{"supplier_id":1579,"slug":"rome-blue","name":"Rome","colour":"Blue","duration":"Monthly","dia":null,"source":"https://www.jeucons.my/product/rome-blue-14-2mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800]},
{"supplier_id":1522,"slug":"ring-grey","name":"Ring","colour":"Grey","duration":"Monthly","dia":14.0,"source":"https://www.jeucons.my/product/jeu012-ring-grey-14mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800,850,900,950,1000]},
{"supplier_id":1493,"slug":"ring-brown","name":"Ring","colour":"Brown","duration":"Monthly","dia":14.0,"source":"https://www.jeucons.my/product/jeu012-ring-brown-14mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800,850,900,950,1000]},
{"supplier_id":1456,"slug":"dreamy-grey","name":"Dreamy","colour":"Grey","duration":"Monthly","dia":14.5,"source":"https://www.jeucons.my/product/jeu015-dreamy-grey-14-5mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800,850,900,950,1000]},
{"supplier_id":1431,"slug":"dreamy-brown","name":"Dreamy","colour":"Brown","duration":"Monthly","dia":14.5,"source":"https://www.jeucons.my/product/jeu015-dreamy-brown-14-5mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800,850,900,950,1000]},
{"supplier_id":1392,"slug":"lorra-brown","name":"Lorra","colour":"Brown","duration":"Monthly","dia":14.2,"source":"https://www.jeucons.my/product/lorra-brown-14-2mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800,850,900,950,1000]},
{"supplier_id":1370,"slug":"venus-brown","name":"Venus","colour":"Brown","duration":"Monthly","dia":14.2,"source":"https://www.jeucons.my/product/venus-brown-14-2mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800]},
{"supplier_id":1320,"slug":"aurora-premium-blue","name":"Aurora","colour":"Premium Blue","duration":"Monthly","dia":14.5,"source":"https://www.jeucons.my/product/aurora-blue-14-5mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800]},
{"supplier_id":1296,"slug":"aurora-grey-green","name":"Aurora","colour":"Grey Green","duration":"Monthly","dia":14.5,"source":"https://www.jeucons.my/product/aurora-grey-green-14-5mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800]},
{"supplier_id":1263,"slug":"leen-pink","name":"Leen","colour":"Pink","duration":"Monthly","dia":14.5,"source":"https://www.jeucons.my/product/leen-pink-14-5mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800,850,900,950,1000]},
{"supplier_id":1232,"slug":"cherry-baby-brown","name":"Cherry Baby","colour":"Brown","duration":"Monthly","dia":14.5,"source":"https://www.jeucons.my/product/cherrybaby-brown-14-5mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800,850,900,950,1000]},
{"supplier_id":1202,"slug":"cherry-baby-grey","name":"Cherry Baby","colour":"Grey","duration":"Monthly","dia":14.5,"source":"https://www.jeucons.my/product/cherrybaby-grey-14-5mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800,850,900,950,1000]},
{"supplier_id":1166,"slug":"leen-grey","name":"Leen","colour":"Grey","duration":"Monthly","dia":14.5,"source":"https://www.jeucons.my/product/leen-grey-14-5mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800,850,900,950,1000]},
{"supplier_id":1139,"slug":"leen-brown","name":"Leen","colour":"Brown","duration":"Monthly","dia":14.5,"source":"https://www.jeucons.my/product/leen-brown-14-5mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800,850,900,950,1000]},
{"supplier_id":1108,"slug":"woodnight-coco","name":"Woodnight","colour":"Coco","duration":"Monthly","dia":14.2,"source":"https://www.jeucons.my/product/woodnight-coco-14-2mm/","codes":[0,100,125,150,175,200,225,250,275,300,325,350,375,400,425,450,475,500,550,600,650,700,750,800]},
{"supplier_id":1081,"slug":"woodnight-black","name":"Woodnight","colour":"Black","duration":"Monthly","dia":14.2,"source":"https://www.jeucons.my/product/woodnight-black-14-2mm/","codes":[0,100,125,150,175,200,225,250,275,300,325,350,375,400,425,450,475,500,550,600,650,700,750,800]},
{"supplier_id":1054,"slug":"hanaka-brown","name":"Hanaka","colour":"Brown","duration":"Monthly","dia":14.5,"source":"https://www.jeucons.my/product/hanaka-brown-14-5mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700]},
{"supplier_id":1034,"slug":"hanaka-grey","name":"Hanaka","colour":"Grey","duration":"Monthly","dia":14.5,"source":"https://www.jeucons.my/product/hanaka-grey-14-5mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700]},
{"supplier_id":1013,"slug":"frenchie-grey","name":"Frenchie","colour":"Grey","duration":"Monthly","dia":14.5,"source":"https://www.jeucons.my/product/frenchie-grey-14-5mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800]},
{"supplier_id":978,"slug":"yanna-grey","name":"Yanna","colour":"Grey","duration":"Monthly","dia":14.2,"source":"https://www.jeucons.my/product/yanna-grey-14-2mm/","codes":[0,100,125,150,175,200,225,250,275,300,325,350,375,400,425,450,475,500,550,600,650,700,750,800,850,900,950,1000]},
{"supplier_id":941,"slug":"yanna-brown","name":"Yanna","colour":"Brown","duration":"Monthly","dia":14.2,"source":"https://www.jeucons.my/product/yanna-brown-14-2mm/","codes":[0,100,125,150,175,200,225,250,275,300,325,350,375,400,425,450,475,500,550,600,650,700,750,800,850,900,950,1000]},
{"supplier_id":899,"slug":"snow-choco","name":"Snow","colour":"Choco","duration":"Monthly","dia":14.5,"source":"https://www.jeucons.my/product/snow-choco-14-5mm/","codes":[0,100,125,150,175,200,225,250,275,300,325,350,375,400,425,450,475,500,550,600,650,700,750,800,850,900,950,1000]},
{"supplier_id":876,"slug":"aster-skin-beige","name":"Aster","colour":"Skin Beige","duration":"Monthly","dia":14.2,"source":"https://www.jeucons.my/product/aster-brown/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800]},
{"supplier_id":846,"slug":"aster-cafe-choco","name":"Aster","colour":"Cafe Choco","duration":"Monthly","dia":14.2,"source":"https://www.jeucons.my/product/aster-cafe-14-2mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800]},
{"supplier_id":813,"slug":"aster-grey","name":"Aster","colour":"Grey","duration":"Monthly","dia":14.2,"source":"https://www.jeucons.my/product/aster-grey-14-2mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800]},
{"supplier_id":778,"slug":"glaze-brown","name":"Glaze","colour":"Brown","duration":"Monthly","dia":null,"source":"https://www.jeucons.my/product/glaze-brown-14-5mm/","codes":[0,100,125,150,175,200,225,250,275,300,325,350,375,400,425,450,475,500,550,600,650,700,750,800,850,900,950,1000]},
{"supplier_id":745,"slug":"glaze-grey","name":"Glaze","colour":"Grey","duration":"Monthly","dia":null,"source":"https://www.jeucons.my/product/glaze-grey-14-5mm/","codes":[0,100,125,150,175,200,225,250,275,300,325,350,375,400,425,450,475,500,550,600,650,700,750,800,850,900,950,1000]},
{"supplier_id":665,"slug":"camarel-blue","name":"Caramel","colour":"Blue","duration":"Monthly","dia":14.2,"source":"https://www.jeucons.my/product/caramel-blue-14-2mm/","codes":[0,100,125,150,175,200,225,250,275,300,325,350,375,400,425,450,475,500,550,600,650,700,750,800,850,900,950,1000]},
{"supplier_id":641,"slug":"camarel-brown","name":"Caramel","colour":"Brown","duration":"Monthly","dia":14.2,"source":"https://www.jeucons.my/product/caramel-brown-14-2mm/","codes":[0,100,125,150,175,200,225,250,275,300,325,350,375,400,425,450,475,500,550,600,650,700,750,800,850,900,950,1000]},
{"supplier_id":616,"slug":"ellie-brown","name":"Ellie","colour":"Brown","duration":"Monthly","dia":14.5,"source":"https://www.jeucons.my/product/ellie-brown-14-5mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800,850]},
{"supplier_id":589,"slug":"ellie-grey","name":"Ellie","colour":"Grey","duration":"Monthly","dia":14.5,"source":"https://www.jeucons.my/product/ellie-grey-14-5mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800,850]},
{"supplier_id":564,"slug":"glam-brown","name":"Glam","colour":"Brown","duration":"Monthly","dia":14.2,"source":"https://www.jeucons.my/product/glam-brown-14-2mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600]},
{"supplier_id":537,"slug":"chu-chu-brown","name":"Chu Chu","colour":"Brown","duration":"Monthly","dia":14.5,"source":"https://www.jeucons.my/product/537/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800,850,900,950,1000]},
{"supplier_id":508,"slug":"chu-chu-grey","name":"Chu Chu","colour":"Grey","duration":"Monthly","dia":14.5,"source":"https://www.jeucons.my/product/chuchu-grey-14-5mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800,850,900,950,1000]},
{"supplier_id":486,"slug":"gloria-grey","name":"Gloria","colour":"Grey","duration":"Monthly","dia":14.2,"source":"https://www.jeucons.my/product/gloria-grey-14-2mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600]},
{"supplier_id":467,"slug":"gloria-brown","name":"Gloria","colour":"Brown","duration":"Monthly","dia":14.2,"source":"https://www.jeucons.my/product/gloria-brown-14-2mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600]},
{"supplier_id":444,"slug":"bloom-blue","name":"Bloom","colour":"Blue","duration":"Monthly","dia":14.5,"source":"https://www.jeucons.my/product/bloom-blue-14-5mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800]},
{"supplier_id":423,"slug":"bloom-brown","name":"Bloom","colour":"Brown","duration":"Monthly","dia":14.5,"source":"https://www.jeucons.my/product/bloom-brown-14-5mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800]},
{"supplier_id":400,"slug":"bloom-grey","name":"Bloom","colour":"Grey","duration":"Monthly","dia":14.5,"source":"https://www.jeucons.my/product/bloom-grey-14-5mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800]},
{"supplier_id":374,"slug":"mina-grey","name":"Mina","colour":"Grey","duration":"Monthly","dia":14.3,"source":"https://www.jeucons.my/product/mina-grey-14-3mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800,850,900,950,1000]},
{"supplier_id":347,"slug":"mina-brown","name":"Mina","colour":"Brown","duration":"Monthly","dia":14.3,"source":"https://www.jeucons.my/product/mina-brown-14-3mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800,850,900,950,1000]},
{"supplier_id":328,"slug":"hera-grey","name":"Hera","colour":"Grey","duration":"Monthly","dia":null,"source":"https://www.jeucons.my/product/hera-grey-14-5mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650]},
{"supplier_id":305,"slug":"hera-brown","name":"Hera","colour":"Brown","duration":"Monthly","dia":14.2,"source":"https://www.jeucons.my/product/hera-brown-14-2mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700]},
{"supplier_id":258,"slug":"hera-pink","name":"Hera","colour":"Pink","duration":"Monthly","dia":14.2,"source":"https://www.jeucons.my/product/hera-pink-14-2mm/","codes":[0,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800]},
{"supplier_id":254,"slug":"nuna-brown","name":"Nuna","colour":"Brown","duration":"Monthly","dia":14.5,"source":"https://www.jeucons.my/product/nuna-brown-14-5mm/","codes":[0,100,125,150,175,200,225,250,275,300,325,350,375,400,425,450,475,500,550,600,650,700,750,800]},
{"supplier_id":226,"slug":"nuna-grey","name":"Nuna","colour":"Grey","duration":"Monthly","dia":14.5,"source":"https://www.jeucons.my/product/nuna-grey-14-5mm/","codes":[0,100,125,150,175,200,225,250,275,300,325,350,375,400,425,450,475,500,550,600,650,700,750,800]},
{"supplier_id":63,"slug":"mimie-brown","name":"Mimie","colour":"Brown","duration":"Monthly","dia":14.5,"source":"https://www.jeucons.my/product/mimie-brown-14-5mm/","codes":[0,100,125,150,175,200,225,250,275,300,325,350,375,400,425,450,475,500,550,600,650,700,750,800]}
]
$rows$::jsonb) as r(supplier_id int,slug text,name text,colour text,duration text,dia numeric,source text,codes int[]);
alter table incoming add primary key(slug);
do $$
begin
 if (select count(*) from incoming)<>86 or (select sum(cardinality(codes)) from incoming)<>1626
 or exists(select from incoming i left join public.collections c on c.slug=lower(i.duration)||'-lens' where c.id is null or c.archived_at is not null)
 or exists(select from incoming i join public.products p using(slug) where p.archived_at is not null or not p.is_published or p.wearing_duration is distinct from i.duration or lower(p.colour) is distinct from lower(i.colour) or lower(p.name) is distinct from lower(i.name) and i.name<>'Caramel')
 or exists(select from incoming i join public.products p on p.slug<>i.slug and (p.source_reference=i.source or (lower(p.name)=lower(i.name) and lower(p.colour)=lower(i.colour) and p.wearing_duration=i.duration)))
 then raise exception 'Check product identity, publication or collections'; end if;
end $$;
create schema if not exists private;
create table if not exists private.jeucons_before_20261229 (snapshot_id int primary key, saved_at timestamptz default now(), products jsonb, powers jsonb);
revoke all on private.jeucons_before_20261229 from public, anon, authenticated;
insert into private.jeucons_before_20261229(snapshot_id, products, powers)
select 1,(select jsonb_agg(p) from public.products p),(select jsonb_agg(x) from public.prescription_powers x)
on conflict do nothing;
insert into public.products(collection_id,name,slug,colour,wearing_duration,diameter_mm,source_reference,is_published)
select c.id,i.name,i.slug,i.colour,i.duration,i.dia,i.source,true from incoming i join public.collections c on c.slug=lower(i.duration)||'-lens'
on conflict(slug) do nothing;
create temporary table desired on commit drop as
select p.id product_id, -code/100.0 diopter from incoming i join public.products p using(slug) cross join lateral unnest(i.codes) code;
alter table desired add primary key(product_id,diopter);
update public.prescription_powers x set is_available=false
where x.is_available and exists(select from desired d where d.product_id=x.product_id)
and not exists(select from desired d where d.product_id=x.product_id and d.diopter=x.diopter);
insert into public.prescription_powers as x(product_id,diopter,is_available)
select product_id,diopter,true from desired
on conflict(product_id,diopter) do update set is_available=true where not x.is_available;
do $$
begin
 if (select count(distinct product_id) from desired)<>86 or
 (select count(*) from desired join public.prescription_powers using(product_id,diopter) where is_available)<>1626
 or (select count(*) from public.prescription_powers x join public.products p on p.id=x.product_id join incoming i using(slug) where x.is_available)<>1626
 then raise exception 'Catalogue verification failed'; end if;
end $$;
commit;
