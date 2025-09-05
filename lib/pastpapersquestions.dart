import 'package:flutter/material.dart';

// ignore: camel_case_types
class pastpapersquestions extends StatefulWidget {
  const pastpapersquestions({super.key});

  @override
  State<pastpapersquestions> createState() => _question21State();
}

// ignore: camel_case_types
class _question21State extends State<pastpapersquestions> {
  String ExerciseType = 'weightlifting';
  TextEditingController reps = TextEditingController();
  TextEditingController duration = TextEditingController();
  final _formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.amber, title: const Text("Home")),
      body: Form(
        key: _formkey,
        child: Column(
          children: [
            DropdownButtonFormField(
              value: ExerciseType,
              items: const [
                DropdownMenuItem(
                  value: "weightlifting",
                  child: Text("weightlifting"),
                ),
                DropdownMenuItem(value: "cardio", child: Text("cardio")),
                DropdownMenuItem(value: "yoga", child: Text("yoga")),
              ],
              onChanged: (val) {
                setState(() {
                  ExerciseType = val.toString();
                });
              },
            ),
            const SizedBox(height: 20),
            TextFormField(
              validator: (val) {
                if (val == null || val.isEmpty) {
                  return "Enter valid number of reps";
                }
                if (int.tryParse(val)! <= 0) {
                  return "The value should be greater than 0";
                }
                return null;
              },
              controller: reps,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.work_outline),
                border: OutlineInputBorder(),
                hintText: "Number Of Reps",
              ),
            ),
            const SizedBox(height: 20),
            TextFormField(
              validator: (val) {
                if (val == null || val.isEmpty) {
                  return "Enter valid duration";
                }
                if (int.tryParse(val)! <= 0) {
                  return "The value should be greater than 0";
                }
                return null;
              },
              controller: duration,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.timer),
                border: OutlineInputBorder(),
                hintText: "Duration (minutes)",
              ),
            ),
            ElevatedButton(
              onPressed: () {
                if (_formkey.currentState!.validate()) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => worksummary(
                        exerciseType: ExerciseType,
                        Reps: int.parse(reps.text), // ✅ convert String → int
                        Duration: int.parse(
                          duration.text,
                        ), // ✅ convert String → int
                      ),
                    ),
                  );
                }
              },
              child: const Text("Work Summary"),
            ),
          ],
        ),
      ),
    );
  }
}

// ignore: camel_case_types
class worksummary extends StatelessWidget {
  final String exerciseType;
  final int Reps;
  final int Duration;

  const worksummary({
    super.key,
    required this.exerciseType,
    required this.Reps,
    required this.Duration,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Workout Summary")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            "Exercise Type: $exerciseType",
            style: const TextStyle(fontSize: 18),
          ),
          Text("Reps: $Reps", style: const TextStyle(fontSize: 18)),
          Text(
            "Duration: $Duration minutes",
            style: const TextStyle(fontSize: 18),
          ),
        ],
      ),
    );
  }
}
