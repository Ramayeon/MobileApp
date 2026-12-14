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

        colorScheme: .fromSeed(seedColor: const Color.fromARGB(255, 255, 158, 67)),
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
    Foodmenu("ปานิปูริ", "100"),
    Foodmenu("กุ้งเผา", "120"),
    Foodmenu("ข้าวปัั้น", "35"),
    Foodmenu("ปั้กปั้ก", "10"),
    Foodmenu("Random Street Food India", "99")
    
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
      body: Center(
        child: ListView.builder(
          itemCount: menu.length,
          itemBuilder: (
            BuildContext context,
            int index){
              Foodmenu food = menu[index];
            return ListTile(
              leading: Icon(Icons.add_shopping_cart),
              title: Text(
                "เมนูที่ ${index +1}"
                ),
                subtitle: Text(food.name + " ราคา " + food.price,
                style: TextStyle(fontSize: 20,color : Colors.green),),
                );
          },
           
            
            
          
        ),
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
    data.add(const Text('กดปุ่ม จำนวนกี่ครั้งแล้ว',
            style: TextStyle(
              fontSize: 30,
              color: Color.fromARGB(255, 0, 0, 0)
            
                ),
              ),
              );
    data.add( Text(
              '$number',
              style: TextStyle(
                fontSize: 40,
                color: Colors.redAccent
                
                ),
            ),
            );
    
    for(int i = 1; i <= countList; i++){

      var menu = ListTile(title: Text(
        "เมนูที่ $i ",style: TextStyle(fontSize: 20,color: Colors.amber),
        ),
        subtitle: Text("รายละเอียดของเมนูที่ $i คือ "),
        
      );

      data.add(menu);
    }
    return data;
  }
}
