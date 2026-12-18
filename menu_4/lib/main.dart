import 'package:material_ui/material_ui.dart';

import 'foodmenu.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: .fromSeed(
          seedColor: const Color.fromARGB(255, 255, 158, 67),
        ),
      ),
      home: const MyHomePage(title: 'MENU-6806022511111'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Foodmenu> menu = [
    Foodmenu("ปานิปูริ (Pani Puri)", "50"),
    Foodmenu("ไก่ทิกก้ามาซาล่า (Chicken Tikka Masala)", "150"),
    Foodmenu("ข้าวหมกไก่ (Chicken Biryani)", "120"),
    Foodmenu("ซาโมซ่า (Samosa)", "40"),
    Foodmenu("นาน (Naan)", "35"),
    Foodmenu("กระเทียมนาน (Garlic Naan)", "45"),
    Foodmenu("ไก่ทันดูรี (Tandoori Chicken)", "160"),
    Foodmenu("ปาลักปานีร์ (Palak Paneer)", "130"),
    Foodmenu("บัตเตอร์ชิกเกน (Butter Chicken)", "150"),
    Foodmenu("ดาลมาคานี (Dal Makhani)", "110"),
    Foodmenu("โรตี (Roti)", "25"),
    Foodmenu("มัสซาลาโดซา (Masala Dosa)", "90"),
    Foodmenu("อิดลี (Idli)", "50"),
    Foodmenu("อาลูโกบี (Aloo Gobi)", "100"),
    Foodmenu("ชิกเกนโคร์มา (Chicken Korma)", "150"),
    Foodmenu("ปาโกรา (Pakora)", "60"),
    Foodmenu("ชิกเกนวินดาลู (Chicken Vindaloo)", "160"),
    Foodmenu("ชานามาซาล่า (Chana Masala)", "100"),
    Foodmenu("กุหลาบจามุน (Gulab Jamun)", "50"),
    Foodmenu("ลาสซี (Lassi)", "45"),
    Foodmenu("จาเลบี (Jalebi)", "60"),
  ];

  int number = 0;

  void _incrementCounter() {
    setState(() {
      number++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),
      ),
      body: Column(
        children: [
          SizedBox(height: 30),
          Center(
            child: Text(
              "เมนูรวมทั้งหมดราคาเท่ากับ 1,981 บาท",
              style: TextStyle(fontSize: 25, color: Colors.black),
            ),
          ),
          SizedBox(height: 30),
          Expanded(
            child: ListView.builder(
              itemCount: menu.length,
              itemBuilder: (context, index) {
                Foodmenu food = menu[index];
                return Card(
                  child: ListTile(
                    leading: Icon(Icons.restaurant_menu),
                    title: Text(
                      "เมนุที่ ${index + 1} ${food.name}",
                      style: TextStyle(fontSize: 15),
                    ),
                    subtitle: Text(
                      "ราคา ${food.price} บาท",
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }

  List<Widget> getData(int countList) {
    List<Widget> data = [];
    data.add(
      const Text(
        'กดปุ่ม จำนวนกี่ครั้งแล้ว',
        style: TextStyle(fontSize: 30, color: Color.fromARGB(255, 0, 0, 0)),
      ),
    );
    data.add(
      Text('$number', style: TextStyle(fontSize: 40, color: Colors.redAccent)),
    );

    for (int i = 1; i <= countList; i++) {
      var menu = ListTile(
        title: Text(
          "เมนูที่ $i ",
          style: TextStyle(fontSize: 20, color: Colors.amber),
        ),
        subtitle: Text("รายละเอียดของเมนูที่ $i คือ "),
      );

      data.add(menu);
    }
    return data;
  }
}
