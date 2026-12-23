import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    
return MaterialApp(          
  home: Scaffold(             

    appBar: AppBar(           
      title: const Text('Layout Practice'),
      backgroundColor: Colors.indigoAccent,
      foregroundColor: Colors.white,
      centerTitle: true,
    ),                        

    body: Column( //first column in body            
      children: [ //create a list of children for the column
       //when create first column, create a row inside the column, then create a list of children for the row
        SizedBox(height: 30),
        Row( //first row in first column is my profile
        mainAxisAlignment: MainAxisAlignment.center, //set the main axis alignment to start
          children: [
            CircleAvatar( //create a circle avatar for the profile picture
              radius: 40, //set the radius of the circle avatar
              backgroundColor: Colors.indigo, //set the background color of the circle avatar
              child:Icon(Icons.person, size: 40, color: Colors.white), //set the icon for the circle avatar
            ),
            SizedBox(width: 10), //add a sized box for spacing between the circle avatar and the column
            Column( //create a column for the name and email
              crossAxisAlignment: CrossAxisAlignment.start, //set the cross axis alignment to start
              children: [
                Text('Duangporn Somsrikaew', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)), //set the name text
                Text('Flutter Learner', style: TextStyle(fontSize: 15)), //set the email text
              ],
            ),
          ],
        ),
        SizedBox(height: 30), //end of first row
        Row( //second row is Courses and Completed, there are 2 containers inside the second row
          mainAxisAlignment: MainAxisAlignment.center, //set the main axis alignment to center
          children: [
            Container( //for courses
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.bookmark_border, size: 40, color: Colors.indigo), //set the icon for the courses container
                  Text('5', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  Text('Courses', style: TextStyle(fontSize: 15)), //set the number of courses
                ],
              ),
            ), 
            SizedBox(width: 15), //add a sized box for spacing between the two containers
            Container( //for completed
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.star, size: 40, color: const Color.fromARGB(255, 236, 195, 13)), //set the icon for the completed container
                  Text('12', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  Text('Completed', style: TextStyle(fontSize: 15)),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 30), //end of second row
        Row( //third row is Start and progress, there are 2 rows inside the third row
          mainAxisAlignment: MainAxisAlignment.center, //set the main axis alignment to center
          children: [
              SizedBox(
                width: 150,
                height: 50,
                child: TextButton( //create a text button for the start button
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.indigoAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ), //set the color and shape of the start button
                  onPressed: () {}, //set the on pressed function to do nothing
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.play_arrow, size: 30, color: Colors.white), //set the icon for the start button
                      Text('Start', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)), //set the text for the start button
                    ],
                  ),
                ),
              ), //add a sized box for spacing between the two rows
            SizedBox(width: 15), //add a sized box for spacing between the two rows
            SizedBox(
                width: 150,
                height: 50,
                child: TextButton( //create a text button for the start button
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.indigoAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ), //set the color and shape of the start button
                  onPressed: () {}, //set the on pressed function to do nothing
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.signal_cellular_alt, size: 30, color: Colors.white), //set the icon for the start button
                      Text('Progress', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)), //set the text for the start button
                    ],
                  ),
                ),
              ),
          ],
        ),
      ],
    ),                    

  ),                         
);                           
  }
}





