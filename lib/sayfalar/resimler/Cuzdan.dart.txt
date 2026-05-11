import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'varliklarim.dart';
import 'package:google_fonts/google_fonts.dart';

class Cuzdan extends StatefulWidget {
  const Cuzdan({super.key});

  @override
  _CuzdanDurumu createState() => _CuzdanDurumu();
}

class _CuzdanDurumu extends State<Cuzdan> {
  double mevcutBakiye = 0.0;
  List<String> islemler = [];

  final TextEditingController gelirMiktarKontrol = TextEditingController();
  final TextEditingController gelirAciklamaKontrol = TextEditingController();
  final TextEditingController giderMiktarKontrol = TextEditingController();
  final TextEditingController giderAciklamaKontrol = TextEditingController();

  bool _gelirGorunur = false;
  bool _giderGorunur = false;

  @override
  void initState() {
    super.initState();
    _verileriYukle();
  }

  Future<void> _verileriYukle() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      mevcutBakiye = prefs.getDouble('mevcutBakiye') ?? 0.0;
      islemler = prefs.getStringList('islemler') ?? [];
    });
  }

  Future<void> _verileriKaydet() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('mevcutBakiye', mevcutBakiye);
    await prefs.setStringList('islemler', islemler);
  }

  void _gelirEkle() {
    final double miktar = double.tryParse(gelirMiktarKontrol.text) ?? 0.0;
    final String aciklama = gelirAciklamaKontrol.text;
    setState(() {
      mevcutBakiye += miktar;
      islemler.add("Gelir: $miktar ₺ - $aciklama");
      _gelirGorunur = false;
    });
    gelirMiktarKontrol.clear();
    gelirAciklamaKontrol.clear();
    _verileriKaydet();
  }

  void _giderEkle() {
    final double miktar = double.tryParse(giderMiktarKontrol.text) ?? 0.0;
    final String aciklama = giderAciklamaKontrol.text;
    setState(() {
      mevcutBakiye -= miktar;
      islemler.add("Gider: $miktar ₺ - $aciklama");
      _giderGorunur = false;
    });
    giderMiktarKontrol.clear();
    giderAciklamaKontrol.clear();
    _verileriKaydet();
  }

  void _temizle() {
    setState(() {
      mevcutBakiye = 0.0;
      islemler.clear();
    });
    _verileriKaydet();
  }

  void _varliklarSayfasinaGit() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => VarliklarSayfasi()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  margin: EdgeInsets.only(
                      top: MediaQuery.of(context).size.height / 10, bottom: 10),
                  width: 300,
                  height: 150,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      gradient: LinearGradient(colors: [
                        Color(0xff0077b6),
                        Color(0xff00b4d8),
                        Color(0xff90e0ef),
                      ], begin: Alignment.topLeft, end: Alignment.bottomRight)),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(left: 20, top: 20),
                            child: Text(
                              "Mevcut Bakiye",
                              style: GoogleFonts.merriweatherSans(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 18),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 20,
                        ),
                        child: Text(
                          "${mevcutBakiye.toStringAsFixed(2)} ₺",
                          style: GoogleFonts.merriweatherSans(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _gelirGorunur = !_gelirGorunur;
                    });
                  },
                  child: Container(
                    height: 70,
                    width: 140,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        gradient: LinearGradient(
                            colors: [
                              Color(0xff358f80),
                              Color(0xff469d89),
                              Color(0xff78c6a3),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight)),
                    child: Column(
                      children: [
                        Image.asset(
                          "assets/images/gelir.png",
                          height: 40,
                        ),
                        Text(
                          "Gelir Ekle",
                          style: GoogleFonts.merriweatherSans(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                              fontSize: 15),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 20),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _giderGorunur = !_giderGorunur;
                    });
                  },
                  child: Container(
                    height: 70,
                    width: 140,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        gradient: LinearGradient(
                            colors: [
                              Color(0xffc9184a),
                              Color(0xffc71f37),
                              Color(0xffc9184a),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight)),
                    child: Column(
                      children: [
                        Image.asset(
                          "assets/images/odeme.png",
                          height: 40,
                        ),
                        Text(
                          "Gider Ekle",
                          style: GoogleFonts.merriweatherSans(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                              fontSize: 15),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 10,
            ),
            Visibility(
              visible: _gelirGorunur,
              child: Container(
                margin: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.green.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    TextField(
                      controller: gelirMiktarKontrol,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: "Gelir Miktarı",
                        labelStyle: GoogleFonts.merriweatherSans(
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontSize: 15),
                      ),
                    ),
                    TextField(
                      controller: gelirAciklamaKontrol,
                      decoration: InputDecoration(
                        labelText: "Açıklama",
                        labelStyle: GoogleFonts.merriweatherSans(
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontSize: 15),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: _gelirEkle,
                      child: Text(
                        "Gelir Ekle",
                        style: GoogleFonts.merriweatherSans(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                            fontSize: 15),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Visibility(
              visible: _giderGorunur,
              child: Container(
                margin: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.red.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    TextField(
                      controller: giderMiktarKontrol,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: "Gider Miktarı",
                        labelStyle: GoogleFonts.merriweatherSans(
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontSize: 15),
                      ),
                    ),
                    TextField(
                      controller: giderAciklamaKontrol,
                      decoration: InputDecoration(
                        labelText: "Açıklama",
                        labelStyle: GoogleFonts.merriweatherSans(
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontSize: 15),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: _giderEkle,
                      child: Text(
                        "Gider Ekle",
                        style: GoogleFonts.merriweatherSans(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                            fontSize: 15),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            GestureDetector(
              onTap: _temizle,
              child: Container(
                height: 70,
                width: 300,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    gradient: LinearGradient(colors: [
                      Color(0xff0077b6),
                      Color(0xff00b4d8),
                      Color(0xff90e0ef),
                    ], begin: Alignment.topLeft, end: Alignment.bottomRight)),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      "assets/images/delete.png",
                      width: 30,
                    ),
                    Text(
                      "Geçmişi Temizle",
                      style: GoogleFonts.merriweatherSans(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                          fontSize: 15),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: _varliklarSayfasinaGit,
                  child: Container(
                    height: 80,
                    width: 300,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        gradient: LinearGradient(
                            colors: [
                              Color(0xff358f80),
                              Color(0xff469d89),
                              Color(0xff78c6a3),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assets/images/varlik.png",
                          width: 50,
                        ),
                        Text(
                          "Mevcut Varlıklarım",
                          style: GoogleFonts.merriweatherSans(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 16),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Text(
              "İşlem Geçmişi",
              style: GoogleFonts.merriweatherSans(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                  fontSize: 20),
            ),
            Container(
              height: 200,
              child: ListView.builder(
                itemCount: islemler.length,
                itemBuilder: (context, index) {
                  String islem = islemler[index];
                  String iconPath = islem.startsWith("Gelir")
                      ? "assets/images/up_money.png"
                      : "assets/images/down_money.png";

                  return Card(
                    margin: EdgeInsets.symmetric(vertical: 5, horizontal: 20),
                    elevation: 3,
                    color: Colors.grey.shade100,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: ListTile(
                      leading: Image.asset(
                        iconPath,
                        width: 40,
                      ),
                      title: Text(
                        islemler[index],
                        style: GoogleFonts.roboto(
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontSize: 17),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
