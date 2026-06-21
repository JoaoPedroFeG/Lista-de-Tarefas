import 'package:flutter/material.dart';
import '../main.dart';
import '../storage.dart';
import 'tela_tarefas.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime _displayedMonth =
      DateTime(DateTime.now().year, DateTime.now().month);
  DateTime _selectedDay = DateTime.now();

  void _changeMonth(int offset) {
    setState(() {
      _displayedMonth =
          DateTime(_displayedMonth.year, _displayedMonth.month + offset);
    });
  }

  List<DateTime?> _buildMonthDays() {
    final firstDay =
        DateTime(_displayedMonth.year, _displayedMonth.month, 1);
    final daysInMonth =
        DateTime(_displayedMonth.year, _displayedMonth.month + 1, 0).day;
    final leadingEmpty = firstDay.weekday % 7;
    final List<DateTime?> days =
        List.filled(leadingEmpty, null, growable: true);
    for (int i = 1; i <= daysInMonth; i++) {
      days.add(DateTime(_displayedMonth.year, _displayedMonth.month, i));
    }
    return days;
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  static const _weekDays = ['D', 'S', 'T', 'Q', 'Q', 'S', 'S'];
  static const _months = [
    'JAN', 'FEV', 'MAR', 'ABR', 'MAI', 'JUN',
    'JUL', 'AGO', 'SET', 'OUT', 'NOV', 'DEZ'
  ];

  @override
  Widget build(BuildContext context) {
    final user = AppRepository.instance.loggedUser;
    final days = _buildMonthDays();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 36),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user?.name.toUpperCase() ?? 'USUÁRIO',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          color: AppColors.textPrimary,
                          letterSpacing: 2,
                        ),
                      ),
                      if (user?.ra.isNotEmpty == true)
                        Text(
                          'RA ${user!.ra}',
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 12,
                            letterSpacing: 1,
                          ),
                        ),
                    ],
                  ),
                  Container(
                    width: 8,
                    height: 8,
                    color: AppColors.orange,
                  ),
                ],
              ),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => _changeMonth(-1),
                    child: const Icon(Icons.chevron_left,
                        color: AppColors.orange),
                  ),
                  Text(
                    '${_months[_displayedMonth.month - 1]} ${_displayedMonth.year}',
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 3,
                      fontSize: 14,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => _changeMonth(1),
                    child: const Icon(Icons.chevron_right,
                        color: AppColors.orange),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Divider(color: AppColors.divider, height: 1),
              const SizedBox(height: 16),
              Row(
                children: _weekDays
                    .map((d) => Expanded(
                          child: Center(
                            child: Text(d,
                                style: const TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 11,
                                  letterSpacing: 1,
                                  fontWeight: FontWeight.w600,
                                )),
                          ),
                        ))
                    .toList(),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: GridView.builder(
                  itemCount: days.length,
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 7,
                    mainAxisSpacing: 4,
                    crossAxisSpacing: 4,
                  ),
                  itemBuilder: (context, index) {
                    final day = days[index];
                    if (day == null) return const SizedBox.shrink();
                    final isSelected = _isSameDay(day, _selectedDay);
                    final isToday = _isSameDay(day, DateTime.now());
                    final hasTasks = AppRepository.instance
                        .tasksForDate(day)
                        .isNotEmpty;

                    return GestureDetector(
                      onTap: () => setState(() => _selectedDay = day),
                      child: Container(
                        color: isSelected
                            ? AppColors.orange
                            : (isToday
                                ? AppColors.surface
                                : Colors.transparent),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Text(
                              '${day.day}',
                              style: TextStyle(
                                color: isSelected
                                    ? Colors.black
                                    : AppColors.textPrimary,
                                fontWeight: isSelected
                                    ? FontWeight.w900
                                    : FontWeight.normal,
                                fontSize: 13,
                              ),
                            ),
                            if (hasTasks && !isSelected)
                              const Positioned(
                                bottom: 4,
                                child: CircleAvatar(
                                  radius: 2,
                                  backgroundColor: AppColors.orange,
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              Divider(color: AppColors.divider, height: 1),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => TaskListScreen(date: _selectedDay),
                    ),
                  ).then((_) => setState(() {}));
                },
                child: Container(
                  width: double.infinity,
                  height: 52,
                  color: AppColors.orange,
                  alignment: Alignment.center,
                  child: const Text(
                    'VER TAREFAS',
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 3,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
