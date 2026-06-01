import 'package:flutter/material.dart';


class CurrencyConverter extends StatefulWidget {
  const CurrencyConverter({super.key});

  @override
  State<CurrencyConverter> createState() => _CurrencyConverterState();
}
class _CurrencyConverterState extends State<CurrencyConverter> {

  final TextEditingController textEditingController = TextEditingController();
   double resulte = 0;
  @override
  Widget build(BuildContext context) {
   
    final border = OutlineInputBorder(
      borderSide: const BorderSide(style: BorderStyle.solid, width: 2.0),
      borderRadius: BorderRadius.circular(20),
    );

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        title: Text("Curency Convert App"),
        centerTitle: true,
        titleTextStyle: TextStyle(color: Colors.white, fontSize: 20),
      ),
      backgroundColor: Colors.black,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
               'INR: ${resulte.toString()}'
              ,
                style: TextStyle(
                  fontSize: 55,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: textEditingController,
                decoration: InputDecoration(
                  hintText: "Please enter your currency USD",
                  hintStyle: const TextStyle(color: Colors.black, fontSize: 22),
                  prefixIcon: const Icon(Icons.monetization_on_outlined),
                  prefixIconColor: Colors.black,
                  filled: true,
                  focusedBorder: border,
                  enabledBorder: border,
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
              ),

              const SizedBox(height: 20),

              TextButton(
                onPressed: () {
                  setState(() {
                     resulte = double.parse(textEditingController.text)*63;
                  });
               
                },
                style: TextButton.styleFrom(
                  backgroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: BorderSide(color: Colors.black, width: 2),
                  ),
                ),

                child: const Text("Convert"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
