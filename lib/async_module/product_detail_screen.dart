import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'product_model.dart';
import 'product_service.dart';
import 'url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';



class ProductDetailScreen extends StatefulWidget {
  // const ProductDetailScreen(ProductModel item, {super.key});
  ProductModel item;
  ProductDetailScreen(this.item);

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {

  final _urlUtil = UrlUtil();

  @override
  Widget build(BuildContext context) {
    final item =this.widget.item;

    return Scaffold(
      appBar: AppBar(
        title: Text('Product Detail')),
        body: ListView(
          padding: EdgeInsets.all(8),
          children: [
            _buildSliderShow(),
            Row(
              children: [
                Expanded(
              child: Card(
                color: Theme.of(context).colorScheme.inversePrimary,
              child: ListTile(
               leading: Icon(Icons.shopping_cart),
                title: Text(item.title),
              ),
              ),
            ),
            
            Card(
              color: Theme.of(context).colorScheme.inversePrimary,
              child: IconButton(
                icon: Icon(Icons.phone),
                onPressed: () {
                  String number = "+85520333444";
                  _urlUtil.open("tel:$number");
                },
              ),),
          ],),
          
            Card(child: ListTile(title: Text(item.description),),),
            Card(
              child: ListTile(
                leading: Icon(Icons.category),
                title: Text(item.category.name),
              ),),
              Row(children: [
                Expanded(
                  child:
              Card(
                child: ListTile(leading: FaIcon(FontAwesomeIcons.dollarSign),
                title: Text(item.price.toStringAsFixed(2)),
              ),),),
              Card(
                color: Theme.of(context).colorScheme.inversePrimary,
                child: TextButton.icon(onPressed: () {
                  final String map = "https://www.google.com/maps/place/Phnom+Penh+Night+Market/@11.5742231,104.9264128,15z/data=!4m6!3m5!1s0x3109514f87f40af5:0x3bb83921dbed49e4!8m2!3d11.5740451!4d104.9271937!16s%2Fg%2F1tj9qt58?entry=ttu&g_ep=EgoyMDI2MDUzMS4wIKXMDSoASAFQAw%3D%3D";
                  _urlUtil.open(map);
                },
                label:Text("Location"),

                icon: FaIcon(FontAwesomeIcons.map),
              ),
              ),
              ],
              
              ),
              FilledButton.icon(onPressed:() {},
              label: Text("Add to Cart"),
              icon: FaIcon(FontAwesomeIcons.cartPlus))
          
        
      

          ],
          ),
    );
  }
  Widget _buildSliderShow(){
    final images = this.widget.item.images;
    return CarouselSlider.builder(
      options: CarouselOptions(enlargeCenterPage: true, aspectRatio: 1/1),
      itemCount: images.length,
      itemBuilder: (context, index, viewIndex) {
        final pic = images[index];
        return ClipRRect(
          borderRadius: BorderRadiusGeometry.circular(8),
          child: CachedNetworkImage(imageUrl: pic,
          placeholder: (_, _) => Container(color: Colors.grey,),
          errorWidget: (_, _, _) => Container(color: Colors.grey.shade800,),
          fit: BoxFit.cover,
          width: double.maxFinite,
          ),
        );
      },
     );
   }
  }
