import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class ScorePage extends StatelessWidget {
  ScorePage({super.key});

  final doc = FirebaseFirestore.instance.collection('matches2').doc('live_match2');

  void addRun(int run) {
    doc.update({
      'runs': FieldValue.increment(run),
    });
  }

  void addWicket() {
    doc.update({
      'wickets': FieldValue.increment(1),
    });
  }

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: Text('Live Score Page'),
      ),
      body: StreamBuilder<DocumentSnapshot>(
        stream: doc.snapshots(),
        builder: (context, asyncSnapshot) {
          if (asyncSnapshot.hasError) {
            return const Center(
              child: Text('Something went wrong. Please try again.'),
            );
          }

          if (asyncSnapshot.connectionState == ConnectionState.waiting ||
              !asyncSnapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = asyncSnapshot.data!.data() as Map<String, dynamic>;
          return Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              children: [
                Text(
                  '${data['teamA']} vs ${data['teamB']}',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 20),
                Text(
                  '${data['runs']} runs /${data['wickets']}',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 20),
                Text(
                  'Overs: ${data['overs']}',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 20),
                Text(
                  '${data['status']}',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
                SizedBox(height: 20),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        addRun(1);
                      },
                      child: Text('1'),
                    ),
          
                    ElevatedButton(
                      onPressed: () {
                        addRun(4);
                      },
                      child: Text('4'),
                    ),
          
                    ElevatedButton(
                      onPressed: () {
                        addRun(6);
                      },
                      child: Text('6'),
                    ),
          
                 
          
                    ElevatedButton(
                      onPressed: () {
                        // Handle button press
                        addWicket();
                      },
                      child: Text('Wicket'),
                    ),
          
                    ElevatedButton(
                      onPressed: () {
                        // Handle button press
                        doc.update({
                          'overs': FieldValue.increment(1),
                        });
                      },
                      child: Text('Next Over'),
                    ),
          
                    ElevatedButton(
                      onPressed: () {
                        doc.update({
                          'runs': 0,
                          'wickets': 0,
                          'overs': 0,
                          'status': 'Live',
                        });
                      },
                      child: Text('Reset'),
                    ),
                  ],
                ),
              ],
            ),
          );
        }
      ),
    );
  }
}
