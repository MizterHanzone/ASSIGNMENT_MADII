import 'model/category_model.dart';
import 'model/category_with_product_model.dart';
import 'model/product_model.dart';

class StaticData {
  static List<String> carouselImages = [
    "https://static.vecteezy.com/system/resources/previews/001/254/657/non_2x/grocery-store-online-banner-template-with-phone-groceries-and-foliage-elements-vector.jpg",
    "https://static.vecteezy.com/system/resources/thumbnails/007/862/487/small_2x/modern-banner-with-grocery-basket-full-of-fruits-organic-grocery-shopping-web-banner-design-for-store-online-market-home-delivery-flat-illustration-horizontal-background-fruit-poster-vector.jpg",
    "https://static.vecteezy.com/system/resources/previews/001/254/407/non_2x/online-grocery-shopping-banner-template-with-produce-vector.jpg",
  ];

  static List<CategoryModel> categories = [
    CategoryModel(id: 1, name: "Fruits", photo: "https://zucchini.co.ke/cdn/shop/collections/fruit_6c22f2fd-8fa9-4417-a6a3-917ffc5cde9e.jpg?v=1724505412"),
    CategoryModel(id: 2, name: "Vegetables", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSf6cUATTzUyBganYa1z5kX8lACaW5MT4mBfw&s"),
    CategoryModel(id: 3, name: "Bakery", photo: "https://tb-static.uber.com/prod/image-proc/processed_images/76302ee82180982c1321b2d29755fe41/783282f6131ef2258e5bcd87c46aa87e.webp"),
    CategoryModel(id: 4, name: "Dairy", photo: "https://mzfoodtest.com/wp-content/uploads/2022/06/dairy-products.jpg"),
    CategoryModel(id: 5, name: "Meat", photo: "https://www.aicr.org/wp-content/uploads/2019/11/redmeats.png"),
    CategoryModel(id: 6, name: "Seafood", photo: "https://domf5oio6qrcr.cloudfront.net/medialibrary/16013/conversions/p1-seafoodcollage-hh0125-gi1185677996-thumb.jpg"),
    CategoryModel(id: 7, name: "Snacks", photo: "https://snackboxusa.com/cdn/shop/files/SS13_2024_Main_2.jpg?v=1747761954&width=1080"),
    CategoryModel(id: 8, name: "Beverages", photo: "https://thumbs.dreamstime.com/b/cans-beverages-19492376.jpg"),
    CategoryModel(id: 9, name: "Frozen Foods", photo: "https://static.wixstatic.com/media/9bc315_d8505b78b7d442b69a1c4dc2ed62c246~mv2.webp/v1/fill/w_1530,h_1080,al_c/9bc315_d8505b78b7d442b69a1c4dc2ed62c246~mv2.webp"),
    CategoryModel(id: 10, name: "Condiments", photo: "https://m.media-amazon.com/images/S/assets.wholefoodsmarket.com//content/29/37/245770cb4243818a3135aff46c3d/2022-cen-condimentstrends-hero-2280x1282.png"),
  ];

  static List<CategoryWithProducts> categoryList = [
    CategoryWithProducts(
      categoryName: "Fruits",
      products: [
        ProductModel(id: 1, name: "Apple", photo: "https://5.imimg.com/data5/AK/RA/MY-68428614/apple.jpg", price: 1.5, rating: 4.5, uom: "kg", favoriteCount: 20),
        ProductModel(id: 2, name: "Banana", photo: "https://www.bobtailfruit.co.uk/media/mageplaza/blog/post/4/2/42e9as7nataai4a6jcufwg.jpeg", price: 0.99, rating: 4.7, uom: "dozen", favoriteCount: 15),
        ProductModel(id: 3, name: "Orange", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQsa3K1PkfEgVzc6JeayE-uGwejpsBDBbVBUw&s", price: 1.2, rating: 4.6, uom: "kg", favoriteCount: 12),
        ProductModel(id: 4, name: "Grapes", photo: "https://img.imageboss.me/fourwinds/width/425/dpr:2/shop/products/rubyseedlessgrapes.jpg?v=1729716408", price: 2.5, rating: 4.8, uom: "kg", favoriteCount: 10),
        ProductModel(id: 5, name: "Mango", photo: "https://5.imimg.com/data5/SELLER/Default/2023/6/318348003/RE/QT/DJ/45117192/fresh-kesar-mango-500x500.jpg", price: 1.8, rating: 4.9, uom: "kg", favoriteCount: 18),
        ProductModel(id: 6, name: "Strawberry", photo: "https://www.1stchoicefruitveg.com.au/cdn/shop/products/Strawberry-Transparent-Background_large.png?v=1537694322", price: 3.0, rating: 4.7, uom: "box", favoriteCount: 14),
      ],
    ),
    CategoryWithProducts(
      categoryName: "Vegetables",
      products: [
        ProductModel(id: 7, name: "Tomato", photo: "https://www.fervalle.com/wp-content/uploads/2022/07/580b57fcd9996e24bc43c23b-1024x982.png", price: 2.0, rating: 4.3, uom: "kg", favoriteCount: 12),
        ProductModel(id: 8, name: "Carrot", photo: "https://cdn11.bigcommerce.com/s-kc25pb94dz/images/stencil/1280x1280/products/271/762/Carrot__40927.1634584458.jpg?c=2", price: 1.2, rating: 4.8, uom: "kg", favoriteCount: 18),
        ProductModel(id: 9, name: "Potato", photo: "https://m.media-amazon.com/images/I/41QKCkQ2A5L.jpg", price: 1.0, rating: 4.6, uom: "kg", favoriteCount: 11),
        ProductModel(id: 10, name: "Broccoli", photo: "https://www.healthyfood.com/wp-content/uploads/2017/03/What_to_do_with_broccoli-1-1024x768.jpg", price: 1.5, rating: 4.7, uom: "kg", favoriteCount: 14),
        ProductModel(id: 11, name: "Cucumber", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRR9nuzYp-FJa78o7j5MVELZs5kW5xD0LUrpg&s", price: 1.3, rating: 4.5, uom: "kg", favoriteCount: 9),
        ProductModel(id: 12, name: "Spinach", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR8CxA-21FrFGsaUslD0kliJ0KyuU-RCV4Ucg&s", price: 1.4, rating: 4.8, uom: "bunch", favoriteCount: 13),
      ],
    ),
    CategoryWithProducts(
      categoryName: "Bakery",
      products: [
        ProductModel(id: 13, name: "White Bread", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRZm3_nTN0CfwZ1PK5iDpGj_dAEvrqteD2DiQ&s", price: 1.5, rating: 4.4, uom: "loaf", favoriteCount: 25),
        ProductModel(id: 14, name: "Baguette", photo: "https://www.delifrance-eshop.sg/cdn/shop/files/delifrance-white-baguette-sandwich-singapore.png?v=1747214696", price: 2.0, rating: 4.6, uom: "piece", favoriteCount: 18),
        ProductModel(id: 15, name: "Croissant", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTWF7xA1DEk-0L8ef09zigUtfnvHMYw2F-6kg&s", price: 1.8, rating: 4.7, uom: "piece", favoriteCount: 22),
        ProductModel(id: 16, name: "Muffin", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTrm3PbxGK6r951T-jvTxcG__qrzTGhroDteg&s", price: 2.5, rating: 4.5, uom: "piece", favoriteCount: 19),
        ProductModel(id: 17, name: "Donut", photo: "https://cdn.craft.cloud/224393fa-1975-4d80-9067-ada3cb5948ca/assets/donut_detail_1-0016_2022.jpg", price: 1.2, rating: 4.3, uom: "piece", favoriteCount: 21),
        ProductModel(id: 18, name: "Bagel", photo: "https://bakerbettie.com/wp-content/uploads/2016/03/new-york-bagels-square-2-735x735.jpg", price: 1.7, rating: 4.6, uom: "piece", favoriteCount: 17),
      ],
    ),
    CategoryWithProducts(
      categoryName: "Dairy",
      products: [
        ProductModel(id: 19, name: "Milk", photo: "https://www.foremostthailand.com/wp-content/uploads/2022/03/plain-fat-0.png", price: 1.2, rating: 4.5, uom: "liter", favoriteCount: 25),
        ProductModel(id: 20, name: "Cheddar Cheese", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRvrXhWC0dQ004HxWQ15qJSSTy8o916leYX4A&s", price: 3.5, rating: 4.7, uom: "block", favoriteCount: 18),
        ProductModel(id: 21, name: "Mozzarella Cheese", photo: "https://cdn.store-assets.com/s/352029/i/52426942.jpeg?width=1024", price: 3.8, rating: 4.6, uom: "block", favoriteCount: 20),
        ProductModel(id: 22, name: "Yogurt", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQLlX-SZ_7XtBnf9a0DZHJSDbv_leVoFjYyuQ&s", price: 0.99, rating: 4.4, uom: "cup", favoriteCount: 22),
        ProductModel(id: 23, name: "Butter", photo: "https://shop.wattsfarms.co.uk/cdn/shop/files/Butter_c0a4a5f3-8ad8-44a1-8fbd-a87508ad626e.jpg?v=1739282389", price: 2.5, rating: 4.8, uom: "pack", favoriteCount: 17),
        ProductModel(id: 24, name: "Cream Cheese", photo: "https://houseofnasheats.com/wp-content/uploads/2021/04/best-cream-cheese-frosting-recipe-square-1.jpg", price: 2.8, rating: 4.6, uom: "pack", favoriteCount: 15),
        ProductModel(id: 25, name: "Ice Cream", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR_xscZMrTqzbkzDbNECF8-DS6p40DpFVFtSA&s", price: 4.5, rating: 4.9, uom: "tub", favoriteCount: 30),
        ProductModel(id: 26, name: "Sour Cream", photo: "https://www.southernliving.com/thmb/Av2kYK_qtLG68Kjsz658t1L74v8=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/GettyImages-497100969-2000-bcc4707e1b0a4003a1bff82a848b46d7.jpg", price: 2.2, rating: 4.5, uom: "cup", favoriteCount: 12),
        ProductModel(id: 27, name: "Cottage Cheese", photo: "https://thumbs.dreamstime.com/b/cottage-cheese-blue-bowl-fresh-white-background-35903390.jpg", price: 3.0, rating: 4.7, uom: "pack", favoriteCount: 14),
        ProductModel(id: 28, name: "Evaporated Milk", photo: "https://i5.walmartimages.com/seo/Great-Value-Evaporated-Milk-12-fl-oz-12-Servings_b9c76e1a-5e3b-4878-aa82-849ea966d203.9467a3a84a290ea658f91eafa723b581.jpeg?odnHeight=768&odnWidth=768&odnBg=FFFFFF", price: 1.8, rating: 4.6, uom: "can", favoriteCount: 10),
      ],
    ),
    CategoryWithProducts(
      categoryName: "Meat",
      products: [
        ProductModel(id: 29, name: "Chicken Breast", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcScgZQ-7bOZjBTEGDzXVlfgob4ykY9oxNb2Rg&s", price: 5.0, rating: 4.7, uom: "kg", favoriteCount: 25),
        ProductModel(id: 30, name: "Beef Steak", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSp2eBcyrI2ki8sdqBt-svPJVfk69FHcCxfWA&s", price: 12.0, rating: 4.8, uom: "kg", favoriteCount: 20),
        ProductModel(id: 31, name: "Pork Chops", photo: "https://foodess.com/wp-content/uploads/2025/03/How-to-Bake-Pork-Chops-in-the-Oven.jpg", price: 7.5, rating: 4.6, uom: "kg", favoriteCount: 18),
        ProductModel(id: 32, name: "Lamb Leg", photo: "https://themeatcornercalifornia.com/cdn/shop/files/FreshLambLegWithBone-3Lbs.jpg?v=1720891099", price: 15.0, rating: 4.9, uom: "kg", favoriteCount: 12),
        ProductModel(id: 33, name: "Bacon", photo: "https://previews.123rf.com/images/pioneer111/pioneer1111605/pioneer111160500022/57040059-fresh-sliced-bacon-on-white-background.jpg", price: 8.0, rating: 4.5, uom: "pack", favoriteCount: 22),
        ProductModel(id: 34, name: "Sausage", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTOwlPKp7TahteROMSShx_652EPdsfcCNpaCA&s", price: 6.5, rating: 4.6, uom: "pack", favoriteCount: 19),
        ProductModel(id: 35, name: "Ground Beef", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRe-ptf8tsROOfoWt7x4X81mwljbGs_VvYjJg&s", price: 9.0, rating: 4.7, uom: "kg", favoriteCount: 17),
      ],
    ),
    CategoryWithProducts(
      categoryName: "Seafood",
      products: [
        ProductModel(id: 36, name: "Salmon Fillet", photo: "https://www.bigsams.in/wp-content/uploads/2022/02/Fresh-Norwegian-Salmon-Fillets-Skinless.jpg", price: 12.0, rating: 4.8, uom: "kg", favoriteCount: 22),
        ProductModel(id: 37, name: "Shrimp", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ4yzZoyoaVTsNeCf85XBlLG2-mOoPAVIU6ng&s", price: 15.0, rating: 4.7, uom: "kg", favoriteCount: 18),
        ProductModel(id: 38, name: "Crab", photo: "https://daganghalal.blob.core.windows.net/43056/Product/fresh-crabs-1710145523785.jpg", price: 20.0, rating: 4.9, uom: "kg", favoriteCount: 16),
        ProductModel(id: 39, name: "Tuna Steak", photo: "https://pacificbay.com.ph/cdn/shop/files/tuna-steak-603928.png?v=1751340870&width=1000", price: 14.0, rating: 4.6, uom: "kg", favoriteCount: 19),
        ProductModel(id: 40, name: "Lobster", photo: "https://marketfresh.com.sg/cdn/shop/products/IMG_9558_copy_b285a5e7-130f-4ea5-a322-eaddc4cc17ba.jpg?v=1513606000", price: 25.0, rating: 4.9, uom: "kg", favoriteCount: 12),
        ProductModel(id: 41, name: "Clams", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQpjiFoTDUurraAG-4N2vWBXoCMTapdUIASsA&s", price: 10.0, rating: 4.5, uom: "kg", favoriteCount: 15),
      ],
    ),
    CategoryWithProducts(
      categoryName: "Snacks",
      products: [
        ProductModel(id: 42, name: "Potato Chips", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ7rqKY1IbKkYfWolpJfFrVViJgRPBGa_KR_w&s", price: 2.5, rating: 4.5, uom: "bag", favoriteCount: 20),
        ProductModel(id: 43, name: "Chocolate Bar", photo: "https://www.snelgroves.net/cdn/shop/products/stefanellis-milk-chocolate-break-up-bar_1800x1800_18b8451c-d73c-4b2a-a274-eeb641c223c2.jpg", price: 1.5, rating: 4.7, uom: "piece", favoriteCount: 25),
        ProductModel(id: 44, name: "Popcorn", photo: "https://citypopdenver.com/cdn/shop/products/2021_Low_Salt_01.png?v=1738028282&width=1946", price: 3.0, rating: 4.6, uom: "bag", favoriteCount: 18),
        ProductModel(id: 45, name: "Cookies", photo: "https://upload.wikimedia.org/wikipedia/commons/f/f1/2ChocolateChipCookies.jpg", price: 2.8, rating: 4.8, uom: "pack", favoriteCount: 22),
        ProductModel(id: 46, name: "Nuts Mix", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ38qA9TkksycnDudqkEWu1Ct0QDnhT0rLGJg&s", price: 4.0, rating: 4.7, uom: "pack", favoriteCount: 15),
        ProductModel(id: 47, name: "Candy", photo: "https://kandju.com/cdn/shop/products/bin_91ec8d4d-5a26-4983-82bd-1e2fc92bcb80.jpg?v=1616525751", price: 1.2, rating: 4.4, uom: "piece", favoriteCount: 17),
      ],
    ),
    CategoryWithProducts(
      categoryName: "Beverages",
      products: [
        ProductModel(id: 48, name: "Orange Juice", photo: "https://www.coca-cola.com/content/dam/onexp/us/en/brands/simply/orange-/packshots/simply-orange-high-pulp.png", price: 3.5, rating: 4.6, uom: "bottle", favoriteCount: 28),
        ProductModel(id: 49, name: "Cola", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQYFwqjs7rZBIsuMTFPArhmPuaHaK5b-bbQEQ&s", price: 2.0, rating: 4.5, uom: "can", favoriteCount: 30),
        ProductModel(id: 50, name: "Green Tea", photo: "https://tastysnack.id/cdn/shop/files/30_1000x1000.png?v=1707724807", price: 2.5, rating: 4.7, uom: "bottle", favoriteCount: 22),
        ProductModel(id: 51, name: "Coffee", photo: "https://tradewindsorientalshop.co.uk/cdn/shop/files/Trung_Nguyen_G7_Gold_Instant_Coffee_Latte_PICASSO__14_pkt__-_252g_1_dfaeaf52-f6c2-43a5-8936-9776043e065e.jpg?v=1738169664", price: 4.0, rating: 4.8, uom: "cup", favoriteCount: 35),
        ProductModel(id: 52, name: "Lemonade", photo: "https://cdn.powered-by-nitrosell.com/product_images/26/6463/minute%20maid%20lemonade.png", price: 2.2, rating: 4.6, uom: "bottle", favoriteCount: 18),
        ProductModel(id: 53, name: "Mineral Water", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSf1QTDTANRUXeZLqX3Iv3Nq83b-D0npHDtNQ&s", price: 1.0, rating: 4.9, uom: "bottle", favoriteCount: 40),
      ],
    ),
    CategoryWithProducts(
      categoryName: "Frozen Foods",
      products: [
        ProductModel(id: 54, name: "Frozen Pizza", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSZvYumX7FgXXal1JdlJBT2BkeqZ5rX1z9ydw&s", price: 5.5, rating: 4.7, uom: "box", favoriteCount: 25),
        ProductModel(id: 55, name: "Frozen Vegetables", photo: "https://www.laurafuentes.com/wp-content/uploads/2022/12/Roasted-frozen-vegetables_RC-SQ.jpg", price: 3.0, rating: 4.6, uom: "bag", favoriteCount: 20),
        ProductModel(id: 56, name: "Ice Cream", photo: "https://upload.wikimedia.org/wikipedia/commons/d/da/Strawberry_ice_cream_cone_%285076899310%29.jpg", price: 4.0, rating: 4.9, uom: "tub", favoriteCount: 40),
        ProductModel(id: 57, name: "Frozen Fish Fillets", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSoKFbOlm8dEkHtoTa5vmtD2s-3VxzjLnJx6p2Ojjif8eQDWfFNaDcs0Q53oSNf6M85mWI&usqp=CAU", price: 6.0, rating: 4.5, uom: "pack", favoriteCount: 18),
        ProductModel(id: 58, name: "Frozen Chicken Nuggets", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcShZr-S2Rl1eNZd3nHJY_xcCQn6bJeUAkIIjQ&s", price: 5.0, rating: 4.4, uom: "box", favoriteCount: 22),
        ProductModel(id: 59, name: "Frozen Dumplings", photo: "https://img.myshopline.com/image/store/1711320271056/94390324954246e9bb8680b0e257735a.jpg?w=750&h=750", price: 4.5, rating: 4.8, uom: "bag", favoriteCount: 27),
      ],
    ),
    CategoryWithProducts(
      categoryName: "Condiments",
      products: [
        ProductModel(id: 60, name: "Ketchup", photo: "https://images-cdn.ubuy.com.sa/640217185620ec28166b68d3-heinz-tomato-ketchup-with-a-blend-of.jpg", price: 2.5, rating: 4.7, uom: "bottle", favoriteCount: 30),
        ProductModel(id: 61, name: "Mayonnaise", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQVTAl-lcSIo6CIbpRRrIWVJvk4qUc0d5BoXA&s", price: 3.0, rating: 4.6, uom: "jar", favoriteCount: 25),
        ProductModel(id: 62, name: "Soy Sauce", photo: "https://kikkomanusa.com/homecooks/wp-content/uploads/2023/05/00041390000027_A1N1.png", price: 2.8, rating: 4.8, uom: "bottle", favoriteCount: 28),
        ProductModel(id: 63, name: "Mustard", photo: "https://m.media-amazon.com/images/I/51arvd3-fuL._UF894,1000_QL80_.jpg", price: 2.2, rating: 4.5, uom: "bottle", favoriteCount: 20),
        ProductModel(id: 64, name: "Barbecue Sauce", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTFxiTZUuPwDM_rGiL8uuWAA-XBPKQ1b7QE8g&s", price: 3.5, rating: 4.7, uom: "bottle", favoriteCount: 22),
        ProductModel(id: 65, name: "Hot Sauce", photo: "https://hellfirehotsauce.com/cdn/shop/files/2024_new_Double_Doomed_Deep_Red_400x400.png?v=1736526957", price: 2.0, rating: 4.9, uom: "bottle", favoriteCount: 35),
      ],
    ),


  ];
}
