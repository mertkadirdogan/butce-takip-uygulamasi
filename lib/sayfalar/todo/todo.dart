import 'package:flutter/material.dart';
import 'package:bitirme_projesi_2/sayfalar/todo/todo_item.dart';
import 'package:bitirme_projesi_2/sayfalar/todo/todo_item_storage.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class Yapilacaklar extends StatefulWidget {
  const Yapilacaklar({super.key});

  @override
  _YapilacaklarDurumu createState() => _YapilacaklarDurumu();
}

class _YapilacaklarDurumu extends State<Yapilacaklar> {
  List<Yapilacak> yapilacaklarListesi = [];
  final TextEditingController _yapilacakKontrol = TextEditingController();

  @override
  void initState() {
    super.initState();
    yapilacaklariYukle();
  }

  @override
  void dispose() {
    _yapilacakKontrol.dispose();
    super.dispose();
  }

  void yapilacaklariKaydet() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> yapilacaklarStringListesi = yapilacaklarListesi
        .map((yapilacak) => json.encode(yapilacak.toJson()))
        .toList();
    await prefs.setStringList('yapilacaklarListesi', yapilacaklarStringListesi);
  }

  void yapilacaklariYukle() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? yapilacaklarStringListesi =
        prefs.getStringList('yapilacaklarListesi');
    setState(() {
      if (yapilacaklarStringListesi != null) {
        yapilacaklarListesi = yapilacaklarStringListesi
            .map((item) => Yapilacak.fromJson(json.decode(item)))
            .toList();
      } else {
        yapilacaklarListesi = Yapilacak.varsayilanYapilacaklar();
      }
    });
  }

  void yapilacakDegistir(Yapilacak yapilacak) {
    setState(() {
      yapilacak.tamamlandi = !yapilacak.tamamlandi;
    });
    yapilacaklariKaydet();
  }

  void yapilacakSil(String id) {
    setState(() {
      yapilacaklarListesi.removeWhere((item) => item.id == id);
    });
    yapilacaklariKaydet();
  }

  void yapilacakEkle(String yapilacakMetni) {
    setState(() {
      yapilacaklarListesi.add(Yapilacak(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          yapilacakMetni: yapilacakMetni));
    });
    _yapilacakKontrol.clear();
    yapilacaklariKaydet();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding:
                  EdgeInsets.only(top: 30, bottom: 20, left: 10, right: 20),
              children: [
                Container(
                  margin: EdgeInsets.only(top: 20),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Container(
                          margin: EdgeInsets.only(
                              right: 10, left: 5, top: 20, bottom: 20),
                          padding:
                              EdgeInsets.symmetric(horizontal: 25, vertical: 5),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey,
                                spreadRadius: 0.0,
                                blurRadius: 10.0,
                                offset: Offset(0.0, 0.0),
                              ),
                            ],
                            borderRadius: BorderRadius.all(Radius.circular(20)),
                          ),
                          child: TextField(
                            controller: _yapilacakKontrol,
                            decoration: InputDecoration(
                                hintText: "Yeni Görev Ekle",
                                hintStyle: GoogleFonts.merriweatherSans(),
                                border: InputBorder.none),
                          ),
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(right: 20, top: 20, bottom: 20),
                        child: ElevatedButton(
                          onPressed: () {
                            if (_yapilacakKontrol.text.isNotEmpty) {
                              yapilacakEkle(_yapilacakKontrol.text);
                            }
                          },
                          child: Image.asset(
                            'assets/images/add.png',
                            width: 30,
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0XFFBEE9E8),
                            minimumSize: Size(60, 60),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 20, bottom: 40, top: 20),
                  child: Container(
                    child: Row(
                      children: [
                        Text(
                          "Yapılacaklar Listesi",
                          style: GoogleFonts.merriweatherSans(
                            color: Color(0XFF1B4965),
                            fontWeight: FontWeight.bold,
                            fontSize: 30,
                          ),
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        Image.asset(
                          'assets/images/done.png',
                          width: 50,
                        ),
                      ],
                    ),
                  ),
                ),
                for (Yapilacak yapilacak in yapilacaklarListesi)
                  YapilacakItem(
                    yapilacak: yapilacak,
                    yapilacakDegisti: yapilacakDegistir,
                    yapilacakSilindi: yapilacakSil,
                  ),
                SizedBox(
                  height: 30,
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
