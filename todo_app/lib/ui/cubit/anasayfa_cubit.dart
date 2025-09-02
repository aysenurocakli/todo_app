import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/data/entitiy/yapilacaklar.dart';
import 'package:todo_app/data/repo/yapilacaklardao_repository.dart';


class AnasayfaCubit extends Cubit<List<Yapilacaklar>>{
  AnasayfaCubit():super(<Yapilacaklar>[]);

  var yrepo = YapilacaklarDaoRepository();

  Future<void> yapilacaklariYukle() async{
    var liste = await yrepo.yapilacaklariYukle();
    emit(liste);
  }

  Future<void>ara(String aramaKelimesi) async{
    var liste = await yrepo.ara(aramaKelimesi);
    emit(liste);
  }

  Future<void>sil(int yapilacaklar_id) async{
    await yrepo.sil(yapilacaklar_id);
    await yapilacaklariYukle();
  }

}