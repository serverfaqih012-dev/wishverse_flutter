import 'package:flutter/material.dart';

class AddScreen extends StatefulWidget {
  const AddScreen({super.key});

  @override
  State<AddScreen> createState() =>
    _AddScreenState ();
}

class _AddScreenState extends State<AddScreen>{
  final titleController = TextEditingController();
  final ratingController = TextEditingController();
  final descriptionController = TextEditingController();

  String selectedCategory = "Anime";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
            "Title",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
             ),
            ),
            SizedBox(height: 10),
            TextFormField(
              controller: titleController,
              decoration: InputDecoration(
                hintText: "Enter title",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12)
                ),
              ),
            ),
            SizedBox(height: 20),
            Text(
              "Category",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
             ),
             SizedBox(height: 10),
             DropdownButtonFormField<String>(
              initialValue: selectedCategory, 
              items: [
                DropdownMenuItem(
                  value: "Anime",
                  child: Text("Anime"),
                ),
                DropdownMenuItem(
                  value: "Game",
                  child: Text("Game"),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  selectedCategory = value!;
                });
              },
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
             ),
             SizedBox(height: 20),
             Text(
             "Rating",
             style: TextStyle(
              fontSize: 18, fontWeight: FontWeight.bold,
              ),
             ),
             SizedBox(height: 10),
             TextFormField(
              controller: ratingController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "Enter Rating",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12)
                ),
              ),
             ),
             SizedBox(height: 20),
             Text(
             "Description",
             style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              ),
             ),
             SizedBox(height: 10),
             TextFormField(
              controller: descriptionController,
              maxLines: 5,
              decoration: InputDecoration(
                hintText: "Enter description",
                filled: true, fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
             ),
             SizedBox(height: 30),
             SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  padding: EdgeInsets.symmetric(
                    vertical: 16,
                  ),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context)
                  .showSnackBar(
                    SnackBar(content: Text(
                      "Wishlist Added!",
                     ),
                    ),
                  );
                },
                child: Text(
                  "Save Wishlist",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                  ),
                ),
               ),
             ),
           ],
          )
        ),
      );
    }
  }