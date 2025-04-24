import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:todo_app_ajijulhoque/data/models/todo_model.dart';
import 'package:todo_app_ajijulhoque/data/respository/store_repository.dart';
import 'package:todo_app_ajijulhoque/presentation/ui/chat_screen.dart';
import 'package:todo_app_ajijulhoque/presentation/widgets/my_snackbar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController titleTeController = TextEditingController();
  final TextEditingController descriptionTeController = TextEditingController();
  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  var collection = FirebaseFirestore.instance.collection("todo-elements");
  var listDocId = [];

  final StoreRepository repository = StoreRepository();

  List<Map<String, dynamic>> todoList = [];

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

  @override
  void initState() {
    super.initState();
    incrementCounder();
  }

  @override
  Widget build(BuildContext context) {
    // final Stream<QuerySnapshot> dataStream =
    //     FirebaseFirestore.instance.collection(widget.id.toString()).snapshots();
    // CollectionReference dataRef =
    //     FirebaseFirestore.instance.collection(widget.id.toString());

    // Future<void> deleteTodo(id) {
    //   return dataRef.doc(id).delete();
    // }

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
                customFormField(
                    controller: titleTeController, hintText: "Add Title"),
                SizedBox(
                  height: 16,
                ),
                customFormField(
                    controller: descriptionTeController,
                    hintText: "Add Description"),
                SizedBox(
                  height: 16,
                ),
                todoAddButton(context),
                SizedBox(
                  height: 32,
                ),
                viewTodoList(),
              ],
            ),
          ),
        ),
      ),
    ));
  }

  SizedBox todoAddButton(BuildContext context) {
    return SizedBox(
      child: ElevatedButton(
        onPressed: () async {
          if (_globalKey.currentState!.validate()) {
            final TodoModel todo = TodoModel(
                title: titleTeController.text.trim(),
                description: descriptionTeController.text.trim());
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ChatScreen()),
            );
            try {
              await firestore.collection("todo-elements").add(todo.toJson());
            } catch (e) {
              throw Exception(e);
            }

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
        style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
      ),
    );
  }

  onDelete(Map<String, dynamic> todo) async {
// //Code Source: https://www.youtube.com/watch?v=ImzWBEBpheU

// collection.doc()
  }

  StreamBuilder<QuerySnapshot<Object?>> viewTodoList() {
    return StreamBuilder<QuerySnapshot>(
        stream: collection.snapshots(),
        builder: (context, snapshot) {
          // List<Row> todoWidgets=[];
          // if(snapshot.hasData){
          //   final todos=snapshot.data?.docs.reversed.toList();
          //   for (var todo in todos!){
          //     final todoWidget=Row(
          //       children: [
          //         Text(todo["title"]),
          //         Text(todo["description"]),
          //       ],
          //     );
          //     todoWidgets.add(todoWidget);
          //   }
          // }

          List storeDocs = [];

          snapshot.data?.docs.map((DocumentSnapshot document) {
            Map a = document.data() as Map<String, dynamic>;
            storeDocs.add(a);
            a["id"] = document.id;
          }).toList();

          return Expanded(
            child: Container(
                child: Padding(
              padding: EdgeInsets.all(4),
              child: ListView.builder(
                  itemCount: todoList.length,
                  itemBuilder: (context, index) {
                    Map<String, dynamic> todo = todoList[index];

                    return ListTile(
                      title: Text(todo["title"]),
                      subtitle: Text(todo["description"] ?? ""),
                      trailing: IconButton(
                          onPressed: () {}, icon: Icon(Icons.delete)),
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
