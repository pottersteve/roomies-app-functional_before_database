import 'package:flutter/material.dart';
import 'package:roomies/main.dart';
import 'package:roomies/pages/calendar.dart';
import 'package:toggle_switch/toggle_switch.dart';



class AddEvents extends StatefulWidget {
  const AddEvents({super.key});

  @override
  State<AddEvents> createState() => _AddEventsState();
}

class _AddEventsState extends State<AddEvents> {
  //variables
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  DateTime? _selectedDate;
  TimeOfDay? _startTime;
  TimeOfDay? _endTime;
  int _selectedIndexPersonalTask = 0;
  int _selectedIndexImportance = 0;


  //dispose controlesrs
  @override
  void dispose() {
    _dateController.dispose();
    _titleController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    super.dispose();
  }


  //data picker
  Future<void> _pickDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(2025),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
        _dateController.text = "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
      });
    }
  }


  //hour picker
  Future<void> _pickStartTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _startTime ?? TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() => _startTime = picked);
    }
  }

  Future<void> _pickEndTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _endTime ?? TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() => _endTime = picked);
    }
  }


  //adding input to events list!!!!!!!!!!!!!!!!!!!!!!
  void _addEvent(){
    final date = DateTime.utc(_selectedDate!.year, _selectedDate!.month, _selectedDate!.day);
    final newEvent = Event(
      title: _titleController.text,
      description: _descriptionController.text,
      startTime: DateTime.utc(_selectedDate!.year, _selectedDate!.month, _selectedDate!.day, _startTime!.hour, _startTime!.minute),
      endTime: DateTime.utc(_selectedDate!.year, _selectedDate!.month, _selectedDate!.day, _endTime!.hour, _endTime!.minute),
      location: _locationController.text,
      personal: !(_selectedIndexPersonalTask== 0 ? false : true),
      importance: _selectedIndexImportance,
    );

    // If the key already exists, add to the existing list; otherwise, create a new list
    if (events.containsKey(date)) {
      events[date]!.add(newEvent);
    } else {
      events[date] = [newEvent];
    }
  }


  //the actual app
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Roomies.bgColor,
      appBar: AppBar(
        title: Text("add more misery"),
        backgroundColor: Roomies.bgColor,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  //DATE
                  Container(
                    margin: EdgeInsets.all(15),
                    child: TextFormField(
                      controller: _dateController,
                      readOnly: true,
                      decoration: InputDecoration(
                        labelText: "Select Date",
                        suffixIcon: Icon(Icons.calendar_today),
                      ),
                      onTap: () => _pickDate(context),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please pick a date';
                        }
                        return null;
                      },
                    ),
                  ),
                  

                  //title
                  Container(
                    margin: EdgeInsets.all(15),
                    child: TextFormField(
                      controller: _titleController,
                      decoration: const InputDecoration(
                        labelText: 'Title',
                        suffixIcon: Icon(Icons.bookmark),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please pick a title';
                        }
                        return null;
                      },
                    ),
                  ),
                  
                  //description (opt)
                  Container(
                    margin: EdgeInsets.all(15),
                    child: TextFormField(
                      controller: _descriptionController,
                      decoration: const InputDecoration(
                        labelText: 'Description (optional)',
                        suffixIcon: Icon(Icons.notes),
                      ),
                    ),
                  ),

                  //HOUR start
                  ListTile(
                    title: Text(
                      "Start Time: ${_startTime != null ? _startTime!.format(context) : 'Select'}",
                    ),
                    trailing: Icon(Icons.access_time),
                    onTap: _pickStartTime,
                  ),

                  //HOUR end (opt)
                  ListTile(
                    title: Text(
                      "End Time (optional): ${_endTime != null ? _endTime!.format(context) : 'Select'}",
                    ),
                    trailing: Icon(Icons.access_time),
                    onTap: _pickEndTime,
                  ),

                  //location (opt)
                  Container(
                    margin: EdgeInsets.all(15),
                    child: TextFormField(
                      controller: _locationController,
                      decoration: const InputDecoration(
                        labelText: 'Location (optional)',
                        suffixIcon: Icon(Icons.location_city),
                      ),
                    ),
                  ),

                  //private or not
                  Container(
                    margin: EdgeInsets.all(15),
                    child: ToggleSwitch(
                      initialLabelIndex: _selectedIndexPersonalTask,
                      totalSwitches: 2,
                      labels: ['personal', 'together'],
                      activeBgColor: [Colors.orange],
                      minWidth: 300,
                      onToggle: (index) {
                        setState(() {
                          _selectedIndexPersonalTask = index ?? 1;
                        });                      
                      },
                    ),
                  ),
                  
                  //importance (0 - not, 1 - mid, 2 - imp)
                  Container(
                    margin: EdgeInsets.all(15),
                    child: ToggleSwitch(
                      initialLabelIndex: _selectedIndexImportance,
                      totalSwitches: 3,
                      labels: ['Can do it later', 'Mid', 'IMPORTANT'],
                      activeBgColor: [Colors.orange],
                      minWidth: 300,
                      onToggle: (index) {
                        setState(() {
                          _selectedIndexImportance = index ?? 2;
                        });                      
                      },
                    ),
                  ),
                  
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      FilledButton(
                        onPressed: (){
                          if (_formKey.currentState!.validate()) {
                            _addEvent();
                            Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => Roomies()),
                          );
                          }
                        }, 
                        child: Text("sure?")
                      )
                    ],
                  )
                  
                  
                  
                ],
              ) 
            )
          ],
        )
      )
    );
  }
}