import 'package:flutter/material.dart';
import 'manual_edit_screen.dart';

class DoctorAttendanceScreen extends StatefulWidget {
  const DoctorAttendanceScreen({super.key});

  @override
  State<DoctorAttendanceScreen> createState() => _DoctorAttendanceScreenState();
}

class _DoctorAttendanceScreenState extends State<DoctorAttendanceScreen> {
  final TextEditingController _searchController = TextEditingController();

  String selectedFilter = 'All';

  final List<Map<String, String>> students = [
    {'name': 'Sarah Johnson', 'id': 'CS-2021-001', 'status': 'Present'},
    {'name': 'Michael Chen', 'id': 'CS-2021-002', 'status': 'Present'},
    {'name': 'Emily Davis', 'id': 'CS-2021-003', 'status': 'Late'},
    {'name': 'James Wilson', 'id': 'CS-2021-004', 'status': 'Absent'},
    {'name': 'Olivia Brown', 'id': 'CS-2021-005', 'status': 'Present'},
    {'name': 'Daniel Garcia', 'id': 'CS-2021-006', 'status': 'Present'},
    {'name': 'Sophia Martinez', 'id': 'CS-2021-007', 'status': 'Late'},
    {'name': 'William Anderson', 'id': 'CS-2021-008', 'status': 'Present'},
    {'name': 'Isabella Taylor', 'id': 'CS-2021-009', 'status': 'Absent'},
    {'name': 'Ethan Thomas', 'id': 'CS-2021-010', 'status': 'Present'},
  ];

  List<Map<String, String>> get filteredStudents {
    final query = _searchController.text.trim().toLowerCase();

    return students.where((student) {
      final matchesSearch =
          student['name']!.toLowerCase().contains(query) ||
          student['id']!.toLowerCase().contains(query);

      final matchesFilter =
          selectedFilter == 'All' || student['status'] == selectedFilter;

      return matchesSearch && matchesFilter;
    }).toList();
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
        return const Color(0xFF6B7280);
    }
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
        return const Color(0xFFF3F4F6);
    }
  }

  Future<void> _openManualEdit(Map<String, String> student) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ManualEditScreen(
          studentName: student['name']!,
          studentId: student['id']!,
          currentStatus: student['status']!,
        ),
      ),
    );

    if (result != null && result is Map<String, dynamic>) {
      setState(() {
        student['status'] = result['status'] as String;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${student['name']} attendance updated successfully'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Widget _filterChip(String label) {
    final isSelected = selectedFilter == label;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedFilter = label;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF2563EB) : const Color(0xFFF3F4F6),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : const Color(0xFF374151),
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final displayedStudents = filteredStudents;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              color: const Color(0xFFF5F5F5),
              padding: const EdgeInsets.fromLTRB(16, 18, 16, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: const Icon(
                          Icons.arrow_back_ios_new,
                          size: 20,
                          color: Color(0xFF111827),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Attendance List',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF111827),
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'CS-401 • Today',
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFF6B7280),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _searchController,
                    onChanged: (_) {
                      setState(() {});
                    },
                    decoration: InputDecoration(
                      hintText: 'Search by name or ID...',
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: const Color(0xFFF9FAFB),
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
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _filterChip('All'),
                      const SizedBox(width: 8),
                      _filterChip('Present'),
                      const SizedBox(width: 8),
                      _filterChip('Absent'),
                      const SizedBox(width: 8),
                      _filterChip('Late'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(12, 0, 12, 16),
                itemCount: displayedStudents.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final student = displayedStudents[index];
                  final status = student['status']!;

                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 16,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFE5E7EB)),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                student['name']!,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF111827),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                student['id']!,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF6B7280),
                                ),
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
                              fontSize: 12,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        InkWell(
                          onTap: () => _openManualEdit(student),
                          borderRadius: BorderRadius.circular(20),
                          child: Container(
                            width: 34,
                            height: 34,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF9FAFB),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: const Color(0xFFE5E7EB),
                              ),
                            ),
                            child: const Icon(
                              Icons.edit_outlined,
                              size: 18,
                              color: Color(0xFF6B7280),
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
