import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'screen_arguments.dart';
import 'tujuan.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List dataGame = [];

  @override
  void initState() {
    super.initState();
    _ambilData();
  }

  Future _ambilData() async {
    try {
      final response = await http.get(
        Uri.parse('https://www.freetogame.com/api/games'),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          dataGame = data.take(10).toList();
        });
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text('Halaman Home'),
      ),
      body: ListView.builder(
        itemCount: dataGame.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              final args = ScreenArguments(
                dataGame[index]['title'],
                dataGame[index]['genre'],
                dataGame[index]['short_description'],
                dataGame[index]['thumbnail'],
              );

              Navigator.pushNamed(
                context,
                Tujuan.routeName,
                arguments: args,
              );
            },
            child: Container(
              margin: const EdgeInsets.all(12),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(dataGame[index]['thumbnail']),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    dataGame[index]['title'],
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text('Genre: ${dataGame[index]['genre']}'),
                  Text('Platform: ${dataGame[index]['platform']}'),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
