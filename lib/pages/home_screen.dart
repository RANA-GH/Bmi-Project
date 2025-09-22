import 'package:flutter/material.dart';
import 'package:myapp3/pages/result_screen.dart';
import 'package:myapp3/widget/widet.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int height = 174;
  double weight = 70;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0a0c21),
      appBar: AppBar(
        backgroundColor: const Color(0xff0a0c21),
        title: const Text(
          'bmi Calculater',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          Expanded(child: GenderSelector()),

          Expanded(
            child: Container(
              width: double.infinity,
              margin: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Color(0xff1F1E33),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Height",
                    style: TextStyle(fontSize: 25, color: Colors.white),
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,

                    children: [
                      Text(
                        height.toString(),
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      Text(
                        "cm",
                        style: TextStyle(fontSize: 15, color: Colors.white),
                      ),
                    ],
                  ),
                  Slider(
                    value: height.toDouble(),
                    min: 120,
                    max: 250,
                    activeColor: Colors.pink,
                    inactiveColor: Color(0xFF525365),
                    onChanged: (value) {
                      setState(() {
                        height = value.toInt();
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Row(
              children: [
                Expanded(child: Personal_Info(info: "Age", number: 30)),
                Expanded(
                  child: Personal_Info(info: "Weight", number: weight.toInt()),
                ),
              ],
            ),
          ),

          //Bottons Calculate BMI
          CustomButton(
            text: "Calculate ",
            onpressed: () {
              double weight = this.weight;
              double bmi = weight / ((height / 100) * (height / 100));
              Navigator.push(context, MaterialPageRoute(builder: (context) {
                return ResultScreen(result: bmi.toStringAsFixed(2));
              }));
            },
          ),
        ],
      ),
    );
  }
}
