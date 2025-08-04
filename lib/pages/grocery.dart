import 'package:flutter/material.dart';
import 'package:roomies/main.dart';
import 'package:roomies/pages/addstufftospendmoneyon.dart';
import 'package:toggle_switch/toggle_switch.dart';


class Grocery extends StatefulWidget {
  const Grocery({super.key});

  @override
  State<Grocery> createState() => _GroceryState();
}

int type = 0;
Map<String, List<String>> groceries = {
  "Food": [
    "mancare0",
    "mancare1"
  ],
  "Clothes": [
    "feiri"
  ],
  "Other" : [
    "OTHER"
  ]
};

Map<String, List<String>> groceries_household = {
  "Food": [
    "mancare0",
  ],
  "Cleaning supplies": [
    "feiri"
  ],
  "Other" : [
    "OTHER"
  ]
};

class _GroceryState extends State<Grocery> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Roomies.bgColor,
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
                  });                      
                },
              ),
            ),

            if(type==0)
              Expanded(
                child: ListView(
                  children: groceries.entries.map((entry) {
                    final category = entry.key;
                    final items = entry.value;

                    return ExpansionTile(
                      title: Text(category),
                      trailing: IconButton(onPressed: (){}, icon: Icon(Icons.close)),
                      children: items.map((item) {
                        return ListTile(
                          title: Text(item),
                          trailing: IconButton(
                            icon: Icon(Icons.delete_sweep),
                            iconSize: 16,
                            onPressed: () {
                              setState(() {
                                groceries.remove(item);
                                items.remove(item);
                                print("removed");
                              });
                            },
                          ),
                        );
                      }).toList(),
                    );
                  }).toList(),
                ), 
              ),
            if(type==1)
              Expanded(
                child: ListView(
                  children: groceries_household.entries.map((entry) {
                    final category = entry.key;
                    final items = entry.value;

                    return ExpansionTile(
                      title: Text(category),
                      trailing: IconButton(onPressed: (){}, icon: Icon(Icons.close)),
                      children: items.map((item) {
                        return ListTile(
                          title: Text(item),
                          trailing: IconButton(
                            icon: Icon(Icons.delete_sweep),
                            iconSize: 16,
                            onPressed: () {
                              setState(() {
                                groceries_household.remove(item);
                                items.remove(item);
                                print("removed");
                              });
                            },
                          ),
                        );
                      }).toList(),
                    );
                  }).toList(),
                ), 
              ),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Padding(
                  padding: EdgeInsets.all(30),
                  child: ElevatedButton(
                  
                  style: TextButton.styleFrom(
                    backgroundColor: Roomies.goldColor,
                    shape: CircleBorder(),
                  ),
                  onPressed: (){
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => AddStuffToSpendMoneyOn()),
                    );
                  }, 
                  child: Text("+")
                ),
                )
                
              ]
            ),
          ],
        )
      ),
    );
  }
}