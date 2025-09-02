import 'package:todo_app/data/entitiy/yapilacaklar.dart';
import 'package:todo_app/sqlite/veritabani_yardimcisi.dart';

class YapilacaklarDaoRepository{
  Future<List<Yapilacaklar>> yapilacaklariYukle() async{
    var db = await VeritabaniYardimcisi.veritabaniErisim();
    List<Map<String,dynamic>> maps = await db.rawQuery("SELECT * FROM yapilacaklar");

    return List.generate(maps.length, (i){
      var satir = maps[i];
      return Yapilacaklar(yapilacaklar_id: satir["yapilacaklar_id"], yapilacaklar_text: satir["yapilacaklar_text"]);
    });
  }
  Future<List<Yapilacaklar>>ara(String aramaKelimesi) async{
    var db = await VeritabaniYardimcisi.veritabaniErisim();
    List<Map<String,dynamic>> maps = await db.rawQuery("SELECT * FROM yapilacaklar WHERE yapilacaklar_text like '%$aramaKelimesi%'");

    return List.generate(maps.length, (i){
      var satir = maps[i];
      return Yapilacaklar(yapilacaklar_id: satir["yapilacaklar_id"], yapilacaklar_text: satir["yapilacaklar_text"]);
    });
  }
  Future<void> notEkle(String yapilacak_text) async {
    var db = await VeritabaniYardimcisi.veritabaniErisim();
    var yeniNot = Map<String,dynamic>();
    yeniNot["yapilacaklar_text"] = yapilacak_text;
    await db.insert("yapilacaklar", yeniNot);
  }
  Future<void>sil(int yapilacaklar_id)async{
    var db = await VeritabaniYardimcisi.veritabaniErisim();
    await db.delete("yapilacaklar",where: "yapilacaklar_id = ?",whereArgs: [yapilacaklar_id]);
  }
  Future<void>guncelle(int yapilacaklar_id,String yapilacaklar_text)async{
    var db = await VeritabaniYardimcisi.veritabaniErisim();
    var guncellenenNot = Map<String,dynamic>();
    guncellenenNot["yapilacaklar_text"] = yapilacaklar_text;
    await db.update("yapilacaklar", guncellenenNot,where: "yapilacaklar_id=?",whereArgs: [yapilacaklar_id]);
  }

}