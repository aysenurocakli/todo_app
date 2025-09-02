import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/data/entitiy/yapilacaklar.dart';
import 'package:todo_app/ui/cubit/anasayfa_cubit.dart';
import 'package:todo_app/ui/views/detay_sayfa.dart';
import 'package:todo_app/ui/views/kayit_sayfa.dart';

class Anasayfa extends StatefulWidget {
  const Anasayfa({super.key});
  @override
  State<Anasayfa> createState() => _AnasayfaState();
}

class _AnasayfaState extends State<Anasayfa> {
  bool aramaYapiliyorMu = false;

  final List<Color> renkler = <Color>[
    Color(0xFFFAD6EC),
    Color(0xFFFFF3B0),
    Color(0xFFFFD9A0),
    Color(0xFFFFC1B6)
  ];

  @override
  void initState() {
    super.initState();
    context.read<AnasayfaCubit>().yapilacaklariYukle();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Color(0xFF748FB3),
        elevation: 2,
        shadowColor: Colors.black.withValues(alpha: 0.2),
        title: aramaYapiliyorMu ?
        TextField(
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontFamily: "Josefin",
            fontWeight: FontWeight.bold,
          ),
          decoration: const InputDecoration(
            hintText: "Look for Notes",
            hintStyle: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontFamily: "Josefin",
                fontWeight: FontWeight.bold),
            filled: false,
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.white),
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.white, width: 1),
            ),
          ),
          onChanged: (aramaSonucu) {
            context.read<AnasayfaCubit>().ara(aramaSonucu);
          },
        )
            : const Text(
          "My Notes",
          style: TextStyle(
              color: Colors.white,
              fontFamily: "Josefin",
              fontWeight: FontWeight.bold,
              fontSize: 30),
        ),
        actions: [
          aramaYapiliyorMu
              ? IconButton(
            onPressed: () {
              setState(() {
                aramaYapiliyorMu = false;
              });
              context.read<AnasayfaCubit>().yapilacaklariYukle();
            },
            icon: const Icon(
              Icons.close,
              color: Colors.white,
              size: 26,
            ),
          )
              : IconButton(
            onPressed: () {
              setState(() {
                aramaYapiliyorMu = true;
              });
            },
            icon: const Icon(
              Icons.search,
              color: Colors.white,
              size: 26,
            ),
          )
        ],
      ),
      body: BlocBuilder<AnasayfaCubit, List<Yapilacaklar>>(
        builder: (context, yapilacaklarListesi) {
          if (yapilacaklarListesi.isNotEmpty) {
            return ListView.builder(
              itemCount: yapilacaklarListesi.length,
              itemBuilder: (context, indeks) {
                var yapilacak = yapilacaklarListesi[indeks];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>
                                DetaySayfa(yapilacak: yapilacak,kartRengi: renkler[indeks % renkler.length],)))
                        .then((value) {
                        if (value == true) {
                          context.read<AnasayfaCubit>().yapilacaklariYukle();
                        }
                      },
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Card(
                      color: renkler[indeks % renkler.length], // renk atandı
                      child: SizedBox(
                        height: 100,
                        child: Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    yapilacak.yapilacaklar_text,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,//taşarsa diye
                                    style: TextStyle(
                                        fontSize: 25,
                                        fontFamily: "Josefin",
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black),
                                  ),
                                ],
                              ),
                            ),
                            const Spacer(),
                            IconButton(
                                onPressed: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      backgroundColor: Colors.red[300],
                                      content: Text(
                                        "Delete this note?",
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      action: SnackBarAction(
                                        label: "Yes",
                                        textColor: Colors.black,
                                        onPressed: () {
                                          context.read<AnasayfaCubit>().sil(yapilacak.yapilacaklar_id);
                                        },
                                      ),
                                      behavior: SnackBarBehavior.floating,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      margin: EdgeInsets.all(12),
                                      duration: Duration(seconds: 4),
                                    ),
                                  );
                                },
                                icon: Icon(Icons.delete, color: Color(0xFF8C2B2B), size: 25)),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            );
          } else {
            return const Center();
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => const KayitSayfa()))
              .then((value) {
            if (value == true) {
              context.read<AnasayfaCubit>().yapilacaklariYukle();
            }
          });
        },
        backgroundColor: Color(0xFF748FB3),
        child: const Icon(
          Icons.edit,
          size: 25,
          color: Colors.white,
        ),
      ),
    );
  }
}

