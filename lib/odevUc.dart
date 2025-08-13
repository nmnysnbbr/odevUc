import 'package:flutter/material.dart';

class odevUc extends StatefulWidget {
  const odevUc({super.key});

  @override
  State<odevUc> createState() => _odevUcState();
}

class _odevUcState extends State<odevUc> {
  @override
  Widget build(BuildContext context) {
    var ekran = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Kitap Tanıtımı", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.brown,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: SizedBox(
              width: ekran.width / 2,
              height: 200,
              child: Image.asset("assets/images/book.jpg", fit: BoxFit.cover),
            ),
          ),
          const Text(
            "Beyaz Diş",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text("Jack London", style: TextStyle(fontSize: 16, color: Colors.grey)),
          const SizedBox(height: 24),
          _detaySatiri("Tür", "Macera"),
          _detaySatiri("Yayınevi", "İş Bankası Kültür Yayınları"),
          _detaySatiri("Basım Yılı", "2021"),
          _detaySatiri("Sayfa Sayısı", "280"),
          _detaySatiri("Dil", "Türkçe"),
          const SizedBox(height: 24),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              "Beyaz Diş, vahşi doğada geçen etkileyici bir dostluk ve hayatta kalma "
                  "hikayesini anlatır. İnsan ve hayvan arasındaki bağın güçlü bir tasviridir.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  Widget _detaySatiri(String baslik, String deger) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(baslik, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(deger, style: const TextStyle(color: Colors.black87)),
        ],
      ),
    );
  }
}
