class Yapilacak {
  String? id;
  String? yapilacakMetni;
  late bool tamamlandi;

  Yapilacak({
    required this.id,
    required this.yapilacakMetni,
    this.tamamlandi = false,
  });

  factory Yapilacak.fromJson(Map<String, dynamic> json) {
    return Yapilacak(
      id: json['id'],
      yapilacakMetni: json['yapilacakMetni'],
      tamamlandi: json['tamamlandi'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'yapilacakMetni': yapilacakMetni,
      'tamamlandi': tamamlandi,
    };
  }

  static List<Yapilacak> varsayilanYapilacaklar() {
    return [
      Yapilacak(
          id: "01", yapilacakMetni: "Ödevler Yapılacak", tamamlandi: true),
      Yapilacak(
          id: "02", yapilacakMetni: "Markete Gidilecek", tamamlandi: true),
      Yapilacak(id: "03", yapilacakMetni: "Okula Gidilecek", tamamlandi: true),
      Yapilacak(id: "05", yapilacakMetni: "Deneme Çözülecek", tamamlandi: true),
      Yapilacak(id: "06", yapilacakMetni: "Kursa Gidilecek", tamamlandi: true)
    ];
  }
}
