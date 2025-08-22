// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
// import 'firebase_options.dart';

// class Firebasetest extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Firebase Test'),
//         backgroundColor: Colors.blue,
//       ),
//       body: Padding(
//         padding: EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             Text(
//               'Firebase Connection Test',
//               style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//               textAlign: TextAlign.center,
//             ),
//             SizedBox(height: 30),

//             ElevatedButton(
//               onPressed: _testWriteData,
//               child: Text('Test Write Data'),
//               style: ElevatedButton.styleFrom(
//                 padding: EdgeInsets.symmetric(vertical: 15),
//               ),
//             ),
//             SizedBox(height: 10),

//             ElevatedButton(
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => ReadDataPage()),
//                 );
//               },
//               child: Text('Test Read Data'),
//               style: ElevatedButton.styleFrom(
//                 padding: EdgeInsets.symmetric(vertical: 15),
//               ),
//             ),
//             SizedBox(height: 30),

//             Text(
//               'Check your console/debug output for results',
//               textAlign: TextAlign.center,
//               style: TextStyle(color: Colors.grey),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Future<void> _testWriteData() async {
//     try {
//       await FirebaseFirestore.instance.collection('test').add({
//         'message': 'Hello from Flutter!',
//         'timestamp': FieldValue.serverTimestamp(),
//         'user': 'Test User,',
//       });
//       print('Data berhasil disimpan dalam firestore');
//     } catch (e) {
//       print('Error menulis data: $e');
//     }
//   }
// }

// class ReadDataPage extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Read Firebase Data'),
//         backgroundColor: Colors.green,
//       ),
//       body: StreamBuilder<QuerySnapshot>(
//         stream:
//             FirebaseFirestore.instance
//                 .collection('test')
//                 .orderBy('timestamp', descending: true)
//                 .snapshots(),
//         builder: (context, snapshot) {
//           if (snapshot.hasError) {
//             return Center(child: Text('Error: ${snapshot.error}'));
//           }

//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return Center(child: CircularProgressIndicator());
//           }

//           if (snapshot.data?.docs.isEmpty ?? true) {
//             return Center(
//               child: Text('No data found. Try writing some data first!'),
//             );
//           }

//           return ListView.builder(
//             itemCount: snapshot.data!.docs.length,
//             itemBuilder: (context, index) {
//               DocumentSnapshot document = snapshot.data!.docs[index];
//               Map<String, dynamic> data =
//                   document.data() as Map<String, dynamic>;

//               return Card(
//                 margin: EdgeInsets.all(8.0),
//                 child: ListTile(
//                   title: Text(data['message'] ?? 'No message'),
//                   subtitle: Text(data['user'] ?? 'No user'),
//                   trailing:
//                       data['timestamp'] != null
//                           ? Text(data['timestamp'].toDate().toString())
//                           : Text('No timestamp'),
//                 ),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }
