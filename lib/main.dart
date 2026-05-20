import 'package:flutter/material.dart';
import 'login_page.dart';

void main() => runApp(const AttendanceApp());

class AttendanceApp extends StatelessWidget {
  const AttendanceApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Attendance Tracker',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF378ADD)),
        useMaterial3: true,
      ),
      home: const LoginPage(),
    );
  }
}

class Subject {
  final String name;
  final IconData icon;
  int attended;
  int total;

  Subject({
    required this.name,
    required this.icon,
    this.attended = 0,
    this.total = 0,
  });

  double get percentage => total == 0 ? 0 : attended / total * 100;
}

class AttendanceHome extends StatefulWidget {
  const AttendanceHome({super.key});
  @override
  State<AttendanceHome> createState() => _AttendanceHomeState();
}

class _AttendanceHomeState extends State<AttendanceHome> {
  List<String> students = ['Rahul', 'Priya', 'Kiran', 'Anu', 'Ramesh'];
  Map<String, bool> attendance = {};
  final TextEditingController _studentCtrl = TextEditingController();

  DateTime selectedDate = DateTime.now();

  List<Subject> subjects = [
    Subject(name: 'Maths',   icon: Icons.calculate_outlined,  attended: 3, total: 5),
    Subject(name: 'Science', icon: Icons.science_outlined,     attended: 4, total: 5),
    Subject(name: 'English', icon: Icons.menu_book_outlined,   attended: 2, total: 5),
    Subject(name: 'Social',  icon: Icons.public_outlined,      attended: 5, total: 5),
  ];

  int get presentCount => attendance.values.where((v) => v).length;

  double get attendancePct =>
      students.isEmpty ? 0 : presentCount / students.length * 100;

  double get overallSubjectPct {
    if (subjects.isEmpty) return 0;
    final totalAtt = subjects.fold(0, (s, e) => s + e.attended);
    final totalCls = subjects.fold(0, (s, e) => s + e.total);
    return totalCls == 0 ? 0 : totalAtt / totalCls * 100;
  }

  int get classesNeededFor75 {
    final totalAtt = subjects.fold(0, (s, e) => s + e.attended);
    final totalCls = subjects.fold(0, (s, e) => s + e.total);
    if (totalCls == 0) return 0;
    final needed = ((0.75 * totalCls) - totalAtt) / 0.25;
    return needed <= 0 ? 0 : needed.ceil();
  }

  Color _pctColor(double pct) {
    if (pct >= 75) return const Color(0xFF27500A);
    if (pct >= 50) return const Color(0xFF854F0B);
    return const Color(0xFFA32D2D);
  }

  Color _barColor(double pct) {
    if (pct >= 75) return const Color(0xFF639922);
    if (pct >= 50) return const Color(0xFFBA7517);
    return const Color(0xFFE24B4A);
  }

  void _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) setState(() => selectedDate = picked);
  }

  void _addStudent() {
    if (_studentCtrl.text.trim().isNotEmpty) {
      setState(() => students.add(_studentCtrl.text.trim()));
      _studentCtrl.clear();
    }
  }

  void _editSubject(int index) {
    final Subject s = subjects[index];
    final attCtrl = TextEditingController(text: s.attended.toString());
    final totCtrl = TextEditingController(text: s.total.toString());

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Edit ${s.name}'),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(
            controller: attCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Classes attended'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: totCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Total classes'),
          ),
        ]),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              setState(() {
                s.attended = int.tryParse(attCtrl.text) ?? s.attended;
                s.total    = int.tryParse(totCtrl.text) ?? s.total;
                if (s.attended > s.total) s.attended = s.total;
              });
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _studentCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final days   = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
    final months = ['Jan','Feb','Mar','Apr','May','Jun',
      'Jul','Aug','Sep','Oct','Nov','Dec'];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Attendance Tracker',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
        ),
        leading: const BackButton(),
        actions: [
          IconButton(icon: const Icon(Icons.more_horiz), onPressed: () {}),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          // ── Date strip ──────────────────────────────────────
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(children: [
              _DateChip(
                icon: Icons.calendar_today_outlined,
                label: days[selectedDate.weekday % 7],
                onTap: _pickDate,
              ),
              const SizedBox(width: 8),
              _DateChip(
                icon: Icons.event_outlined,
                label: '${selectedDate.day} ${months[selectedDate.month - 1]}',
                onTap: _pickDate,
              ),
              const SizedBox(width: 8),
              _DateChip(
                icon: Icons.calendar_month_outlined,
                label: '${selectedDate.year}',
                onTap: _pickDate,
              ),
            ]),
          ),

          const SizedBox(height: 16),

          // ── Stats row ───────────────────────────────────────
          Row(children: [
            _StatCard(
              label: 'Total',
              value: '${students.length}',
              valueColor: const Color(0xFF185FA5),
            ),
            const SizedBox(width: 10),
            _StatCard(
              label: 'Present',
              value: '$presentCount',
              valueColor: const Color(0xFF3B6D11),
            ),
            const SizedBox(width: 10),
            _StatCard(
              label: 'Attendance',
              value: '${attendancePct.toStringAsFixed(0)}%',
              valueColor: _pctColor(attendancePct),
            ),
          ]),

          const SizedBox(height: 20),

          // ── Subjects ────────────────────────────────────────
          const _SectionHeader(title: 'Subject-wise attendance'),
          const SizedBox(height: 8),
          GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: subjects.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 2.0,
            ),
            itemBuilder: (_, i) {
              final s = subjects[i];
              return GestureDetector(
                onTap: () => _editSubject(i),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.black12, width: 0.5),
                  ),
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(children: [
                        Icon(s.icon, size: 14, color: Colors.black45),
                        const SizedBox(width: 4),
                        Text(
                          s.name,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ]),
                      Text(
                        '${s.attended}/${s.total} · ${s.percentage.toStringAsFixed(0)}%',
                        style: TextStyle(
                          fontSize: 11,
                          color: _pctColor(s.percentage),
                        ),
                      ),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: s.total == 0 ? 0 : s.attended / s.total,
                          minHeight: 5,
                          backgroundColor: Colors.black.withOpacity(0.08),
                          valueColor: AlwaysStoppedAnimation(
                            _barColor(s.percentage),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),

          const SizedBox(height: 20),

          // ── Overall % calculator ────────────────────────────
          const _SectionHeader(title: 'Overall % calculator'),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.black12, width: 0.5),
            ),
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Overall attendance',
                      style: TextStyle(fontSize: 13),
                    ),
                    Text(
                      '${overallSubjectPct.toStringAsFixed(1)}%',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: _pctColor(overallSubjectPct),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: overallSubjectPct / 100,
                    minHeight: 8,
                    backgroundColor: const Color(0xFFEEEEEE),
                    valueColor: AlwaysStoppedAnimation(
                      _barColor(overallSubjectPct),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Row(children: [
                  const Icon(Icons.info_outline, size: 14, color: Colors.black38),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      overallSubjectPct >= 75
                          ? 'Great! You meet the 75% requirement'
                          : 'Need $classesNeededFor75 more classes to reach 75%',
                      style: TextStyle(
                        fontSize: 12,
                        color: overallSubjectPct >= 75
                            ? const Color(0xFF3B6D11)
                            : const Color(0xFFA32D2D),
                      ),
                    ),
                  ),
                ]),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // ── Add student ─────────────────────────────────────
          const _SectionHeader(title: 'Students'),
          const SizedBox(height: 8),
          Row(children: [
            Expanded(
              child: TextField(
                controller: _studentCtrl,
                decoration: InputDecoration(
                  hintText: 'Enter student name',
                  hintStyle: const TextStyle(fontSize: 13),
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 10,
                    horizontal: 14,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide:
                    const BorderSide(color: Colors.black26, width: 0.5),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
            ),
            const SizedBox(width: 10),
            FilledButton(
              onPressed: _addStudent,
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF378ADD),
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text('+ Add'),
            ),
          ]),

          const SizedBox(height: 12),

          // ── Student list ────────────────────────────────────
          ...students.asMap().entries.map((entry) {
            final i    = entry.key;
            final name = entry.value;
            final isPresent = attendance[name] ?? false;

            final avatarColors = [
              [const Color(0xFFE6F1FB), const Color(0xFF185FA5)],
              [const Color(0xFFEAF3DE), const Color(0xFF3B6D11)],
              [const Color(0xFFFAEEDA), const Color(0xFF854F0B)],
              [const Color(0xFFFBEAF0), const Color(0xFF993556)],
              [const Color(0xFFE1F5EE), const Color(0xFF0F6E56)],
            ];
            final clr = avatarColors[i % avatarColors.length];

            return Container(
              margin: const EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.black12, width: 0.5),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                leading: CircleAvatar(
                  backgroundColor: clr[0],
                  child: Text(
                    name.substring(0, 2).toUpperCase(),
                    style: TextStyle(
                      color: clr[1],
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                title: Text(
                  name,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                subtitle: Text(
                  'Roll ${(i + 1).toString().padLeft(2, '0')}',
                  style: const TextStyle(fontSize: 12),
                ),
                trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: isPresent
                          ? const Color(0xFFEAF3DE)
                          : const Color(0xFFFCEBEB),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      isPresent ? 'Present' : 'Absent',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: isPresent
                            ? const Color(0xFF27500A)
                            : const Color(0xFF791F1F),
                      ),
                    ),
                  ),
                  Checkbox(
                    value: isPresent,
                    activeColor: const Color(0xFF378ADD),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    onChanged: (val) =>
                        setState(() => attendance[name] = val!),
                  ),
                ]),
              ),
            );
          }),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

// ─── Reusable Widgets ──────────────────────────────────────────────────────

class _DateChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _DateChip({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: const Color(0xFFE6F1FB),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFF378ADD), width: 0.5),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon, size: 14, color: const Color(0xFF185FA5)),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Color(0xFF0C447C),
            ),
          ),
        ]),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color valueColor;

  const _StatCard({
    required this.label,
    required this.value,
    required this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.black12, width: 0.5),
        ),
        child: Column(children: [
          Text(label,
              style: const TextStyle(fontSize: 11, color: Colors.black45)),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: valueColor,
            ),
          ),
        ]),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title.toUpperCase(),
      style: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        color: Colors.black45,
        letterSpacing: 0.6,
      ),
    );
  }