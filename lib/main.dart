import 'package:material_ui/material_ui.dart';

void main() {

  runApp(MyApp());
  // print("Hello world");
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "My app", 
      home: MyHomePage(),
    );
  }
}





class MyHomePage extends StatefulWidget {
  const new({super.key});
  
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int count = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(
            "Hello world"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "How manny Puffer ??",
            style: TextStyle(
              fontSize: 25, 
              color: Colors.red
              ),
            ),
            Image(
              image: NetworkImage(
                "https://cdn.britannica.com/34/240534-050-B8C4B11E/Porcupine-fish-Diodon-hystox.jpg"
            )
          ),
            Text(
              count.toString(),
            style: TextStyle(
              fontSize: 20, 
              color: Colors.red
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: 
      FloatingActionButton(
        onPressed: (){
          setState(() {
            count++;
        });
      },
      child: Icon(Icons.add_rounded),
      ),
    );
  }
}