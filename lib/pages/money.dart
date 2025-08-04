import 'package:flutter/material.dart';
import 'package:roomies/main.dart';
import 'package:roomies/pages/addrecipe.dart';
import 'package:flutter/src/material/dropdown.dart';

class Recipes extends StatefulWidget {
  const Recipes({super.key});

  @override
  State<Recipes> createState() => _RecipesState();
}

class Recipe{
  final String name;
  final int? timeMinutes;
  final List<String> ingredients;
  final List<int> tags;
  bool matchy;

  Recipe({
    required this.name,
    this.timeMinutes,
    required this.ingredients,
    required this.tags,
    required this.matchy
  });
}

//tags
//0 - main dish
//1 - breakfast
//2 - desert
//3 - take aways
//4 - HEALTHY
//5 - low budget

List<Recipe> recipies = [
    Recipe(
      name: 'Spaghetti',
      timeMinutes: 130,
      ingredients: ['Pasta', 'Tomato Sauce', 'Garlic'],
      tags: [0, 5],
      matchy: false
    ),
    Recipe(
      name: 'Pancakes',
      timeMinutes: 20,
      ingredients: ['Flour', 'Eggs', 'Eggs', 'Eggs', 'Milk', 'Eggs', 'Eggs', 'Eggs', 'Milk', 'Eggs', 'Eggs', 'Eggs', 'Milk', 'Eggs', 'Eggs', 'Eggs', 'Milk', 'Eggs', 'Eggs', 'Eggs', 'Milk', 'Eggs', 'Eggs', 'Eggs', 'Milk', 'Eggs', 'Eggs', 'Eggs', 'Milk'],
      tags: [1],
      matchy: false
    ),
  ];

class _RecipesState extends State<Recipes> {

  @override
  Widget build(BuildContext context) {
    int selectedValueSorting = 0;

    List<Image> foodImages = [
      Image.asset('assets/foodImg0.png'),
      Image.asset('assets/foodImg1.png'),
      Image.asset('assets/foodImg2.png'),
      Image.asset('assets/foodImg3.png'),
      Image.asset('assets/foodImg4.png'),
      Image.asset('assets/foodImg5.png'),
    ];

    final List<String> allTags = ['Main Dish', 'Breakfast', 'Desert', 'Take Away', 'Healthy', 'Low Budget'];
    final Set<String> selectedTags = {};

    String formatTime(int minutes) {
      final hours = minutes ~/ 60; // integer division
      final remainingMinutes = minutes % 60;

      if (hours > 0) {
        return '$hours h $remainingMinutes min';
      } else {
        return '$remainingMinutes min';
      }
    }

    void RecipesTags(){
      for(int recipeIndex = 0; recipeIndex < recipies.length; recipeIndex++){
        if(recipies[recipeIndex].tags.length==1){
          for(int selectedTagsIndex = 0; selectedTagsIndex < selectedTags.length; selectedTagsIndex++){
            if(recipies[recipeIndex].tags[0] == selectedTagsIndex){
              recipies[recipeIndex].matchy = true;
            }
          }
        }
        else{
          for(int selectedTagsIndex = 0; selectedTagsIndex < selectedTags.length; selectedTagsIndex++){
            for (var tag in recipies[recipeIndex].tags) {
              if (tag != selectedTags) {
                break; 
              }
            }
          }
        }
      }
    }

    void showMultiSelectDialog() async {
      final result = await showDialog<Set<String>>(
        context: context,
        builder: (BuildContext context) {
          final tempSelected = Set<String>.from(selectedTags);
          return StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
              return AlertDialog(
                title: Text('Select Tags'),
                content: SingleChildScrollView(
                  child: Column(
                    children: allTags.map((tag) {
                      return CheckboxListTile(
                        title: Text(tag),
                        value: tempSelected.contains(tag),
                        onChanged: (bool? checked) {
                          setState(() {
                            if (checked == true) {
                              tempSelected.add(tag);
                            } else {
                              tempSelected.remove(tag);
                            }
                          });
                        },
                      );
                    }).toList(),
                  ),
                ),
                actions: [
                  TextButton(
                    child: Text('Cancel'),
                    onPressed: () => Navigator.pop(context, selectedTags),
                  ),
                  TextButton(
                    child: Text('OK'),
                    onPressed: () => Navigator.pop(context, tempSelected),
                  ),
                ],
              );
            },
          );
        },
      );

      if (result != null) {
        setState(() {
          selectedTags
            ..clear()
            ..addAll(result);

            RecipesTags();
        });
        print('Received from dialog: $result');
      }
    }

    return Scaffold(
      body: SafeArea(
        child: Stack(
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
                    0.3, 
                    1.0,
                  ],
                ),
              ),
            ),

            Column(
              children: [
                //row of controls
                Row(
                  children: [
                    //clear button
                    ElevatedButton(
                      onPressed: (){
                        setState(() {
                          selectedTags.clear();
                        });
                      },
                      style: TextButton.styleFrom(
                        backgroundColor: Roomies.goldColor,
                        shape: CircleBorder(),
                      ), 
                      child: Text("X"),
                    ),

                    //sorting
                    Expanded(
                      child: Container(
                        margin: EdgeInsets.only(top: 10, bottom: 10, left: 10),                       
                        child: DropdownMenu<int>(
                          initialSelection: selectedValueSorting,
                          onSelected: (int? value){
                            setState(() {
                              selectedValueSorting = value!;
                              if(selectedValueSorting!=0){
                                if(selectedValueSorting==1){
                                  recipies.sort((a, b) => a.timeMinutes!.compareTo(b.timeMinutes!));
                                }
                                if(selectedValueSorting==2){
                                  recipies.sort((a, b) => a.ingredients.length.compareTo(b.ingredients.length));
                                }
                              }
                            });
                          },
                          dropdownMenuEntries: <DropdownMenuEntry<int>>[
                            DropdownMenuEntry(value: 1, label: "Time"),
                            DropdownMenuEntry(value: 2, label: "Ingredients number"),
                          ],
                          label: Text("Sort recipes by"),
                        ),
                      )
                    ),

                    //tags
                    Expanded(
                      child: Container(
                        margin: EdgeInsets.all(10),
                        child: InkWell(
                          onTap: showMultiSelectDialog,
                          child: InputDecorator(
                            decoration: InputDecoration(
                              labelText: 'Tags',
                              border: OutlineInputBorder(),
                            ),
                            child: Text(
                              selectedTags.isEmpty
                                  ? 'Select tags'
                                  : selectedTags.join(', '),
                              style: TextStyle(
                                color: selectedTags.isEmpty
                                    ? Colors.grey
                                    : Colors.black,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    
                  ],
                ),
                

                //THE ACTUAL SHIT
                if(selectedTags.isEmpty)
                  Expanded(
                    child: ListView.builder(
                      itemCount: recipies.length,
                      itemBuilder: (context, index){
                        final rItem = recipies[index];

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
                            child: Row(
                              children: [
                                Column(
                                  //photo or icon
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.all(10),
                                      child: Image(
                                        image: foodImages[rItem.tags[0]].image,
                                        width: 50,
                                        height: 50,
                                        fit: BoxFit.cover,
                                      ),
                                    )
                                  ],
                                ),
                                Expanded(
                                  child: Column(
                                    children: [
                                      Text(
                                        rItem.name,
                                        style: TextStyle(fontWeight: FontWeight.bold),
                                      ),
                                      Text(formatTime(rItem.timeMinutes!)),
                                      Text(
                                          rItem.ingredients.join(', '),
                                          softWrap: true,
                                        ),
                                    ],
                                  )
                                )
                                
                              ],
                            ),
                          ),
                        );
                      }
                    )
                  ),
                
                if(selectedTags.isNotEmpty)
                  Expanded(
                    child: ListView.builder(
                      itemCount: recipies.length,
                      itemBuilder: (context, index){
                        if(recipies[index].matchy == false){
                          return SizedBox.shrink();
                        }

                        final rItem = recipies[index];
                          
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
                            child: Row(
                              children: [
                                Column(
                                  //photo or icon
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.all(10),
                                      child: Image(
                                        image: foodImages[rItem.tags[0]].image,
                                        width: 50,
                                        height: 50,
                                        fit: BoxFit.cover,
                                      ),
                                    )
                                  ],
                                ),
                                Expanded(
                                  child: Column(
                                    children: [
                                      Text(
                                        rItem.name,
                                        style: TextStyle(fontWeight: FontWeight.bold),
                                      ),
                                      Text(formatTime(rItem.timeMinutes!)),
                                      Text(
                                          rItem.ingredients.join(', '),
                                          softWrap: true,
                                        ),
                                    ],
                                  )
                                )
                                
                              ],
                            ),
                          ),
                        );
                      }
                    )
                  ),
                //add more recipes button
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
                          MaterialPageRoute(builder: (context) => AddRecipe()),
                        );
                      }, 
                      child: Text("+")
                    ),
                    )
                  ]
                ),
                
              ],
            )
          ],
        )
      ),
    );
  }
}