import 'package:decostar/utils/Colors.dart';
import 'package:decostar/utils/app/components/button_components.dart';
import 'package:decostar/utils/app/components/space.dart';
import 'package:decostar/utils/app/components/text_components.dart';
import 'package:flutter/material.dart';
class Filtre extends StatefulWidget {
  const Filtre({super.key});

  @override
  State<Filtre> createState() => _FiltreState();
}

class _FiltreState extends State<Filtre> {
  bool all = true;
  bool sonifer = false;
  bool Robot_Star = false;
  bool Nenja = false;




  final List<String> categories= [
    "Cliquez ici pour choisir",
    "Verrerie",
    "Rechaudes&Plaques",
    "Égouttoir",
    "Horloge",
    "Plateau",
  ];

  String selectedValue = "Cliquez ici pour choisir";

  double valeurActuelle =0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: TextComponent(text: "Filter", fontWeight: FontWeight.bold,family: "Bold",fontSize: 20,),
        actions: [
          Icon(Icons.delete),
          w(15),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextComponent(text: "Brands"),
            h(20),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      setState(() {
                        all=true;
                        sonifer=Robot_Star=Nenja=false;
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.only(left: 20,right: 20),
                      height: 40,
                      decoration: BoxDecoration(
                          color: all? mainColor: Colors.white,
                          border: Border.all( color: Colors.black12),
                          borderRadius: BorderRadius.circular(100)
                      ),
                      child: Center(
                        child: TextComponent(text: "All",color: all? Colors.white : Colors.black87 ,family: "Bold",),
                      ),
                    ),
                  ),
                  w(10),
                  InkWell(
                    onTap: () {
                      setState(() {
                        sonifer=true;
                        all=Robot_Star=Nenja=false;
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.only(left: 20,right: 20),
                      height: 40,
                      decoration: BoxDecoration(
                          color: sonifer? mainColor : Colors.white,
                          border: Border.all(color: Colors.black12),

                          borderRadius: BorderRadius.circular(100)
                      ),
                      child: Center(
                        child: TextComponent(text: "Sonifer",color: sonifer? Colors.white : Colors.black87 ,family: "Bold",),
                      ),
                    ),
                  ),
                  w(10),
                  InkWell(
                    onTap: () {
                      setState(() {
                        Robot_Star=true;
                        all=sonifer=Nenja=false;
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.only(left: 20,right: 20),
                      height: 40,
                      decoration: BoxDecoration(
                          color: Robot_Star? mainColor : Colors.white,
                          border: Border.all(color: Colors.black12),

                          borderRadius: BorderRadius.circular(100)
                      ),
                      child: Center(
                        child: TextComponent(text: "Robot_Star",color: Robot_Star? Colors.white : Colors.black87 ,family: "Bold",),
                      ),
                    ),
                  ),
                  w(10),
                  InkWell(
                    onTap: () {
                      setState(() {
                        Nenja=true;
                        all=Robot_Star=sonifer=false;
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.only(left: 20,right: 20),
                      height: 40,
                      decoration: BoxDecoration(
                          color: Nenja? mainColor : Colors.white,
                          border: Border.all(color: Colors.black12),

                          borderRadius: BorderRadius.circular(100)
                      ),
                      child: Center(
                        child: TextComponent(text: "Nenja",color: Nenja? Colors.white : Colors.black87 ,family: "Bold",),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            h(40),

            TextComponent(text: "Selectionner Produit",family: "Bold",fontSize: 18,),
            h(20),
            Container(
              padding: EdgeInsets.only(left: 15,right: 15),
              decoration: BoxDecoration(
                  border: Border.all(color: Colors.black38),
                  borderRadius: BorderRadius.circular(20)
              ),
              child: DropdownButton(
                value: selectedValue,
                borderRadius: BorderRadius.circular(20),
                isExpanded: true,
                items: categories.map((String item){
                  return DropdownMenuItem<String>(
                      value: item,
                      child: Text(item));
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedValue = value!;
                  });
                },),
            ),
            h(40),

            TextComponent(text: "Filtrer Par Prix",family: "Bold",fontSize: 18,),

            Slider(
              min: 0,
              max: 1000,
              divisions: 2,
              label: valeurActuelle.round().toString(),

              value: valeurActuelle,
              onChanged: (value) {
                setState(() {
                  valeurActuelle=value;
                });
              },
            ),
            h(40),
            ButtonComponent(txtButton: "Filter Now")


          ],
        ),
      ),
    );
  }
}