import 'package:bitirme_projesi_2/sayfalar/todo/todo_item_storage.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class YapilacakItem extends StatelessWidget {
  final Yapilacak yapilacak;
  final yapilacakDegisti;
  final yapilacakSilindi;

  YapilacakItem(
      {Key? key,
      required this.yapilacak,
      this.yapilacakDegisti,
      this.yapilacakSilindi})
      : super(key: key);

  final yapilacaklarListesi = Yapilacak.varsayilanYapilacaklar();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.grey.shade200,
      ),
      margin: EdgeInsets.only(bottom: 20),
      child: ListTile(
        onTap: () {
          yapilacakDegisti(yapilacak);
          print("Yapılacak Tıklandı.");
        },
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
        tileColor: Colors.white,
        leading: Icon(
          yapilacak.tamamlandi
              ? Icons.check_box
              : Icons.check_box_outline_blank,
          color: Colors.blue.shade400,
        ),
        title: Text(
          yapilacak.yapilacakMetni!,
          style: GoogleFonts.merriweatherSans(
            color: Colors.black,
            fontSize: 16,
            decoration:
                yapilacak.tamamlandi ? TextDecoration.lineThrough : null,
          ),
        ),
        trailing: Container(
            padding: EdgeInsets.all(0),
            margin: EdgeInsets.symmetric(vertical: 12),
            height: 35,
            width: 35,
            decoration: BoxDecoration(
                color: Colors.red, borderRadius: BorderRadius.circular(5)),
            child: IconButton(
              onPressed: () {
                yapilacakSilindi(yapilacak.id);
              },
              icon: Icon(Icons.delete),
              color: Colors.white,
              iconSize: 18,
            )),
      ),
    );
  }
}
