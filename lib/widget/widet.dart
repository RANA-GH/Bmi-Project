import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final double height;
  final Function() onpressed;
  const CustomButton({
    super.key,
    required this.text,
    this.height = 50,
    required this.onpressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,

      child: ElevatedButton(
        onPressed: onpressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.pink,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        child: Text(text, style: TextStyle(fontSize: 20, color: Colors.white)),
      ),
    );
  }
}

class GenderSelector extends StatefulWidget {
  const GenderSelector({super.key});

  @override
  State<GenderSelector> createState() => _GenderSelectorState();
}

class _GenderSelectorState extends State<GenderSelector> {
  String selectedGender = ""; // "" = لا شيء، "male" أو "female"

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Gender(
            icon: Icons.male,
            gender: "Male",
            isSelected: selectedGender == "male",
            onTap: () {
              setState(() {
                selectedGender = "male";
              });
            },
          ),
        ),
        Expanded(
          child: Gender(
            icon: Icons.female,
            gender: "Female",
            isSelected: selectedGender == "female",
            onTap: () {
              setState(() {
                selectedGender = "female";
              });
            },
          ),
        ),
      ],
    );
  }
}

class Gender extends StatelessWidget {
  final IconData icon;
  final String gender;
  final bool isSelected;
  final VoidCallback onTap;

  const Gender({
    super.key,
    required this.icon,
    required this.gender,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.all(15),
        padding: EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: isSelected ? Color(0xffeeb1555) : Color(0xff1F1E33),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 100, color: Colors.white),
            const SizedBox(height: 10),
            Text(
              gender,
              style: const TextStyle(fontSize: 20, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}

class Personal_Info extends StatefulWidget {
  final int number;
  final String info;

  const Personal_Info({super.key, required this.info, required this.number});

  @override
  State<Personal_Info> createState() => _Personal_InfoState();
}

class _Personal_InfoState extends State<Personal_Info> {
  late int number = widget.number;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Color(0xff1F1E33),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            widget.info,
            style: TextStyle(fontSize: 20, color: Colors.white),
          ),
          Text(
            number.toString(),
            style: TextStyle(fontSize: 20, color: Colors.white),
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton.filled(
                icon: Icon(Icons.remove),
                onPressed: () {
                  setState(() {
                    number--;
                  });
                },
                color: Colors.white,
                iconSize: 20,
                style: IconButton.styleFrom(backgroundColor: Color(0xff32313D)),
              ),
              IconButton.filled(
                icon: Icon(Icons.add),
                style: IconButton.styleFrom(backgroundColor: Color(0xff32313D)),
                onPressed: () {
                  setState(() {
                    number++;
                  });
                },
                color: Colors.white,
                iconSize: 20,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
