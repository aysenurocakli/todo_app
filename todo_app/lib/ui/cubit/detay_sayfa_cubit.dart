import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/data/repo/yapilacaklardao_repository.dart';

class DetaySayfaCubit extends Cubit<void>{
  DetaySayfaCubit():super(0);

  var yrepo = YapilacaklarDaoRepository();

  Future<void>guncelle(int yapilacaklar_id,String yapilacaklar_text) async{
    await yrepo.guncelle(yapilacaklar_id,yapilacaklar_text);
  }
}