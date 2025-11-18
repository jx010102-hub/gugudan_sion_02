import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late List dan;
  late int num;
  late int selectedItem;
  late int result;

  @override
  void initState() {
    super.initState();

    dan = List.generate(8, (index) => index + 2);
    num = 1;
    selectedItem = 0;
    result = dan[selectedItem] * num;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("sion's\n ${dan[selectedItem]} 단"),
        toolbarHeight: 80,
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 300,
              height: 250,
              child: CupertinoPicker(
                itemExtent: 50,
                scrollController:
                    FixedExtentScrollController(
                      initialItem: 0,
                    ),
                onSelectedItemChanged: (value) {
                  selectedItem = value;
                  result = dan[selectedItem] * num;
                  setState(() {});
                },
                children: List.generate(
                  8,
                  (selectedItem) => Center(
                    child: Text('${dan[selectedItem]} 단'),
                  ),
                ),
              ),
            ),
            Container(
              color: Colors.blueGrey,
              width: 300,
              height: 350,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(9, (index) {
                  int num = index + 1;
                  int result = dan[selectedItem] * num;
                  return Text(
                    '${dan[selectedItem]}* $num = $result',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
