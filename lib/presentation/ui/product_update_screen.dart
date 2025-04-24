
// import 'package:flutter/material.dart';
// import 'package:todo_app_ajijulhoque/data/models/todo_list_element.dart';


// class UpdateProductModal extends StatefulWidget {
//   const UpdateProductModal({
//     super.key,
//     required this.products,
//     required this.onTab_updateProduct,

//     // required this.productUpdateTab,
//   });

//   final TodoListElement products;
//   final Function(String, String, String) onTab_updateProduct;

//   @override
//   State<UpdateProductModal> createState() => _UpdateProductModalState();
// }

// class _UpdateProductModalState extends State<UpdateProductModal> {
//    late TextEditingController updateTitle_TEController;
//   late TextEditingController upateDescription_TEController;

//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     updateTitle_TEController =
//         TextEditingController(text: widget.products.title);
//     upateDescription_TEController =
//         TextEditingController(text: widget.products.description);
//   }

//   GlobalKey<FormState> _globalKey = GlobalKey<FormState>();

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(8.0),
//       child: Form(
//         key: _globalKey,
//         child: Column(
//           children: [
//             SizedBox(
//               height: 16,
//             ),
//             TextFormField(
//               controller: updateTitle_TEController,
//               decoration: InputDecoration(
//                 hintText: "Add update title",
//                 enabledBorder: OutlineInputBorder(),
//                 focusedBorder: OutlineInputBorder(
//                     borderSide: BorderSide(color: Colors.cyan, width: 2)),
//               ),
//             ),
//             SizedBox(
//               height: 16,
//             ),
//             TextFormField(
//               controller: upateDescription_TEController,
//               decoration: InputDecoration(
//                 hintText: "Add update description",
//                 enabledBorder: OutlineInputBorder(
//                     borderSide: BorderSide(color: Colors.black)),
//                 focusedBorder: OutlineInputBorder(
//                     borderSide: BorderSide(color: Colors.cyan, width: 2)),
//               ),
//             ),
//             SizedBox(
//               height: 16,
//             ),
//             Container(
//               child: ElevatedButton(
//                 onPressed: () {
//                   if (_globalKey.currentState!.validate()) {
//                     Navigator.pop(context);
//                     widget.onTab_updateProduct(
//                         updateTitle_TEController.text.trim(),
//                         upateDescription_TEController.text.trim(),"Edited successfully!");
//                   }
//                 },
//                 child: Text("EDIT DONE"),
//                 style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
//               ),
//             ),
//             SizedBox(
//               height: 32,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }