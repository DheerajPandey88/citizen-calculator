import 'package:flutter/material.dart';
import '../widgets/calc_button.dart';
import 'history_screen.dart';
import '../services/api_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String output = "0";
  String _input = "";
  double num1 = 0;
  double num2 = 0;
  String operator = "";

  void buttonPressed(String buttonText) async {
    setState(() {
      if (buttonText == "C") {
        _input = "";
        output = "0";
        num1 = 0;
        num2 = 0;
        operator = "";
      } else if (["+", "-", "×", "÷"].contains(buttonText)) {
        num1 = double.tryParse(output) ?? 0;
        operator = buttonText;
        _input = "";
      } else if (buttonText == "=") {
        num2 = double.tryParse(output) ?? 0;
        if (operator == "+") {
          output = (num1 + num2).toString();
        } else if (operator == "-") output = (num1 - num2).toString();
        else if (operator == "×") output = (num1 * num2).toString();
        else if (operator == "÷") output = (num2 != 0 ? (num1 / num2).toString() : "Error");
        _input = output;
        ApiService.saveCalculation('$num1 $operator $num2', output); // save to API
        operator = "";
      } else {
        _input += buttonText;
        output = _input;
      }
    });
  }

  Widget buildButtonRow(List<String> buttons) {
    return Row(
      children: buttons.map((text) {
        Color btnColor = (text == "=" || text == "C") ? Colors.orange : Colors.blueGrey;
        return CalcButton(text: text, color: btnColor, onTap: () => buttonPressed(text));
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).brightness == Brightness.dark ? Colors.grey[900] : Colors.grey[200],
      appBar: AppBar(
        title: Text('SmartCalc'),
        actions: [
          IconButton(
            icon: Icon(Icons.history),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => HistoryScreen())),
          )
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: EdgeInsets.symmetric(vertical: 24, horizontal: 12),
              child: Text(output, style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold)),
            ),
          ),
          buildButtonRow(["7","8","9","÷"]),
          buildButtonRow(["4","5","6","×"]),
          buildButtonRow(["1","2","3","-"]),
          buildButtonRow(["0","C","=","+"]),
        ],
      ),
    );
  }
}
