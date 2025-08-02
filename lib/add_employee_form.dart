import 'package:flutter/material.dart';



class AddEmployeeForm extends StatelessWidget {


  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController salaryController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFEF7FF), // light pinkish background
      appBar: AppBar(
        title: Text('Add Employe', style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.w600),),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: Colors.black, width: 1.0))
              ),
              child: TextField(
                controller: nameController,
                cursorColor: Colors.black,
                decoration: InputDecoration(
                  labelText: 'Name',
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                ),
              ),
            ),
            SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: Colors.black, width: 1.0))
              ),
              child: TextField(
                controller: ageController,
                cursorColor: Colors.black,
                decoration: InputDecoration(
                  labelText: 'Age',
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                ),
                keyboardType: TextInputType.number,
              ),
            ),
            SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: Colors.black, width: 1.0))
              ),
              child: TextField(
                cursorColor: Colors.black,
                controller: salaryController,
                decoration: InputDecoration(
                  labelText: 'Salary',
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                ),
                keyboardType: TextInputType.number,
              ),
            ),
            SizedBox(height: 30),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  // Add logic here if needed
                  if(nameController.text.isNotEmpty && ageController.text.isNotEmpty && salaryController.text.isNotEmpty){
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Employee Added!')),
                    );
                     nameController.clear();
                     ageController.clear();
                     salaryController.clear();
                    FocusScope.of(context).unfocus();
                  };
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFEFE0FF), // Light purple shade
                  foregroundColor: Colors.deepPurple,
                  shape: StadiumBorder(),
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                  elevation: 0,
                ),
                child: Text('Add Employee'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
