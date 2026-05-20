import 'package:flutter/material.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

class AttendancePage extends StatelessWidget {
  const AttendancePage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xFFF5F5F5),

      appBar: AppBar(

        backgroundColor: Colors.black,
        elevation: 0,

        leading: const Icon(
          Icons.arrow_back,
          color: Colors.white,
        ),

        title: const Text(
          "Attendance",
          style: TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),

        centerTitle: true,
      ),

      body: SingleChildScrollView(

        child: Padding(
          padding: const EdgeInsets.all(15),

          child: Column(

            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              const SizedBox(height: 10),

              // Tabs
              Row(

                children: [

                  Column(
                    children: [

                      const Text(
                        "Current",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF222B5C),
                        ),
                      ),

                      const SizedBox(height: 8),

                      Container(
                        width: 90,
                        height: 4,
                        color: const Color(0xFF222B5C),
                      ),
                    ],
                  ),

                  const SizedBox(width: 40),

                  const Text(
                    "Previous",
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Semester Card
              Container(

                padding: const EdgeInsets.all(15),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                  BorderRadius.circular(20),
                ),

                child: Row(

                  children: [

                    Container(
                      width: 90,
                      height: 110,

                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius:
                        BorderRadius.circular(20),
                      ),

                      child: const Center(
                        child: Text(
                          "Sem\n6",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 20),

                    Expanded(

                      child: Column(

                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [

                          const Text(
                            "A.Y. 2025-26 - Even",
                            style: TextStyle(
                              fontSize: 22,
                              color: Colors.teal,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 20),

                          LinearPercentIndicator(
                            lineHeight: 10,
                            percent: 0.70,

                            progressColor: Colors.red,

                            backgroundColor:
                            Colors.grey.shade300,

                            barRadius:
                            const Radius.circular(10),
                          ),

                          const SizedBox(height: 15),

                          const Align(
                            alignment:
                            Alignment.centerRight,

                            child: Text(
                              "70.00%",
                              style: TextStyle(
                                fontSize: 28,
                                color: Colors.red,
                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Icon(
                      Icons.keyboard_arrow_down,
                      size: 35,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              // Summary Card
              Container(

                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                  BorderRadius.circular(20),
                ),

                child: Column(

                  children: [

                    Row(

                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,

                      children: const [

                        Text(
                          "Present :",
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.green,
                          ),
                        ),

                        Text(
                          "119 / 211",
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.green,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),

                        Text(
                          "Absent :",
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.red,
                          ),
                        ),

                        Text(
                          "51 / 211",
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.red,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    Row(

                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,

                      children: const [

                        Text(
                          "Pending :",
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.orange,
                          ),
                        ),

                        Text(
                          "0 / 211",
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.orange,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),

                        Text(
                          "No Attendance :",
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.blue,
                          ),
                        ),

                        Text(
                          "41 / 211",
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.blue,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Info
              Container(

                padding: const EdgeInsets.all(15),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                  BorderRadius.circular(20),
                ),

                child: const Text(
                  "P = Present , A = Absent, NA = No Attendance, - = No Lecture/Lab",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Table Header
              Container(

                padding: const EdgeInsets.all(12),

                decoration: const BoxDecoration(
                  color: Colors.white,
                ),

                child: Row(

                  mainAxisAlignment:
                  MainAxisAlignment.spaceAround,

                  children: const [

                    SizedBox(
                      width: 70,
                      child: Text(
                        "Date",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    Text("Slot\n1"),
                    Text("Slot\n2"),
                    Text("Slot\n3"),
                    Text("Slot\n4"),
                    Text("Slot\n5"),
                  ],
                ),
              ),

              attendanceRow(
                "13-May-26\nWed",
                ["NA", "NA", "P", "NA", "NA"],
              ),

              attendanceRow(
                "12-May-26\nTue",
                ["NA", "NA", "NA", "-", "-"],
              ),

              attendanceRow(
                "11-May-26\nMon",
                ["NA", "NA", "-", "-", "-"],
              ),

              attendanceRow(
                "08-May-26\nFri",
                ["A", "NA", "-", "-", "-"],
              ),

              attendanceRow(
                "07-May-26\nThu",
                ["A", "-", "-", "-", "-"],
              ),

              attendanceRow(
                "06-May-26\nWed",
                ["A", "P", "A", "P", "-"],
              ),

              attendanceRow(
                "05-May-26\nTue",
                ["P", "P", "P", "P", "-"],
              ),

              attendanceRow(
                "04-May-26\nMon",
                ["A", "A", "A", "P", "-"],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget attendanceRow(
      String date,
      List<String> slots,
      ) {

    return Container(

      margin: const EdgeInsets.only(bottom: 2),

      color: Colors.white,

      child: Padding(
        padding: const EdgeInsets.all(10),

        child: Row(

          children: [

            SizedBox(
              width: 90,

              child: Text(
                date,
                style: const TextStyle(
                  fontSize: 18,
                ),
              ),
            ),

            ...slots.map((slot) {

              Color textColor = Colors.black;
              Color bgColor = Colors.white;

              if (slot == "P") {
                textColor = Colors.green;
                bgColor = Colors.green.shade50;
              }

              if (slot == "A") {
                textColor = Colors.red;
                bgColor = Colors.red.shade50;
              }

              if (slot == "NA") {
                textColor = Colors.blue;
                bgColor = Colors.blue.shade50;
              }

              return Expanded(

                child: Container(
                  height: 60,

                  alignment: Alignment.center,

                  color: bgColor,

                  child: Text(
                    slot,
                    style: TextStyle(
                      color: textColor,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );

            }).toList(),
          ],
        ),
      ),
    );
  }
}