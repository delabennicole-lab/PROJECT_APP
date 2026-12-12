import 'dart:math' as math;

import 'package:flutter/material.dart';

const _cream = Color(0xFFF9F2DC);
const _sand = Color(0xFFF3E2BA);
const _terracottaSoft = Color(0xFFE8A856);
const _olive = Color(0xFFA5A868);
const _orange = Color(0xFFD97838);
const _amber = Color(0xFFEBB462);
const _espresso = Color(0xFF3A2212);
const _brown = Color(0xFF7A5C43);
const _muted = Color(0xFFC7B293);
const _card = Color(0xFFFFF9EA);

const _months = <String>[
  'January',
  'February',
  'March',
  'April',
  'May',
  'June',
  'July',
  'August',
  'September',
  'October',
  'November',
  'December',
];

const _shortMonths = <String>[
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

const _weekdays = <String>['Su', 'Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa'];

String _dateKey(DateTime date) => '${date.year}-${date.month}-${date.day}';

String _longDate(DateTime date) =>
    '${_months[date.month - 1]} ${date.day}, ${date.year}';

DateTime _dateOnly(DateTime date) =>
    DateTime(date.year, date.month, date.day);

class PlannerTask {
  const PlannerTask({
    required this.id,
    required this.title,
    this.time,
    this.isDone = false,
  });

  final String id;
  final String title;
  final String? time;
  final bool isDone;

  PlannerTask copyWith({bool? isDone}) => PlannerTask(
        id: id,
        title: title,
        time: time,
        isDone: isDone ?? this.isDone,
      );
}

void main() {
  runApp(const DaynestApp());
}

class DaynestApp extends StatefulWidget {
  const DaynestApp({super.key});

  @override
  State<DaynestApp> createState() => _DaynestAppState();
}

class _DaynestAppState extends State<DaynestApp> {
  bool _hasStarted = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daynest',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: _cream,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _orange,
          surface: _cream,
          primary: _orange,
          onPrimary: _cream,
          secondary: _olive,
          onSurface: _espresso,
        ),
        fontFamily: 'Arial',
        textTheme: const TextTheme(
          headlineSmall: TextStyle(
            color: _espresso,
            fontSize: 24,
            fontWeight: FontWeight.w700,
            height: 1.15,
            letterSpacing: -0.3,
          ),
          titleLarge: TextStyle(
            color: _espresso,
            fontSize: 20,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.2,
          ),
          titleMedium: TextStyle(
            color: _espresso,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
          bodyLarge: TextStyle(
            color: _espresso,
            fontSize: 15,
            fontWeight: FontWeight.w500,
            height: 1.4,
          ),
          bodyMedium: TextStyle(
            color: _brown,
            fontSize: 13,
            fontWeight: FontWeight.w500,
            height: 1.35,
          ),
          labelSmall: TextStyle(
            color: _brown,
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      home: AnimatedSwitcher(
        duration: const Duration(milliseconds: 450),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        child: _hasStarted
            ? const PlannerHome(key: ValueKey('planner'))
            : WelcomeScreen(
                key: const ValueKey('welcome'),
                onStart: () => setState(() => _hasStarted = true),
              ),
      ),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({required this.onStart, super.key});

  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _terracottaSoft,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(26, 18, 26, 18),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.wb_sunny_rounded, color: _espresso, size: 23),
                  const SizedBox(width: 8),
                  Text(
                    'daynest',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontSize: 27,
                          letterSpacing: -0.7,
                        ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                'A softer way to get things done.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: _espresso.withValues(alpha: 0.82),
                    ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: CustomPaint(
                  painter: WelcomeIllustrationPainter(),
                  child: const SizedBox.expand(),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Gather your ideas. Find your rhythm.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: _espresso,
                    ),
              ),
              const SizedBox(height: 18),
              _PrimaryButton(label: 'Start my day', onPressed: onStart),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  const _PrimaryButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: _cream,
          foregroundColor: _espresso,
          side: const BorderSide(color: _espresso, width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        child: Text(label),
      ),
    );
  }
}

class PlannerHome extends StatefulWidget {
  const PlannerHome({super.key});

  @override
  State<PlannerHome> createState() => _PlannerHomeState();
}

class _PlannerHomeState extends State<PlannerHome> {
  late DateTime _selectedDate;
  late DateTime _visibleMonth;
  int _selectedTab = 0;
  final Map<String, List<PlannerTask>> _tasksByDate = {};

  @override
  void initState() {
    super.initState();
    _selectedDate = _dateOnly(DateTime.now());
    _visibleMonth = DateTime(_selectedDate.year, _selectedDate.month);
    _tasksByDate[_dateKey(_selectedDate)] = _starterTasks();
  }

  List<PlannerTask> _starterTasks() => [
        const PlannerTask(
          id: 'water-plants',
          title: 'Water the little plants',
          time: '9:00 AM',
          isDone: true,
        ),
        const PlannerTask(
          id: 'read-book',
          title: 'Read 10 pages of a book',
          time: '10:30 AM',
        ),
        const PlannerTask(
          id: 'mindful-walk',
          title: 'Take a mindful walk',
          time: '1:00 PM',
        ),
        const PlannerTask(
          id: 'cozy-dinner',
          title: 'Plan a cozy dinner',
          time: '5:30 PM',
        ),
      ];

  List<PlannerTask> _tasksFor(DateTime date) =>
      _tasksByDate.putIfAbsent(_dateKey(date), _starterTasks);

  void _selectDate(DateTime date) {
    setState(() {
      _selectedDate = _dateOnly(date);
      _visibleMonth = DateTime(date.year, date.month);
    });
  }

  void _toggleTask(String id) {
    setState(() {
      final tasks = _tasksFor(_selectedDate);
      final index = tasks.indexWhere((task) => task.id == id);
      if (index != -1) {
        tasks[index] = tasks[index].copyWith(isDone: !tasks[index].isDone);
      }
    });
  }

  Future<void> _showAddTaskSheet() async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _NewTaskSheet(
        onAdd: (title) {
          setState(() {
            _tasksFor(_selectedDate).add(
              PlannerTask(
                id: 'custom-${DateTime.now().microsecondsSinceEpoch}',
                title: title,
              ),
            );
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _cream,
      body: SafeArea(
        bottom: false,
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          child: _selectedTab == 0
              ? _DailyView(
                  key: const ValueKey('daily-view'),
                  date: _selectedDate,
                  tasks: _tasksFor(_selectedDate),
                  onSelectDate: _selectDate,
                  onToggleTask: _toggleTask,
                  onAddTask: _showAddTaskSheet,
                  onOpenCalendar: () => setState(() => _selectedTab = 1),
                )
              : _CalendarView(
                  key: const ValueKey('calendar-view'),
                  selectedDate: _selectedDate,
                  visibleMonth: _visibleMonth,
                  tasks: _tasksFor(_selectedDate),
                  onSelectDate: _selectDate,
                  onChangeMonth: (offset) {
                    setState(() {
                      _visibleMonth = DateTime(
                        _visibleMonth.year,
                        _visibleMonth.month + offset,
                      );
                    });
                  },
                  onAddTask: _showAddTaskSheet,
                ),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        height: 70,
        backgroundColor: _cream,
        indicatorColor: _sand,
        selectedIndex: _selectedTab,
        onDestinationSelected: (index) {
          setState(() => _selectedTab = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.checklist_rounded),
            selectedIcon: Icon(Icons.checklist_rounded, color: _orange),
            label: 'My day',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_rounded),
            selectedIcon: Icon(Icons.calendar_month_rounded, color: _orange),
            label: 'Calendar',
          ),
        ],
      ),
    );
  }
}

class _DailyView extends StatelessWidget {
  const _DailyView({
    required this.date,
    required this.tasks,
    required this.onSelectDate,
    required this.onToggleTask,
    required this.onAddTask,
    required this.onOpenCalendar,
    super.key,
  });

  final DateTime date;
  final List<PlannerTask> tasks;
  final ValueChanged<DateTime> onSelectDate;
  final ValueChanged<String> onToggleTask;
  final VoidCallback onAddTask;
  final VoidCallback onOpenCalendar;

  @override
  Widget build(BuildContext context) {
    final completed = tasks.where((task) => task.isDone).length;
    return CustomScrollView(
      key: const PageStorageKey<String>('daily-scroll'),
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 28),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Today's tasks",
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 5),
                        Text(
                          _longDate(date),
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: _sand,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const Icon(
                      Icons.wb_sunny_rounded,
                      color: _orange,
                      size: 23,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _DateStrip(selectedDate: date, onSelectDate: onSelectDate),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'A little at a time',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  Text(
                    '$completed of ${tasks.length} done',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: _orange,
                          fontSize: 12,
                        ),
                  ),
                ],
              ),
              const SizedBox(height: 5),
              Text(
                completed == tasks.length && tasks.isNotEmpty
                    ? 'Look at you go. Your day is all yours!'
                    : 'Small steps make a lovely day.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 14),
              for (final task in tasks) ...[
                _TaskTile(
                  key: ValueKey('task-${task.id}'),
                  task: task,
                  onToggle: () => onToggleTask(task.id),
                ),
                const SizedBox(height: 10),
              ],
              const SizedBox(height: 4),
              OutlinedButton.icon(
                onPressed: onAddTask,
                icon: const Icon(Icons.add_rounded, size: 20),
                label: const Text('Add a little task'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: _espresso,
                  backgroundColor: const Color(0xFFF8F1DA),
                  side: const BorderSide(color: _espresso, width: 1.3),
                  minimumSize: const Size.fromHeight(48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  textStyle: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              _CozyFooter(
                allDone: completed == tasks.length && tasks.isNotEmpty,
                onOpenCalendar: onOpenCalendar,
              ),
            ]),
          ),
        ),
      ],
    );
  }
}

class _DateStrip extends StatelessWidget {
  const _DateStrip({
    required this.selectedDate,
    required this.onSelectDate,
  });

  final DateTime selectedDate;
  final ValueChanged<DateTime> onSelectDate;

  @override
  Widget build(BuildContext context) {
    final firstDate = selectedDate.subtract(const Duration(days: 2));
    return SizedBox(
      height: 77,
      child: Row(
        children: List.generate(6, (index) {
          final date = firstDate.add(Duration(days: index));
          final isSelected = _dateOnly(date) == _dateOnly(selectedDate);
          return Expanded(
            child: Padding(
              padding: EdgeInsets.only(right: index == 5 ? 0 : 7),
              child: Semantics(
                button: true,
                selected: isSelected,
                label: '${_weekdays[date.weekday % 7]} ${_longDate(date)}',
                child: Material(
                  color: isSelected ? _orange : const Color(0xFFE7D4A8),
                  borderRadius: BorderRadius.circular(10),
                  child: InkWell(
                    onTap: () => onSelectDate(date),
                    borderRadius: BorderRadius.circular(10),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 7),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            _shortMonths[date.month - 1],
                            style: TextStyle(
                              color: isSelected ? _cream : _espresso,
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 1),
                          Text(
                            '${date.day}',
                            style: TextStyle(
                              color: isSelected ? _cream : _espresso,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              height: 1.1,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            _weekdays[date.weekday % 7],
                            style: TextStyle(
                              color: isSelected ? _cream : _brown,
                              fontSize: 9,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _TaskTile extends StatefulWidget {
  const _TaskTile({required this.task, required this.onToggle, super.key});

  final PlannerTask task;
  final VoidCallback onToggle;

  @override
  State<_TaskTile> createState() => _TaskTileState();
}

class _TaskTileState extends State<_TaskTile>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 360),
    );
    _scale = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(begin: 0.88, end: 1.08)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 55,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.08, end: 1.0)
            .chain(CurveTween(curve: Curves.easeInOut)),
        weight: 45,
      ),
    ]).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final task = widget.task;
    return Material(
      color: _card,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        key: ValueKey('task-checkbox-${task.id}'),
        borderRadius: BorderRadius.circular(14),
        onTap: () {
          _controller.forward(from: 0);
          widget.onToggle();
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          child: Row(
            children: [
              AnimatedBuilder(
                animation: _scale,
                builder: (context, child) =>
                    Transform.scale(scale: _scale.value, child: child),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    color: task.isDone ? _orange : Colors.transparent,
                    border: Border.all(
                      color: task.isDone ? _orange : _espresso,
                      width: 1.5,
                    ),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: task.isDone
                      ? const Icon(Icons.check_rounded, size: 16, color: _cream)
                      : null,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AnimatedDefaultTextStyle(
                      duration: const Duration(milliseconds: 220),
                      style: TextStyle(
                        color: task.isDone ? _brown : _espresso,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        decoration: task.isDone
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                        decorationColor: _brown,
                        decorationThickness: 1.5,
                      ),
                      child: Text(task.title),
                    ),
                    if (task.time != null) ...[
                      const SizedBox(height: 3),
                      Text(
                        task.time!,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: _brown.withValues(alpha: 0.8),
                              fontWeight: FontWeight.w500,
                            ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 6),
              Icon(
                task.isDone ? Icons.wb_sunny_rounded : Icons.more_horiz_rounded,
                size: 18,
                color: task.isDone ? _amber : _muted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CozyFooter extends StatelessWidget {
  const _CozyFooter({
    required this.allDone,
    required this.onOpenCalendar,
  });

  final bool allDone;
  final VoidCallback onOpenCalendar;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: _sand,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onOpenCalendar,
        borderRadius: BorderRadius.circular(18),
        child: SizedBox(
          height: 116,
          child: Stack(
            children: [
              Positioned.fill(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: CustomPaint(
                    painter: CatLandscapePainter(),
                    child: const SizedBox.expand(),
                  ),
                ),
              ),
              Positioned(
                left: 16,
                top: 18,
                right: 104,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      allDone ? 'Purr-fectly done!' : 'A gentle reminder',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontSize: 14,
                          ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      allDone
                          ? 'You made room for what matters.'
                          : 'There is no rush. You are right on time.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: _espresso,
                            fontSize: 11,
                          ),
                    ),
                  ],
                ),
              ),
              Positioned(
                right: 12,
                top: 18,
                width: 92,
                height: 90,
                child: CustomPaint(painter: CatMascotPainter()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NewTaskSheet extends StatefulWidget {
  const _NewTaskSheet({required this.onAdd});

  final ValueChanged<String> onAdd;

  @override
  State<_NewTaskSheet> createState() => _NewTaskSheetState();
}

class _NewTaskSheetState extends State<_NewTaskSheet> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final title = _controller.text.trim();
    if (title.isEmpty) return;
    widget.onAdd(title);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: Container(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 28),
        decoration: const BoxDecoration(
          color: _cream,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 38,
                  height: 4,
                  decoration: BoxDecoration(
                    color: _muted,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 22),
              Text(
                'Add a little task',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 7),
              Text(
                'One small thing at a time is plenty.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 18),
              TextField(
                controller: _controller,
                autofocus: true,
                textCapitalization: TextCapitalization.sentences,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _submit(),
                decoration: InputDecoration(
                  hintText: 'What would you like to do?',
                  filled: true,
                  fillColor: _card,
                  hintStyle: const TextStyle(color: _muted),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 14,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: _muted),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: _muted),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: _orange, width: 1.5),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: FilledButton(
                  onPressed: _submit,
                  style: FilledButton.styleFrom(
                    backgroundColor: _orange,
                    foregroundColor: _cream,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  child: const Text('Add to my day'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

enum CalendarMode { week, month }

class _CalendarView extends StatefulWidget {
  const _CalendarView({
    required this.selectedDate,
    required this.visibleMonth,
    required this.tasks,
    required this.onSelectDate,
    required this.onChangeMonth,
    required this.onAddTask,
    super.key,
  });

  final DateTime selectedDate;
  final DateTime visibleMonth;
  final List<PlannerTask> tasks;
  final ValueChanged<DateTime> onSelectDate;
  final ValueChanged<int> onChangeMonth;
  final VoidCallback onAddTask;

  @override
  State<_CalendarView> createState() => _CalendarViewState();
}

class _CalendarViewState extends State<_CalendarView> {
  CalendarMode _mode = CalendarMode.month;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 14, 24, 13),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Your little plans',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ),
                  _ViewToggle(
                    mode: _mode,
                    onChanged: (mode) => setState(() => _mode = mode),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '${_months[widget.visibleMonth.month - 1]} ${widget.visibleMonth.year}',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  _MonthArrow(
                    icon: Icons.chevron_left_rounded,
                    onPressed: () => widget.onChangeMonth(-1),
                  ),
                  const SizedBox(width: 7),
                  _MonthArrow(
                    icon: Icons.chevron_right_rounded,
                    onPressed: () => widget.onChangeMonth(1),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: _weekdays
                    .map(
                      (day) => Expanded(
                        child: Center(
                          child: Text(
                            day,
                            style:
                                Theme.of(context).textTheme.labelSmall?.copyWith(
                                      color: _brown,
                                      fontSize: 10,
                                    ),
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ],
          ),
        ),
        Expanded(
          child: _CalendarGrid(
            selectedDate: widget.selectedDate,
            visibleMonth: widget.visibleMonth,
            mode: _mode,
            onSelectDate: widget.onSelectDate,
          ),
        ),
        _AgendaSheet(
          date: widget.selectedDate,
          tasks: widget.tasks,
          onAddTask: widget.onAddTask,
        ),
      ],
    );
  }
}

class _ViewToggle extends StatelessWidget {
  const _ViewToggle({required this.mode, required this.onChanged});

  final CalendarMode mode;
  final ValueChanged<CalendarMode> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: _sand,
        border: Border.all(color: _espresso, width: 1.2),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _ToggleOption(
            label: 'Week',
            selected: mode == CalendarMode.week,
            onTap: () => onChanged(CalendarMode.week),
          ),
          _ToggleOption(
            label: 'Month',
            selected: mode == CalendarMode.month,
            onTap: () => onChanged(CalendarMode.month),
          ),
        ],
      ),
    );
  }
}

class _ToggleOption extends StatelessWidget {
  const _ToggleOption({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? _cream : Colors.transparent,
          border: selected ? Border.all(color: _espresso, width: 1) : null,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: _espresso,
            fontSize: 11,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class _MonthArrow extends StatelessWidget {
  const _MonthArrow({required this.icon, required this.onPressed});

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 34,
      height: 34,
      child: IconButton(
        onPressed: onPressed,
        padding: EdgeInsets.zero,
        style: IconButton.styleFrom(
          backgroundColor: _card,
          foregroundColor: _espresso,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(11),
            side: const BorderSide(color: _muted, width: 0.8),
          ),
        ),
        icon: Icon(icon, size: 21),
      ),
    );
  }
}

class _CalendarGrid extends StatelessWidget {
  const _CalendarGrid({
    required this.selectedDate,
    required this.visibleMonth,
    required this.mode,
    required this.onSelectDate,
  });

  final DateTime selectedDate;
  final DateTime visibleMonth;
  final CalendarMode mode;
  final ValueChanged<DateTime> onSelectDate;

  @override
  Widget build(BuildContext context) {
    final start = mode == CalendarMode.month
        ? _monthGridStart(visibleMonth)
        : _dateOnly(selectedDate)
            .subtract(Duration(days: selectedDate.weekday % 7));
    final count = mode == CalendarMode.month ? 42 : 7;
    return Container(
      color: _sand.withValues(alpha: 0.42),
      padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 6),
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 7,
          childAspectRatio: 1.15,
        ),
        itemCount: count,
        itemBuilder: (context, index) {
          final date = start.add(Duration(days: index));
          final isSelected = _dateOnly(date) == _dateOnly(selectedDate);
          final isCurrentMonth = date.month == visibleMonth.month;
          final isToday = _dateOnly(date) == _dateOnly(DateTime.now());
          return Semantics(
            button: true,
            selected: isSelected,
            label: _longDate(date),
            child: GestureDetector(
              onTap: () => onSelectDate(date),
              child: Center(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: 35,
                  height: 35,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isSelected ? _orange : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                    border: isToday && !isSelected
                        ? Border.all(color: _orange, width: 1)
                        : null,
                  ),
                  child: Text(
                    '${date.day}',
                    style: TextStyle(
                      color: isSelected
                          ? _cream
                          : isCurrentMonth
                              ? _espresso
                              : _muted,
                      fontSize: 13,
                      fontWeight: isSelected || isToday
                          ? FontWeight.w700
                          : FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  DateTime _monthGridStart(DateTime month) {
    final firstOfMonth = DateTime(month.year, month.month);
    return firstOfMonth.subtract(Duration(days: firstOfMonth.weekday % 7));
  }
}

class _AgendaSheet extends StatelessWidget {
  const _AgendaSheet({
    required this.date,
    required this.tasks,
    required this.onAddTask,
  });

  final DateTime date;
  final List<PlannerTask> tasks;
  final VoidCallback onAddTask;

  @override
  Widget build(BuildContext context) {
    final upcoming = tasks.where((task) => !task.isDone).toList();
    return Container(
      constraints: const BoxConstraints(minHeight: 205, maxHeight: 250),
      decoration: const BoxDecoration(
        color: _cream,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        boxShadow: [
          BoxShadow(
            color: Color(0x1C3A2212),
            blurRadius: 13,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 13, 24, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 38,
                height: 4,
                decoration: BoxDecoration(
                  color: _muted,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Text(
                    _dateOnly(date) == _dateOnly(DateTime.now())
                        ? "Today's little plans"
                        : '${_weekdays[date.weekday % 7]} ${date.day} · little plans',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: _sand,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.event_note_rounded,
                    size: 19,
                    color: _orange,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (upcoming.isEmpty)
              Expanded(
                child: Center(
                  child: Text(
                    'Nothing on the list. Enjoy the breathing room.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              )
            else
              Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: upcoming.length > 3 ? 3 : upcoming.length,
                  itemBuilder: (context, index) {
                    final task = upcoming[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          Container(
                            width: 10,
                            height: 10,
                            decoration: BoxDecoration(
                              color: _amber,
                              border: Border.all(color: _espresso, width: 1.2),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              task.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(color: _espresso, fontSize: 12),
                            ),
                          ),
                          if (task.time != null) ...[
                            const SizedBox(width: 8),
                            Text(
                              task.time!,
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(fontSize: 10),
                            ),
                          ],
                        ],
                      ),
                    );
                  },
                ),
              ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: onAddTask,
                icon: const Icon(Icons.add_rounded, size: 17),
                label: const Text('Add to this day'),
                style: TextButton.styleFrom(
                  foregroundColor: _orange,
                  textStyle: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                  visualDensity: VisualDensity.compact,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class WelcomeIllustrationPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final outline = Paint()
      ..color = _espresso
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final distantHill = Path()
      ..moveTo(0, h * 0.72)
      ..quadraticBezierTo(w * 0.35, h * 0.54, w * 0.58, h * 0.72)
      ..quadraticBezierTo(w * 0.79, h * 0.88, w, h * 0.63)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(distantHill, Paint()..color = const Color(0xFFC5B47A));
    final nearHill = Path()
      ..moveTo(0, h * 0.83)
      ..quadraticBezierTo(w * 0.28, h * 0.68, w * 0.53, h * 0.83)
      ..quadraticBezierTo(w * 0.76, h * 0.97, w, h * 0.78)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(nearHill, Paint()..color = const Color(0xFFA5A868));

    _drawWindmill(canvas, w * 0.79, h * 0.28, w * 0.11, outline);
    _drawCloud(canvas, w * 0.15, h * 0.18, w * 0.13, outline);
    _drawCloud(canvas, w * 0.54, h * 0.12, w * 0.09, outline);

    final blocks = [
      (x: 0.16, y: 0.64, width: 0.22, height: 0.15, color: _olive, label: 'ideas'),
      (
        x: 0.39,
        y: 0.52,
        width: 0.22,
        height: 0.27,
        color: _amber,
        label: 'plan',
      ),
      (
        x: 0.62,
        y: 0.39,
        width: 0.22,
        height: 0.40,
        color: _orange,
        label: 'execution',
      ),
    ];
    for (final block in blocks) {
      final rect = RRect.fromRectAndRadius(
        Rect.fromLTWH(
          w * block.x,
          h * block.y,
          w * block.width,
          h * block.height,
        ),
        const Radius.circular(9),
      );
      canvas.drawRRect(rect, Paint()..color = block.color);
      canvas.drawRRect(rect, outline);
      _drawCenteredText(
        canvas,
        block.label,
        Offset(w * (block.x + block.width / 2), h * (block.y + block.height / 2)),
        fontSize: w * 0.033,
        color: _espresso,
        weight: FontWeight.w700,
      );
    }

    _drawLittlePlanner(canvas, w * 0.48, h * 0.52, w, h, outline);
    canvas.drawCircle(
      Offset(w * 0.12, h * 0.45),
      w * 0.025,
      Paint()..color = _amber,
    );
    canvas.drawCircle(
      Offset(w * 0.90, h * 0.48),
      w * 0.018,
      Paint()..color = _cream,
    );
  }

  void _drawLittlePlanner(
    Canvas canvas,
    double x,
    double y,
    double w,
    double h,
    Paint outline,
  ) {
    final head = Offset(x, y - h * 0.13);
    canvas.drawCircle(head, w * 0.043, Paint()..color = const Color(0xFFF3C99B));
    canvas.drawCircle(head, w * 0.043, outline);
    canvas.drawCircle(
      Offset(head.dx - w * 0.01, head.dy),
      1.4,
      Paint()..color = _espresso,
    );
    canvas.drawCircle(
      Offset(head.dx + w * 0.012, head.dy),
      1.4,
      Paint()..color = _espresso,
    );
    final body = Path()
      ..moveTo(x - w * 0.046, y - h * 0.075)
      ..quadraticBezierTo(x, y - h * 0.1, x + w * 0.041, y - h * 0.07)
      ..lineTo(x + w * 0.047, y + h * 0.015)
      ..lineTo(x - w * 0.044, y + h * 0.015)
      ..close();
    canvas.drawPath(body, Paint()..color = const Color(0xFFE5F0DC));
    canvas.drawPath(body, outline);
    canvas.drawLine(
      Offset(x - w * 0.01, y + h * 0.015),
      Offset(x - w * 0.045, y + h * 0.07),
      outline,
    );
    canvas.drawLine(
      Offset(x + w * 0.024, y + h * 0.015),
      Offset(x + w * 0.06, y + h * 0.07),
      outline,
    );
    canvas.drawLine(
      Offset(x - w * 0.035, y - h * 0.035),
      Offset(x - w * 0.09, y - h * 0.075),
      outline,
    );
    canvas.drawLine(
      Offset(x + w * 0.035, y - h * 0.04),
      Offset(x + w * 0.11, y - h * 0.13),
      outline,
    );

    final pencilStart = Offset(x + w * 0.10, y - h * 0.14);
    final pencilEnd = Offset(x + w * 0.25, y - h * 0.48);
    final pencil = Paint()
      ..color = _orange
      ..strokeWidth = w * 0.035
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(pencilStart, pencilEnd, pencil);
    canvas.drawLine(pencilStart, pencilEnd, outline);
    canvas.drawLine(
      Offset(pencilStart.dx - w * 0.014, pencilStart.dy + h * 0.006),
      Offset(pencilEnd.dx - w * 0.014, pencilEnd.dy + h * 0.006),
      Paint()
        ..color = _cream
        ..strokeWidth = w * 0.008
        ..strokeCap = StrokeCap.round,
    );
  }

  void _drawWindmill(Canvas canvas, double x, double y, double radius, Paint line) {
    canvas.drawLine(
      Offset(x, y),
      Offset(x, y + radius * 2.1),
      Paint()
        ..color = _cream
        ..strokeWidth = 5,
    );
    canvas.drawLine(
      Offset(x, y),
      Offset(x, y + radius * 2.1),
      line,
    );
    canvas.drawCircle(Offset(x, y), radius * 0.12, Paint()..color = _cream);
    for (var index = 0; index < 4; index++) {
      final angle = index * math.pi / 2;
      final end = Offset(
        x + radius * 0.9 * math.cos(angle),
        y + radius * 0.9 * math.sin(angle),
      );
      canvas.drawLine(Offset(x, y), end, line);
      final blade = Path()
        ..moveTo(x, y)
        ..lineTo(end.dx, end.dy)
        ..lineTo(
          x + radius * 0.28 * math.cos(angle + 0.4),
          y + radius * 0.28 * math.sin(angle + 0.4),
        )
        ..close();
      canvas.drawPath(
        blade,
        Paint()
          ..color = _cream
          ..style = PaintingStyle.fill,
      );
      canvas.drawPath(blade, line);
    }
    canvas.drawCircle(Offset(x, y), radius * 0.12, Paint()..color = _orange);
    canvas.drawCircle(Offset(x, y), radius * 0.12, line);
  }

  void _drawCloud(Canvas canvas, double x, double y, double radius, Paint line) {
    final path = Path()
      ..moveTo(x - radius, y + radius * 0.3)
      ..cubicTo(
        x - radius * 1.1,
        y - radius * 0.1,
        x - radius * 0.5,
        y - radius * 0.3,
        x - radius * 0.25,
        y - radius * 0.1,
      )
      ..cubicTo(
        x,
        y - radius * 0.8,
        x + radius * 0.7,
        y - radius * 0.6,
        x + radius * 0.65,
        y - radius * 0.05,
      )
      ..cubicTo(
        x + radius * 1.2,
        y - radius * 0.05,
        x + radius,
        y + radius * 0.4,
        x + radius * 0.6,
        y + radius * 0.35,
      )
      ..close();
    canvas.drawPath(path, Paint()..color = _cream.withValues(alpha: 0.72));
    canvas.drawPath(path, line);
  }

  void _drawCenteredText(
    Canvas canvas,
    String text,
    Offset center, {
    required double fontSize,
    required Color color,
    required FontWeight weight,
  }) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: color,
          fontSize: fontSize,
          fontWeight: weight,
          fontFamily: 'Arial',
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    painter.paint(
      canvas,
      Offset(center.dx - painter.width / 2, center.dy - painter.height / 2),
    );
  }

  @override
  bool shouldRepaint(covariant WelcomeIllustrationPainter oldDelegate) => false;
}

class CatLandscapePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final hill = Path()
      ..moveTo(0, h * 0.78)
      ..quadraticBezierTo(w * 0.36, h * 0.52, w * 0.67, h * 0.8)
      ..quadraticBezierTo(w * 0.83, h * 0.9, w, h * 0.64)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(hill, Paint()..color = _olive.withValues(alpha: 0.52));
    final fartherHill = Path()
      ..moveTo(0, h * 0.86)
      ..quadraticBezierTo(w * 0.4, h * 0.7, w * 0.7, h * 0.9)
      ..lineTo(w, h * 0.82)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(
      fartherHill,
      Paint()..color = _terracottaSoft.withValues(alpha: 0.5),
    );
    canvas.drawCircle(
      Offset(w * 0.85, h * 0.25),
      h * 0.11,
      Paint()..color = _amber.withValues(alpha: 0.72),
    );
  }

  @override
  bool shouldRepaint(covariant CatLandscapePainter oldDelegate) => false;
}

class CatMascotPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final outline = Paint()
      ..color = _espresso
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final fill = Paint()..color = const Color(0xFFD78A48);
    final body = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.2, h * 0.49, w * 0.62, h * 0.35),
      Radius.circular(w * 0.22),
    );
    canvas.drawRRect(body, fill);
    canvas.drawRRect(body, outline);
    final head = Rect.fromLTWH(w * 0.28, h * 0.12, w * 0.49, h * 0.48);
    final headPath = Path()
      ..moveTo(head.left, head.top + h * 0.09)
      ..lineTo(head.left + w * 0.02, head.top - h * 0.08)
      ..lineTo(head.left + w * 0.18, head.top + h * 0.03)
      ..quadraticBezierTo(
        head.center.dx,
        head.top - h * 0.01,
        head.right - w * 0.18,
        head.top + h * 0.03,
      )
      ..lineTo(head.right - w * 0.02, head.top - h * 0.08)
      ..lineTo(head.right, head.top + h * 0.12)
      ..lineTo(head.right - w * 0.02, head.bottom - h * 0.04)
      ..quadraticBezierTo(
        head.center.dx,
        head.bottom + h * 0.04,
        head.left + w * 0.02,
        head.bottom - h * 0.04,
      )
      ..close();
    canvas.drawPath(headPath, fill);
    canvas.drawPath(headPath, outline);
    canvas.drawLine(
      Offset(w * 0.3, h * 0.53),
      Offset(w * 0.13, h * 0.39),
      outline,
    );
    canvas.drawLine(
      Offset(w * 0.13, h * 0.39),
      Offset(w * 0.11, h * 0.29),
      outline,
    );
    canvas.drawCircle(
      Offset(w * 0.43, h * 0.38),
      1.8,
      Paint()..color = _espresso,
    );
    canvas.drawCircle(
      Offset(w * 0.62, h * 0.38),
      1.8,
      Paint()..color = _espresso,
    );
    final nose = Path()
      ..moveTo(w * 0.50, h * 0.43)
      ..lineTo(w * 0.55, h * 0.43)
      ..lineTo(w * 0.525, h * 0.46)
      ..close();
    canvas.drawPath(nose, Paint()..color = _espresso);
    canvas.drawArc(
      Rect.fromLTWH(w * 0.48, h * 0.45, w * 0.09, h * 0.07),
      0.1,
      2.4,
      false,
      outline,
    );
    canvas.drawLine(
      Offset(w * 0.26, h * 0.88),
      Offset(w * 0.26, h * 0.97),
      outline,
    );
    canvas.drawLine(
      Offset(w * 0.72, h * 0.87),
      Offset(w * 0.72, h * 0.97),
      outline,
    );
    canvas.drawCircle(
      Offset(w * 0.35, h * 0.44),
      3,
      Paint()..color = const Color(0xFFEDB49A),
    );
    canvas.drawCircle(
      Offset(w * 0.66, h * 0.44),
      3,
      Paint()..color = const Color(0xFFEDB49A),
    );
  }

  @override
  bool shouldRepaint(covariant CatMascotPainter oldDelegate) => false;
}

