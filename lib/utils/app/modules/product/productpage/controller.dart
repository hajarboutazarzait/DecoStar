import 'package:decostar/utils/Colors.dart';
import 'package:decostar/utils/app/components/button_components.dart';
import 'package:decostar/utils/app/components/space.dart';
import 'package:decostar/utils/app/components/text_components.dart';
import 'package:decostar/utils/app/modules/Category/category.dart';
import 'package:flutter/material.dart';

bool isDecoration = false;
bool isArticleCuisine = false;


CategoryBox(ProductName ,BuildContext context ,String path){
  return InkWell(
    onTap: () {
      Navigator.push(context,MaterialPageRoute(builder: (context) => Category(ProdcutName: ProductName ,),));
    },
    child: Container(
      margin: EdgeInsets.only(right: 20),
      child: Column(
        children: [
        Container(
          height: 80,
          width: 80,
          decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage(path))
          ),
        ),
          h(20),
          TextComponent(text: ProductName)
        ],
      ),
    ),
  );
}
ProductBox(String ProductName , ProductRef, ProductPrice ,BuildContext context, String path ){
  return Card(
    child: Container(
      height: 350,
      color: Colors.white,
      child: Column(
        children: <Widget>[
          Container(
          height: 190,
            decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage(path), fit: BoxFit.cover),
              color: grey,
              borderRadius: BorderRadius.only(topLeft:  Radius.circular(20),topRight:  Radius.circular(20),
              ),
            ),
           
        ),
          h(20),
          TextComponent(text:ProductPrice,fontSize: 20,),
          h(15),
          TextComponent(text: ProductName,fontSize: 18,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextComponent(text: ProductRef,color: grey1,)
            ],
          ),

          h(10),
          Container(
            height: 30,
            margin: EdgeInsets.only(left: 15, right: 15),
           child:  ButtonComponent(txtButton: "Ajouter au panier"),
          ),
        ],

      ),
    ),
  );
}