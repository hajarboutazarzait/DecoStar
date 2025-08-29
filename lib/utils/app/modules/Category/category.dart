import 'package:decostar/utils/app/components/text_components.dart';
import 'package:decostar/utils/app/modules/product/productpage/controller.dart';
import 'package:flutter/material.dart';

class Category extends StatefulWidget {
  String ProdcutName;
  Category({
    required this.ProdcutName
});


  @override
  State<Category> createState() => _CategoryState();
}

class _CategoryState extends State<Category> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar:AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: TextComponent(text: widget.ProdcutName,fontSize: 20,),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: List.generate(6,(index){
                return Container(
                    width: (MediaQuery.of(context).size.width/2)-20,
                    child: ProductBox("Égouttoir","REF01 D40","330.00 MAD",context, "assets/images/Petit Verre À Facettes 0,18l.jpeg"),
                    color: Colors.white
                );
              },),
            )
          ],
        ),
      ),
    );
  }
}
