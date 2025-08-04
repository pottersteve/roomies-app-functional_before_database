import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:roomies/main.dart';
import 'package:roomies/pages/addevents.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:toggle_switch/toggle_switch.dart';

class Calendar extends StatefulWidget {
  const Calendar({super.key});

  @override
  State<Calendar> createState() => _CalendarState();
}

class Event {
  final String title;
  final String? description;
  final DateTime startTime;
  final DateTime? endTime;
  final String? location;
  final bool personal;
  final int importance;

  Event({
    required this.title,
    this.description,
    required this.startTime,
    this.endTime,
    this.location,
    required this.personal,
    required this.importance,
  });

  @override
  String toString() => title; // Optional: used for printing/debugging
}

Map<DateTime, List<Event>> events = {
    DateTime.utc(2025, 7, 11): [
      Event(
        title: 'chore0', 
        description: 'description', 
        startTime: DateTime.utc(2025, 7, 11, 10), 
        endTime: DateTime.utc(2025, 7, 11, 11), 
        location: 'location',
        personal: true,
        importance: 0
      )
    ],
    DateTime.utc(2025, 7, 13): [
      Event(
        title: 'chore1', 
        description: 'description', 
        startTime: DateTime.utc(2025, 7, 11, 10, 30), 
        endTime: DateTime.utc(2025, 7, 11, 11), 
        location: 'location',
        personal: false,
        importance: 1
      ),
      Event(
        title: 'chore2', 
        description: 'description', 
        startTime: DateTime.utc(2025, 7, 11, 9), 
        endTime: DateTime.utc(2025, 7, 11, 11), 
        location: 'location',
        personal: false,
        importance: 2
      ),
      Event(
        title: 'chore3', 
        description: 'description', 
        startTime: DateTime.utc(2025, 7, 11, 13), 
        endTime: DateTime.utc(2025, 7, 11, 11), 
        location: 'location',
        personal: true,
        importance: 0
      ),
      Event(
        title: 'chore3', 
        description: 'description', 
        startTime: DateTime.utc(2025, 7, 11, 13), 
        endTime: DateTime.utc(2025, 7, 11, 11), 
        location: 'location',
        personal: true,
        importance: 0
      ),
      Event(
        title: 'chore3', 
        description: 'description', 
        startTime: DateTime.utc(2025, 7, 11, 13), 
        endTime: DateTime.utc(2025, 7, 11, 11), 
        location: 'location',
        personal: true,
        importance: 0
      ),
      Event(
        title: 'chore3', 
        description: 'description', 
        startTime: DateTime.utc(2025, 7, 11, 13), 
        endTime: DateTime.utc(2025, 7, 11, 11), 
        location: 'location',
        personal: true,
        importance: 0
      )
    ],
  };

class _CalendarState extends State<Calendar> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  int selectedIndex = 0; // 0 for 'all', 1 for 'mine'
  bool get personalTask => selectedIndex == 1;


  List<Event> _getEventsForDay(DateTime day) {
    return events[DateTime.utc(day.year, day.month, day.day)] ?? [];
  }
  
  @override
  void initState(){
    super.initState();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final events = _selectedDay != null ? _getEventsForDay(_selectedDay!) : [];
    events.sort((a, b) => a.startTime.hour.compareTo(b.startTime.hour));
    
    
    return Scaffold(
      
      
      body: SafeArea(
        
        child:Stack(
        children: [

        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.fromARGB(255, 254, 247, 255),
                Roomies.goldColor,
              ],
              stops: [
                0.3, // stop the first color at 30% height
                1.0, // second color starts here and goes to the bottom
              ],
            ),
          ),
        ),

        Column(
          
            children: [
            
              TableCalendar(
                firstDay: DateTime.utc(2025, 1, 1),
                lastDay: DateTime.utc(2030, 12, 31),
                startingDayOfWeek: StartingDayOfWeek.monday,
                focusedDay: _focusedDay,
                selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                onDaySelected: (selectedDay, focusedDay) {
                  setState(() {
                    _selectedDay = selectedDay;
                    _focusedDay = focusedDay;
                  });
                },

                eventLoader: _getEventsForDay,

                calendarStyle: CalendarStyle(
                  selectedDecoration: BoxDecoration(
                    color: Roomies.goldColor,
                    shape: BoxShape.circle,
                  ),
                  todayDecoration: BoxDecoration(
                    color: Roomies.darkColor,
                    shape: BoxShape.circle,
                  ),
                ),

                calendarBuilders: CalendarBuilders(
                  singleMarkerBuilder: (context, day, event) {
                    if (events.isEmpty) return null;

                    return Positioned(
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: Roomies.darkColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 16),

              const SizedBox(height: 8),

              Padding(
                padding: EdgeInsets.all(10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ToggleSwitch(
                      initialLabelIndex: selectedIndex,
                      totalSwitches: 3,
                      labels: ['ours', 'mine', 'all'],
                      activeBgColor: [Roomies.purpleDefaultDartColor],
                      minHeight: 30,
                      onToggle: (index) {
                        setState(() {
                          selectedIndex = index ?? 2;
                        });                      
                      },
                    ),

                    ElevatedButton(
                      style: TextButton.styleFrom(
                        backgroundColor: Roomies.goldColor,
                        shape: CircleBorder(),
                      ),
                      onPressed: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => AddEvents()),
                        );
                      }, 
                      child: Text("+")
                    )
                  ]
                ),
              ),

              Expanded(
                child:
                ListView.builder(
                  itemCount: events.length,
                  itemBuilder: (context, index){
                    final e = events[index];

                    if (selectedIndex == 0 && e.personal != false) {
                      return SizedBox.shrink();
                    }

                    if (selectedIndex == 1 && e.personal != true) {
                      return SizedBox.shrink();
                    }

                    return TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0, end: 1),
                      duration: Duration(milliseconds: 400),
                      curve: Curves.easeOut,
                      builder: (context, value, child) {
                        return Opacity(
                          opacity: value,
                          child: Transform.translate(
                            offset: Offset(0, (1 - value) * 20), // slide up from 20 px below
                            child: child,
                          ),
                        );
                      },
                      child: Card(
                        color: Roomies.bgColor,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          
                          children: [
                            
                            Text(
                              e.title,
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Roomies.darkColor),                           
                            ),
                            SizedBox(height: 4),
                            if(e.description != null)
                              Text(e.description),
                            SizedBox(height: 4),
                            if(e.location != null)
                              Text('Location: ${e.location}'),
                            Text('Time: ${e.startTime.hour}:${e.startTime.minute.toString().padLeft(2, '0')}'),
                          ],
                        ),
                      )
                    );
                  } 
                ),
              ),
              

              if (events.isEmpty && _selectedDay != null)
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text('No events for this day'),
                ),
            ]
          ),
        
        ]
        ),
      )
    );
  }
}