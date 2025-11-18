import 'package:flutter/material.dart';

class Hewan {
  String nama;
  double berat;

  Hewan(this.nama, this.berat);

  String makan(Hewan hewan, double porsi) {
    berat += porsi / 1000;
    return 'Hewan $nama berat $berat kg.';
  }

  // ➕ tambah fungsi lari
  String lari() {
    berat -= 0.5;
    return 'Hewan $nama berat $berat kg.';
  }
}

class Kucing extends Hewan {
  String warnaBulu;

  Kucing(String nama, double berat, this.warnaBulu) : super(nama, berat);

  @override
  String makan(Hewan hewan, double porsi) {
    super.makan(hewan, porsi);
    return ('$nama makan $porsi kg makanan.');
  }
}

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Hewan hewan1 = Hewan('Gajah', 5);
  String info = '';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text('Demo Kelas Hewan'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '${hewan1.nama} dengan berat ${hewan1.berat} kg',
              style: TextStyle(fontSize: 15),
            ),
            SizedBox(height: 20),

            // ➕ Tombol Makan
            ElevatedButton(
              onPressed: () {
                setState(() {
                  info = hewan1.makan(hewan1, 1000); // 1000g = +1 kg
                });
              },
              child: Text("Makan (+1 kg)"),
            ),

            // ➕ Tombol Lari
            ElevatedButton(
              onPressed: () {
                setState(() {
                  info = hewan1.lari(); // -0.5 kg
                });
              },
              child: Text("Lari (-0.5 kg)"),
            ),

            SizedBox(height: 20),
            Text(
              info,
              style: TextStyle(fontSize: 15),
            ),
          ],
        ),
      ),
      )
    );
  }
}
