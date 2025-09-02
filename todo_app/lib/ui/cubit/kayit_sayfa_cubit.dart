import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/data/repo/yapilacaklardao_repository.dart';

class KayitSayfaCubit extends Cubit<void>{
  KayitSayfaCubit():super(0);

  var yrepo = YapilacaklarDaoRepository();

  Future<void> notEkle(String yapilacak_text) async {
    await yrepo.notEkle(yapilacak_text);
  }
}