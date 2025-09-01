import 'package:flutter/material.dart';
import 'page2.dart'; // import file page2.dart

void main() => runApp(MaterialApp(
  debugShowCheckedModeBanner: false,
  home: Home(), // halaman awal ketika program pertama dijalankan
)); // MaterialApp

class Home extends StatelessWidget {
  const Home({ Key? key }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: MediaQuery.of(context).size.width, // lebar sesuai layar
        height: MediaQuery.of(context).size.height, // tinggi sesuai layar
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("images/background.jpg"),
            fit: BoxFit.cover,
          ), // DecorationImage
        ),
        
        child: Stack(
          alignment: Alignment.center,
          children: <Widget>[
            Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.shortestSide, 
              padding: EdgeInsets.all(20.0),
              alignment: Alignment.center,
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15.0),
                ),
                color: Color.fromRGBO(252, 219, 138, 1),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: <Widget>[
                      CircleAvatar(
                        radius: 100.0,
                        backgroundImage: AssetImage("images/fotoprofil.jpg"),
                      ),
                      Text(
                        "M Arizqy Khylmi",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18, 
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      Text(
                        "Vocational HighSchool Student at SMK Wikrama Bogor",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16, 
                          color: Color(0xF9916B0D),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => Page2()),
                          );
                        },
                        child: Text("See More"),
                      ),
                    ], // <Widget>[]
                  ),
                ),
              ),
            ), // Container
          ], // <Widget>[]
        ), // Stack

      ), // Container
    ); // Scaffold
  }
}
