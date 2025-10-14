import 'package:flutter/material.dart';

class BookServiceScreen extends StatefulWidget {
  @override
  _BookServiceScreenState createState() => _BookServiceScreenState();
}

class _BookServiceScreenState extends State<BookServiceScreen> {
  String selectedSpecialist = 'Ronald';
  String selectedDate = '10';
  String selectedTime = '10:00 AM';
  TextEditingController notesController = TextEditingController();

  List<Map<String, String>> specialists = [
    {'name': 'Ronald', 'image': 'https://via.placeholder.com/50'},
    {'name': 'Merry', 'image': 'https://via.placeholder.com/50'},
    {'name': 'Bella', 'image': 'https://via.placeholder.com/50'},
    {'name': 'Joseph', 'image': 'https://via.placeholder.com/50'},
  ];

  List<String> times = ['08:00 AM', '10:00 AM', '11:00 AM', '01:00 PM'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Book Service'), centerTitle: true,),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Specialist', style: TextStyle(fontSize: 18)),
            SizedBox(height: 10),

            // Container(
            //   height: 80,
            //   child: ListView.builder(
            //     scrollDirection: Axis.horizontal,
            //     itemCount: specialists.length,
            //     itemBuilder: (context, index) {
            //       final specialist = specialists[index];
            //       final isSelected = selectedSpecialist == specialist['name'];
            //       return GestureDetector(
            //         onTap: () {
            //           setState(() {
            //             selectedSpecialist = specialist['name']!;
            //           });
            //         },
            //         child: Container(
            //           width: 70,
            //           margin: EdgeInsets.only(right: 10),
            //           child: Column(
            //             children: [
            //               Stack(
            //                 children: [
            //                   CircleAvatar(
            //                     radius: 30,
            //                     backgroundImage: NetworkImage(specialist['image']!),
            //                   ),
            //                   if (isSelected)
            //                     Positioned(
            //                       right: 0,
            //                       bottom: 0,
            //                       child: CircleAvatar(
            //                         radius: 10,
            //                         backgroundColor: Colors.green,
            //                         child: Icon(Icons.check, size: 14, color: Colors.white),
            //                       ),
            //                     ),
            //                 ],
            //               ),
            //               SizedBox(height: 5),
            //               Text(specialist['name']!)
            //             ],
            //           ),
            //         ),
            //       );
            //     },
            //   ),
            // ),

            SizedBox(height: 20),
            Text('Date', style: TextStyle(fontSize: 18)),
            SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(5, (index) {
                String day = (9 + index).toString();
                bool isSelected = selectedDate == day;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedDate = day;
                    });
                  },
                  child: Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.teal : Colors.grey[200],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(day,
                        style: TextStyle(
                            color: isSelected ? Colors.white : Colors.black)),
                  ),
                );
              }),
            ),

            SizedBox(height: 20),
            Text('Time', style: TextStyle(fontSize: 18)),
            SizedBox(height: 10),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: times.map((time) {
                  bool isSelected = selectedTime == time;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedTime = time;
                      });
                    },
                    child: Container(
                      margin: EdgeInsets.only(right: 10),
                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.teal : Colors.grey[200],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        time,
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.black,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

            SizedBox(height: 20),
            Text('Notes', style: TextStyle(fontSize: 18)),
            SizedBox(height: 10),
            TextField(
              controller: notesController,
              decoration: InputDecoration(
                hintText: 'Type your notes here',
                border: OutlineInputBorder(),
              ),
            ),

            Spacer(),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Total (1 Service)\n\$40', style: TextStyle(fontSize: 16)),
                ElevatedButton(
                  onPressed: () {},
                  child: Text('Checkout'),
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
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



// class BookService extends StatefulWidget {
//   const BookService({super.key});
//
//   @override
//   State<BookService> createState() => _BookService();
// }

// class _BookService extends State<BookService> {
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Theme.of(context).colorScheme.inversePrimary,
//         title: Text('book service'),
//       ),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: <Widget>[
//             const Text('book service'),
//           ],
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {},
//         tooltip: 'Increment',
//         child: const Icon(Icons.add),
//       ),
//     );
//   }
// }
