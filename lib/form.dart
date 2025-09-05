import 'package:flutter/material.dart';

// ignore: camel_case_types
class form extends StatefulWidget {
  const form({super.key});

  @override
  State<form> createState() => _formState();
}

// ignore: camel_case_types
class _formState extends State<form> {
  TextEditingController name = TextEditingController();
  TextEditingController numb = TextEditingController();
  bool ch1 = false;
  bool ch2 = false;
  String? gender;
  String framework = "flutter";
  double sliderval = 0;
  bool on = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text("First Screen", style: TextStyle(color: Colors.white)),
      ),
      body: Column(
        children: [
          SizedBox(height: 10),
          Center(child: Text("Apply For job")),
          Row(
            children: [
              Text("Field:-"),
              Text("Commerce"),
              Checkbox(
                value: ch1,
                onChanged: (newval) {
                  setState(() {
                    ch1 = newval!;
                  });
                },
              ),
              Text("Science"),
              Checkbox(
                value: ch2,
                onChanged: (newval) {
                  setState(() {
                    ch2 = newval!;
                  });
                },
              ),
            ],
          ),
          TextFormField(
            controller: name,
            validator: (val) {
              if (val == null || val.isEmpty) {
                return "Plz Enter valid name";
              }
            },
            decoration: InputDecoration(
              labelText: "Enter Name",
              prefixIcon: Icon(Icons.person_pin_circle),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
          SizedBox(height: 20),
          TextFormField(
            controller: numb,
            validator: (val) {
              if (val == null || val.isEmpty) {
                return "Plz Enter valid name";
              }
              if (val.length < 8) {
                return "Plz enter Atleast 8 numbers";
              }
            },
            decoration: InputDecoration(
              labelText: "Enter NUmber",

              prefixIcon: Icon(Icons.person_pin_circle),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),

          Row(
            children: [
              Text("Enter Your gender"),
              Text("Male"),
              Radio(
                value: "male",
                groupValue: gender,
                onChanged: (val) {
                  setState(() {
                    gender = val.toString();
                  });
                },
              ),
              Text("Female"),
              Radio(
                value: "female",
                groupValue: gender,
                onChanged: (val) {
                  setState(() {
                    gender = val.toString();
                  });
                },
              ),
            ],
          ),
          DropdownButtonFormField(
            value: framework,
            decoration: InputDecoration(border: OutlineInputBorder()),
            items: [
              DropdownMenuItem(value: "flutter", child: Text("flutter")),
              DropdownMenuItem(value: "java", child: Text("java")),
              DropdownMenuItem(value: "C++", child: Text("C++")),
            ],
            onChanged: (val) {
              setState(() {
                framework = val.toString();
              });
            },
          ),
          Slider(
            min: 0,
            max: 100,
            divisions: 10,
            value: sliderval,
            label: sliderval.toString(),
            onChanged: (val) {
              setState(() {
                sliderval = val;
              });
            },
          ),
          Switch(
            value: on,
            onChanged: (val) {
              setState(() {
                on = val;
              });
            },
          ),
          if (on) // 👈 Correct conditional rendering
            Column(
              children: [
                Text("Name: ${name.text}", style: TextStyle(fontSize: 18)),
                Text("Number: ${numb.text}", style: TextStyle(fontSize: 18)),
                Text("Field (Commerce): $ch1", style: TextStyle(fontSize: 18)),
                Text("Field (Science): $ch2", style: TextStyle(fontSize: 18)),
                Text("Gender: $gender", style: TextStyle(fontSize: 18)),
                Text("Framework: $framework", style: TextStyle(fontSize: 18)),
                Text(
                  "Slider Value: ${sliderval.toInt()}",
                  style: TextStyle(fontSize: 18),
                ),
                Text("Switch: $on", style: TextStyle(fontSize: 18)),

                ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text("hello Beautiful")));
                  },
                  child: Text("show"),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
