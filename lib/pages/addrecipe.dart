import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:roomies/main.dart';
import 'package:roomies/pages/money.dart';
import 'package:flutter/services.dart';

class AddRecipe extends StatefulWidget {
  const AddRecipe({super.key});

  @override
  State<AddRecipe> createState() => _AddRecipeState();
}

class _AddRecipeState extends State<AddRecipe> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _timeHoursController = TextEditingController();
  final TextEditingController _timeMinutesController = TextEditingController();

  /*bool _isMainDish  = false;
  bool _isBreakfast = false;
  bool _isDesert    = false;
  bool _isTakeAway  = false;
  bool _isHealthy   = false;
  bool _isLowBudget = false;*/
  final List<bool> _isTags = [false, false, false, false, false, false];

  final List<TextEditingController> _controllers = [TextEditingController()];
  final List<FocusNode> _focusNodes = [FocusNode()];

  void _addNewField() {
    setState(() {
      _controllers.add(TextEditingController());
      _focusNodes.add(FocusNode());

      // Add a listener to check when user focuses on the last field
      _focusNodes.last.addListener(() {
        if (_focusNodes.last.hasFocus) {
          //_addNewField();
        }
      });
    });
  }

  void _assToList(){
    List<String> finalIngredients = [];
    List<int> finalTags = [];

    for(int i=0; i < _controllers.length; i++){
      final ingredientText = _controllers[i].text;
      finalIngredients.add(ingredientText);
        }

    for(int j=0; j < _isTags.length; j++){
      if(_isTags[j]==true){
        finalTags.add(j);
      }
    }
    
    final newRecipe = Recipe(
      name: _nameController.text,
      timeMinutes: int.tryParse(_timeHoursController.text)!*60+int.tryParse(_timeMinutesController.text)!,
      ingredients: finalIngredients,
      tags: finalTags,
      matchy: false
    );

    recipies.add(newRecipe);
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
            Form(
              key: _formKey,
              child: Expanded(
                child: Column(
                  children: [
                    //nume
                    Container(
                      margin: EdgeInsets.all(15),
                      child: TextFormField(
                        controller: _nameController,
                        decoration: InputDecoration(
                          labelText: "Name",
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please pick a name';
                          }
                          return null;
                        },
                      ),
                    ),

                    //timp
                    Container(
                      margin: EdgeInsets.all(15),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _timeHoursController,
                              keyboardType: TextInputType.number,
                              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                              decoration: InputDecoration(
                                labelText: "Time (Hours)",
                              ),
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: TextFormField(
                              controller: _timeMinutesController,
                              keyboardType: TextInputType.number,
                              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                              decoration: InputDecoration(
                                labelText: "Time (Minutes)",
                              ),
                            ),
                          )
                        ],
                      )
                    ),
                    
                    //list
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
                                labelText: 'Ingredient ${index + 1}',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8)
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ), 

                    //title for tags
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Ass tags"),
                      ],
                    ),

                    //tags
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Checkbox(
                                value: _isTags[0], 
                                onChanged: (bool? value) {
                                  setState(() {
                                    _isTags[0] = value!;
                                  });
                                },
                              ),
                              Text("Main dish")
                            ],
                          ),
                          Row(
                            children: [
                              Checkbox(
                                value: _isTags[1], 
                                onChanged: (bool? value) {
                                  setState(() {
                                    _isTags[1] = value!;
                                  });
                                },
                              ),
                              Text("Breakfast")
                            ],
                          ),
                          Row(
                            children: [
                              Checkbox(
                                value: _isTags[2], 
                                onChanged: (bool? value) {
                                  setState(() {
                                    _isTags[2] = value!;
                                  });
                                },
                              ),
                              Text("Desert")
                            ],
                          ),
                          Row(
                            children: [
                              Checkbox(
                                value: _isTags[3], 
                                onChanged: (bool? value) {
                                  setState(() {
                                    _isTags[3] = value!;
                                  });
                                },
                              ),
                              Text("Take Away")
                            ],
                          ),
                          Row(
                            children: [
                              Checkbox(
                                value: _isTags[4], 
                                onChanged: (bool? value) {
                                  setState(() {
                                    _isTags[4] = value!;
                                  });
                                },
                              ),
                              Text("Healthy")
                            ],
                          ),
                          Row(
                            children: [
                              Checkbox(
                                value: _isTags[5], 
                                onChanged: (bool? value) {
                                  setState(() {
                                    _isTags[5] = value!;
                                  });
                                },
                              ),
                              Text("Low Budget")
                            ],
                          ),
                          
                        ],
                      ),
                    ),

                    //button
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

                                _assToList();

                                Navigator.push (
                                  context, 
                                  MaterialPageRoute(builder: (context) => Roomies())
                                );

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
            )
          ],
        )
      ),
    );
  }
}