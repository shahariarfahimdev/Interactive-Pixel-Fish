import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Interactive Pixel Fish',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Fish - SHAHARIAR FAHIM'),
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
  Color clr2 = Colors.blue, eyecolor = Colors.black;
  void changetoRed (){
    clr2 = Colors.red; setState(() {
    });
  }
  void changetoBlue (){
    clr2 = Colors.blue; setState(() {
    });
  }
  void changetoGreen (){
    clr2 = Colors.green; setState(() {
    });
  }
  void changetoPurp (){
    clr2 = Colors.purple; setState(() {
    });
  }
  void changeEyeColor(){
    eyecolor = clr2; setState(() {
    });
  }
  Row r1 ({double st=0.0, double ct = 0.0, double sb = 170.0, double cb = 70.0}){
    return Row (children: [
      SizedBox(width: st,),//st
      Container(width: ct, height: 10, color: clr2,),//ct
      SizedBox(width: sb,),//body
      Container(width: cb, height: 10, color: clr2,)//body
    ],);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(

        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),
      ),
      body: SafeArea(child: SingleChildScrollView(child: Column(children: [
        SizedBox(height: 32,),
        FittedBox(fit: BoxFit.scaleDown, child: SizedBox(width: 350, child: Column(children: [r1(sb: 160, cb: 90) , r1(sb:150, cb: 110), r1(sb: 140, cb: 130),
        r1(sb: 130, cb: 150),  r1(st: 10,ct: 10, sb: 100, cb: 170),
        r1(st:10, ct:20, sb: 80, cb:190), // eye follows
        Row(children: [
          SizedBox(width: 10,),
          Container(width: 30, height: 10, color: clr2,),
          SizedBox(width: 60,),
          Container(width: 170, height: 10, color: clr2,),
          Container(width: 10, height: 10, color: eyecolor,),
          Container(width: 30, height: 10, color: clr2,)
        ],),

        // r1(st:10, ct:30, sb:60, cb:210),
        r1(st:10, ct:40, sb:40, cb:230),
        r1(st:10, ct: 50, sb:20, cb:250),r1(st:10, ct: 50, sb:0, cb:290),//center
        r1(st:10, ct: 50, sb:20, cb:250), r1(st:10, ct: 40, sb:40, cb:230),
        r1(st:10, ct: 30, sb:60, cb:210),r1(st:10, ct: 20, sb:80, cb:190),
        r1(st:10, ct: 10, sb:100, cb:170), r1(sb:130, cb:150), r1(sb:140, cb:130),
        r1(sb:150,cb:110), r1(sb: 160, cb:90)]))),
        Text('SHAHARIAR FAHIM', style: TextStyle(color: Colors.grey),),
        SizedBox(height: 32,),
        Wrap(spacing: 8, runSpacing: 8, children: [
          OutlinedButton(onPressed: changetoRed, child: Text('Red')),
          OutlinedButton(onPressed: changetoBlue, child: Text('Blue')),
          OutlinedButton(onPressed: changetoGreen, child: Text('Green')),
          OutlinedButton(onPressed: changetoPurp, child: Text('Purple')),
          OutlinedButton(onPressed: changeEyeColor, child: Text('Set eye color')),
        ],)
      ],))),
    );

  }
}

