import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/data/entitiy/yapilacaklar.dart';
import 'package:todo_app/ui/cubit/detay_sayfa_cubit.dart';

class DetaySayfa extends StatefulWidget {
  Yapilacaklar yapilacak;
  final Color kartRengi;

  DetaySayfa({required this.yapilacak, required this.kartRengi});

  @override
  State<DetaySayfa> createState() => _DetaySayfaState();
}

class _DetaySayfaState extends State<DetaySayfa> {
  var tfyapilacakText = TextEditingController();

  @override
  void initState() {
    super.initState();
    tfyapilacakText.text = widget.yapilacak.yapilacaklar_text;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Color(0xFF748FB3),
        centerTitle: false,
        leadingWidth: 25,
        title: const Text(
          "Note Detail",
          style: TextStyle(
            fontFamily: "Josefin",
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Card(
                color: widget.kartRengi,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 4,
                child: Padding(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: TextField(
                    controller: tfyapilacakText,
                    maxLines: 6,
                    decoration: const InputDecoration(
                      hintText: "Update your note",
                      border: InputBorder.none,
                    ),
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),

              ElevatedButton.icon(
                onPressed: () async {
                  String yeniText = tfyapilacakText.text;
                  if (yeniText.isNotEmpty) {
                    await context.read<DetaySayfaCubit>().guncelle(widget.yapilacak.yapilacaklar_id, yeniText);
                    Navigator.pop(context, true);
                  }
                },
                label: const Text(
                  "Update",
                  style: TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF748FB3),
                  padding:
                  const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
