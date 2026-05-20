import 'package:flutter/material.dart';

class AttendancePage extends StatefulWidget {
  const AttendancePage({super.key});

  @override
  State<AttendancePage> createState() => _AttendancePageState();
}

class _AttendancePageState extends State<AttendancePage> {

  List<Map<String, dynamic>> students = [

    {
      "name": "Rahul",
      "present": true,
    },

    {
      "name": "Priya",
      "present": false,
    },

    {
      "name": "Kiran",
      "present": true,
    },

    {
      "name": "Anu",
      "present": false,
    },
  ];

  int get presentCount {

    return students
        .where((student) => student["present"] == true)
        .length;
  }

  double get attendancePercentage {

    return presentCount / students.length;
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Attendance"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(15),

        child: Column(

          children: [

            // Attendance Card
            Card(
              elevation: 5,

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),

              child: Padding(
                padding: const EdgeInsets.all(20),

                child: Column(

                  children: [

                    const Text(
                      "Attendance Summary",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    LinearProgressIndicator(
                      value: attendancePercentage,
                      minHeight: 12,
                      borderRadius:
                      BorderRadius.circular(10),
                    ),

                    const SizedBox(height: 15),

                    Text(
                      "${(attendancePercentage * 100).toStringAsFixed(0)}%",
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      "Present: $presentCount / ${students.length}",
                      style: const TextStyle(
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Student List
            Expanded(

              child: ListView.builder(

                itemCount: students.length,

                itemBuilder: (context, index) {

                  var student = students[index];

                  return Card(

                    elevation: 3,

                    child: ListTile(

                      leading: CircleAvatar(
                        backgroundColor:
                        student["present"]
                            ? Colors.green
                            : Colors.red,

                        child: Text(
                          student["name"][0],
                          style: const TextStyle(
                            color: Colors.white,
                          ),
                        ),
                      ),

                      title: Text(
                        student["name"],
                        style: const TextStyle(
                          fontSize: 18,
                        ),
                      ),

                      subtitle: Text(
                        student["present"]
                            ? "Present"
                            : "Absent",
                      ),

                      trailing: Switch(

                        value: student["present"],

                        onChanged: (value) {

                          setState(() {
                            student["present"] = value;
                          });
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}