import 'package:flutter/material.dart';

class AttendanceDetailsScreen extends StatefulWidget {
  const AttendanceDetailsScreen({super.key});

  @override
  State<AttendanceDetailsScreen> createState() =>
      _AttendanceDetailsScreenState();
}

class _AttendanceDetailsScreenState extends State<AttendanceDetailsScreen> {
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, String>> attendanceRecords = [
    {
      'course': 'Data Structures',
      'code': 'CS-401',
      'date': 'Today',
      'time': '09:00 AM',
      'status': 'Present',
    },
    {
      'course': 'Algorithms',
      'code': 'CS-402',
      'date': 'Yesterday',
      'time': '11:00 AM',
      'status': 'Present',
    },
    {
      'course': 'Database Systems',
      'code': 'CS-403',
      'date': 'Yesterday',
      'time': '02:00 PM',
      'status': 'Late',
    },
    {
      'course': 'Web Development',
      'code': 'CS-404',
      'date': 'Mar 1, 2026',
      'time': '10:00 AM',
      'status': 'Present',
    },
    {
      'course': 'Operating Systems',
      'code': 'CS-405',
      'date': 'Mar 1, 2026',
      'time': '03:00 PM',
      'status': 'Absent',
    },
    {
      'course': 'Data Structures',
      'code': 'CS-401',
      'date': 'Feb 28, 2026',
      'time': '09:00 AM',
      'status': 'Present',
    },
    {
      'course': 'Algorithms',
      'code': 'CS-402',
      'date': 'Feb 27, 2026',
      'time': '11:00 AM',
      'status': 'Present',
    },
    {
      'course': 'Database Systems',
      'code': 'CS-403',
      'date': 'Feb 27, 2026',
      'time': '02:00 PM',
      'status': 'Present',
    },
    {
      'course': 'Web Development',
      'code': 'CS-404',
      'date': 'Feb 26, 2026',
      'time': '10:00 AM',
      'status': 'Late',
    },
  ];

  List<Map<String, String>> get filteredRecords {
    final query = _searchController.text.trim().toLowerCase();
    if (query.isEmpty) return attendanceRecords;

    return attendanceRecords.where((record) {
      final course = record['course']!.toLowerCase();
      final code = record['code']!.toLowerCase();
      return course.contains(query) || code.contains(query);
    }).toList();
  }

  Color _statusBgColor(String status) {
    switch (status) {
      case 'Present':
        return const Color(0xFFDCFCE7);
      case 'Late':
        return const Color(0xFFFFEDD5);
      case 'Absent':
        return const Color(0xFFFEE2E2);
      default:
        return const Color(0xFFE5E7EB);
    }
  }

  Color _statusTextColor(String status) {
    switch (status) {
      case 'Present':
        return const Color(0xFF16A34A);
      case 'Late':
        return const Color(0xFFEA580C);
      case 'Absent':
        return const Color(0xFFEF4444);
      default:
        return const Color(0xFF374151);
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final records = filteredRecords;

    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(18, 22, 18, 18),
              color: Colors.white,
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.arrow_back_ios_new),
                  ),
                  const SizedBox(width: 4),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Attendance Details',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF111827),
                        ),
                      ),
                      Text(
                        'Complete attendance history',
                        style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              child: TextField(
                controller: _searchController,
                onChanged: (_) {
                  setState(() {});
                },
                decoration: InputDecoration(
                  hintText: 'Search by course name...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(
                      color: Color(0xFF2563EB),
                      width: 1.4,
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                itemCount: records.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final record = records[index];
                  final status = record['status']!;

                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 16,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 10,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                record['course']!,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF111827),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                record['code']!,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF6B7280),
                                ),
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.calendar_today_outlined,
                                    size: 16,
                                    color: Color(0xFF6B7280),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    record['date']!,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: Color(0xFF6B7280),
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  const Icon(
                                    Icons.access_time,
                                    size: 16,
                                    color: Color(0xFF6B7280),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    record['time']!,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: Color(0xFF6B7280),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: _statusBgColor(status),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            status,
                            style: TextStyle(
                              color: _statusTextColor(status),
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ],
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
