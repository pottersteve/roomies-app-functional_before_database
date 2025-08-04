import 'package:flutter/material.dart';
import 'package:flutter/src/material/dropdown.dart';
import 'package:toggle_switch/toggle_switch.dart';
import 'package:roomies/main.dart';
import 'package:roomies/pages/grocery.dart';

class AddStuffToSpendMoneyOn extends StatefulWidget {
  const AddStuffToSpendMoneyOn({super.key});

  @override
  State<AddStuffToSpendMoneyOn> createState() => _AddStuffToSpendMoneyOnState();
}

class _AddStuffToSpendMoneyOnState extends State<AddStuffToSpendMoneyOn> {
  final _formKey = GlobalKey<FormState>();

  String dropdownValue = "Category";
  int? selectedIndex;

  final List<TextEditingController> _controllers = [TextEditingController()];
  final List<FocusNode> _focusNodes = [FocusNode()];

  void _addNewField() {
    setState(() {
      _controllers.add(TextEditingController());
      _focusNodes.add(FocusNode());

      // Add a listener to check when user focuses on the last field
      _focusNodes.last.addListener(() {
        if (_focusNodes.last.hasFocus) {
          _addNewField();
        }
      });
    });
  }

  void _addToList(){
    if(type==0){
      final key = groceries.keys.toList()[selectedIndex!]; // Get the correct key from the index

      for (int i=0; i < _controllers.length - 1; i++) {
        final text = _controllers[i].text.trim();
        if (text.isNotEmpty) {
          groceries[key]!.add(text);
        }
      }
    }

    if(type==1){
      final key = groceries_household.keys.toList()[selectedIndex!]; // Get the correct key from the index

      for (int i=0; i < _controllers.length - 1; i++) {
        final text = _controllers[i].text.trim();
        if (text.isNotEmpty) {
          groceries_household[key]!.add(text);
        }
      }
    }
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Roomies.bgColor,
      appBar: AppBar(
        backgroundColor: Roomies.bgColor,
        title: Text("add stuff"),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Container(

              margin: EdgeInsets.all(15),
              child: ToggleSwitch(
                initialLabelIndex: type,
                totalSwitches: 2,
                labels: ['My list', 'Household list'],
                activeBgColor: [Roomies.purpleDefaultDartColor],
                minWidth: 300,
                onToggle: (index) {
                  setState(() {
                    type = index ?? 1;
                    dropdownValue = "Category";
                  });                      
                },
              ),
            ),

            if(type==0)
              Container( 
                margin: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Roomies.goldColor,
                  border: Border.all(color: Roomies.darkColor),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: DropdownButton<String>(
                  dropdownColor: Roomies.bgColor,
                  value: groceries.containsKey(dropdownValue) ? dropdownValue : null,
                  hint: Padding(
                    padding: EdgeInsets.all(10),
                    child: Text("Category", style: TextStyle(color: Roomies.bgColor),),
                  ), 
                  underline: SizedBox(),
                  isExpanded: true, 
                  onChanged: (String? value){
                    setState(() {
                      dropdownValue = value!;
                      selectedIndex = groceries.keys.toList().indexOf(value);
                    });
                  },
                  items: groceries.entries.map((entry) {
                    return DropdownMenuItem<String>(
                      value: entry.key,
                      child: Text(entry.key),
                    );
                  }).toList(),
                ),
              ),
            if(type==1)
              Container( 
                margin: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Roomies.goldColor,
                  border: Border.all(color: Roomies.darkColor),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: DropdownButton<String>(
                  dropdownColor: Roomies.bgColor,
                  value: groceries_household.containsKey(dropdownValue) ? dropdownValue : null,
                  hint: Padding(
                    padding: EdgeInsets.all(10),
                    child: Text("Household Category", style: TextStyle(color: Roomies.bgColor),),
                  ), 
                  underline: SizedBox(),
                  isExpanded: true, 
                  onChanged: (String? value){
                    setState(() {
                      dropdownValue = value!;
                      selectedIndex = groceries.keys.toList().indexOf(value);
                    });
                  },
                  items: groceries_household.entries.map((entry) {
                    return DropdownMenuItem<String>(
                      value: entry.key,
                      child: Text(entry.key),
                    );
                  }).toList(),
                ),
              ),

            //items
            if(dropdownValue!="Category")
              Expanded(
                child: 
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      Expanded(
                        child: ListView.builder(
                          itemCount: _controllers.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: EdgeInsets.all(20),
                              child: TextFormField(
                                controller: _controllers[index],
                                focusNode: _focusNodes[index],
                                onTap: () {
                                  if (index == _controllers.length - 1) {
                                    _addNewField();
                                  }
                                },
                                decoration: InputDecoration(
                                  labelText: 'Item ${index + 1}',
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8)
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),    
                    ],
                  )
                )
              ),

            if(dropdownValue!="Category")
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsets.all(30),
                    child: ElevatedButton(
                    
                    style: TextButton.styleFrom(
                      backgroundColor: Roomies.goldColor,
                    ),
                    onPressed: (){
                      if(_formKey.currentState!.validate()){
                        _addToList();
                        Navigator.push(context, MaterialPageRoute(builder: (context) => Roomies()));
                      }
                    }, 
                    child: Text("Add")
                  ),
                  )
                ]
              ),
            
          ],
        ) 
      )
    );
  }
}