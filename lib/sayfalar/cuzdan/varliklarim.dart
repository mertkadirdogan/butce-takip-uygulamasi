import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:google_fonts/google_fonts.dart';

class VarliklarSayfasi extends StatefulWidget {
  @override
  _VarliklarSayfasiDurumu createState() => _VarliklarSayfasiDurumu();
}

class _VarliklarSayfasiDurumu extends State<VarliklarSayfasi> {
  final TextEditingController degerKontrol = TextEditingController();
  String secilenVarlik = 'Gram Altın';
  Map<String, double> varliklar = {
    'Gram Altın': 0.0,
    'Dolar': 0.0,
    'Euro': 0.0,
    'Gümüş (Gr)': 0.0,
  };

  @override
  void initState() {
    super.initState();
    _varliklariYukle();
  }

  Future<void> _varliklariYukle() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      varliklar.forEach((anahtar, deger) {
        varliklar[anahtar] = prefs.getDouble(anahtar) ?? 0.0;
      });
    });
  }

  Future<void> _varliklariKaydet() async {
    final prefs = await SharedPreferences.getInstance();
    varliklar.forEach((anahtar, deger) async {
      await prefs.setDouble(anahtar, deger);
    });
  }

  void _varlikEkle() {
    final double miktar = double.tryParse(degerKontrol.text) ?? 0.0;
    setState(() {
      varliklar[secilenVarlik] = (varliklar[secilenVarlik] ?? 0.0) + miktar;
    });
    degerKontrol.clear();
    _varliklariKaydet();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          'Mevcut Varlıklarım',
          style: GoogleFonts.merriweatherSans(
              fontSize: 20, color: Colors.black, fontWeight: FontWeight.w700),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: DropdownButton<String>(
                    value: secilenVarlik,
                    onChanged: (String? yeniDeger) {
                      setState(() {
                        secilenVarlik = yeniDeger!;
                      });
                    },
                    items: <String>['Gram Altın', 'Dolar', 'Euro', 'Gram Gümüş']
                        .map<DropdownMenuItem<String>>((String deger) {
                      return DropdownMenuItem<String>(
                        value: deger,
                        child: Text(deger),
                      );
                    }).toList(),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: degerKontrol,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'Değer Girin',
                      labelStyle: GoogleFonts.merriweatherSans(
                          fontSize: 16,
                          color: Colors.black,
                          fontWeight: FontWeight.w700),
                      hintText: 'Örn: 100',
                      hintStyle: GoogleFonts.merriweatherSans(
                          fontSize: 14,
                          color: Colors.black,
                          fontWeight: FontWeight.w700),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                        borderSide: BorderSide(color: Colors.blue, width: 2.0),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                        borderSide: BorderSide(color: Colors.green, width: 2.0),
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(Icons.clear),
                        onPressed: () {
                          degerKontrol.clear();
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 30),
            Row(
              children: [
                Expanded(
                  child: Container(
                    width: 100,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: TextButton(
                      onPressed: () {
                        final double miktar =
                            double.tryParse(degerKontrol.text) ?? 0.0;
                        setState(() {
                          varliklar[secilenVarlik] =
                              (varliklar[secilenVarlik] ?? 0.0) - miktar;
                        });
                        degerKontrol.clear();
                        _varliklariKaydet();
                      },
                      child: Text(
                        'Sil',
                        style: GoogleFonts.merriweatherSans(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Container(
                    width: 100,
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: TextButton(
                      onPressed: _varlikEkle,
                      child: Text(
                        'Ekle',
                        style: GoogleFonts.merriweatherSans(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Text(
              'Varlıklarım',
              style: GoogleFonts.merriweatherSans(
                  fontSize: 20,
                  color: Colors.black,
                  fontWeight: FontWeight.w700),
            ),
            SizedBox(
              height: 20,
            ),
            Expanded(
              child: ListView.builder(
                itemCount: varliklar.keys.length,
                itemBuilder: (context, index) {
                  String anahtar = varliklar.keys.elementAt(index);
                  return Container(
                    height: 50,
                    margin: EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                        color: Color.fromARGB(255, 110, 207, 206),
                        borderRadius: BorderRadius.circular(10)),
                    child: ListTile(
                      title: Text(
                        anahtar,
                        style: GoogleFonts.notoSans(
                          fontSize: 18,
                          color: Colors.white,
                        ),
                      ),
                      trailing: Text(
                        '${varliklar[anahtar]?.toStringAsFixed(2)}',
                        style: GoogleFonts.notoSans(
                            fontSize: 20, color: Colors.white),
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
