import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:todo_app_ajijulhoque/data/models/todo_model.dart';
import 'package:todo_app_ajijulhoque/data/respository/store_repository.dart';
import 'package:todo_app_ajijulhoque/presentation/widgets/my_snackbar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  var collection = FirebaseFirestore.instance.collection("todo-elements");
  

  TextEditingController titleTeController = TextEditingController();
  TextEditingController descriptionTeController = TextEditingController();
  GlobalKey<FormState> _globalKey = GlobalKey<FormState>();

  final StoreRepository repository = StoreRepository();

  List<Map<String, dynamic>> todoList = [];
  bool isLoaded = false;

  incrementCounder() async {
    List<Map<String, dynamic>> itemList = [];
    var data = await collection.get();
    data.docs.forEach((element) {
      itemList.add(element.data());
    });
    setState(() {
      todoList = itemList;
    });
  }

  Stream<List<TodoModel>> getSearch() {
    final stream =
        FirebaseFirestore.instance.collection("todo-elements").snapshots();

    return stream.map((event) => event.docs.map((doc) {
          return TodoModel.fromJson(doc.data());
        }).toList());
  }

  // List<TodoModel> todoList = [TodoModel(title: "shanto", description: "Shanto")];

  Future<List<TodoModel>> todoData() async {
    return await repository.fetchTodos();
  }

  // Future<List<TodoModel>> todoData() async {
  //   todoList = await repository.fetchTodos();
  //   return todoList;
  // }

  @override
  void initState() {
    super.initState();
    incrementCounder();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      appBar: appBar(),
      body: Padding(
        padding: const EdgeInsets.only(left: 4, right: 4, bottom: 4),
        child: Container(
          alignment: Alignment.center,
          width: double.infinity,
          height: double.infinity,
          padding: EdgeInsets.all(4),
          color: Colors.white,
          child: Form(
            key: _globalKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  height: 16,
                ),
                customFormField(controller:titleTeController, hintText:"Add Title"),
                SizedBox(
                  height: 16,
                ),
               customFormField(controller:descriptionTeController, hintText:"Add Description"),
                SizedBox(
                  height: 16,
                ),
                SizedBox(
                  child: ElevatedButton(
                    onPressed: () async {
                      if (_globalKey.currentState!.validate()) {
                        // await firestore.collection("todo-elements").add({
                        //   "title": "${titleTeController.text.trim()}",
                        //   "description":
                        //       "${descriptionTeController.text.trim()}",
                        // });
                        final TodoModel todo = TodoModel(
                            title: titleTeController.text.trim(),
                            description: descriptionTeController.text.trim());
                        try {
                          await firestore
                              .collection("todo-elements")
                              .add(todo.toJson());
                        } catch (e) {
                          throw Exception(e);
                        }

                        // try {
                        //   await repository.createNewBrand();
                        //   // await _repository.createNewProduct();
                        //   //
                        // } catch (e) {
                        //   debugPrint(e.toString());
                        // }

                        titleTeController.clear();
                        descriptionTeController.clear();

                        mySnackBar("Data added Successfully", context);

                        incrementCounder();
                      }
                    },
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 8),
                      child: Text("ADD"),
                    ),
                    style:
                        ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  ),
                ),
                SizedBox(
                  height: 32,
                ),

                // Expanded(
                //   child: Container(
                //       child: Padding(
                //     padding: EdgeInsets.all(4),
                //     child: ListView.builder(
                //         itemCount: todoList.length,
                //         itemBuilder: (context, index) {
                //           return ListTile(
                //             title: Text(todoList[index]["title"]),
                //             subtitle:
                //                 Text(todoList[index]["description"] ?? ""),
                //           );
                //         }),
                //   )),
                // ),
               
               viewTodoList(),
          
              ],
            ),
          ),
        ),
      ),
    ));
  }

  StreamBuilder<QuerySnapshot<Object?>> viewTodoList() {
    return StreamBuilder<QuerySnapshot>(
                  stream: collection.snapshots(), builder: (context, snapshot) {
                      List<Row> todoWidgets=[];
                      if(snapshot.hasData){
                        final todos=snapshot.data?.docs.reversed.toList();
                        for (var todo in todos!){
                          final todoWidget=Row(
                            children: [
                              Text(todo["title"]),
                              Text(todo["description"]),
                            ],
                          );
                          todoWidgets.add(todoWidget); 
                        }
                      }

                    return 
            Expanded(
              child: Container(
                  child: Padding(
                padding: EdgeInsets.all(4),
                child: ListView.builder(
                    itemCount: todoList.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        title: Text(todoList[index]["title"]),
                        subtitle:
                            Text(todoList[index]["description"] ?? ""),
                      );
                    }),
              )),
            );
            ;

                  });
  }

  TextFormField customFormField({controller, hintText}) {
    return TextFormField(
                controller: controller,
                validator: (content) {
                  if (content?.isEmpty ?? true) {
                    return "Enter a valid value: Title!";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  hintText: hintText,
                  enabledBorder: OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.cyan, width: 2)),
                ),
              );
  }


AppBar appBar() {
  return AppBar(
    title: Text("Todo App",
        style: TextStyle(
          color: Colors.black,
        )),
    actions: const [
      Padding(
        padding: EdgeInsets.only(right: 16),
        child: Icon(
          Icons.search,
          size: 35,
          color: Colors.cyan,
        ),
      )
    ],
    backgroundColor: Colors.white,
  );
}
}