import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});
  final List employees = [
    {'name': 'John', 'age': 30, 'position': 'Manager'},
    {'name': 'Jane', 'age': 25, 'position': 'Developer'},
    {'name': 'Bob', 'age': 35, 'position': 'Designer'},
    {'name': 'Alice', 'age': 28, 'position': 'Tester'},
    {'name': 'Tom', 'age': 32, 'position': 'Support'},
    {'name': 'Sara', 'age': 27, 'position': 'HR'},
    {'name': 'Mike', 'age': 40, 'position': 'CEO'},
    {'name': 'Emily', 'age': 22, 'position': 'Intern'},
  ];
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('MyApp')),
        body: Container(
          child: ListView(
            children: [
              Card(
                child: ListTile(
                  onTap: () {
                    print("x");
                  },
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  enabled: true,
                  title: Text(employees[0]['name']),
                  subtitle: Text(
                    'Age: ${employees[0]['age']} - Position: ${employees[0]['position']}',
                  ),
                  leading: CircleAvatar(child: Text(employees[0]['name'][0])),
                  trailing: Icon(Icons.arrow_forward_ios),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
