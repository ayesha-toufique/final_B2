import 'package:flutter/material.dart';

void main() => runApp( CatalogueApp());

class CatalogueApp extends StatefulWidget {
  CatalogueApp({super.key});

  @override
  State<CatalogueApp> createState() => _CatalogueAppState();
}

class _CatalogueAppState extends State<CatalogueApp> {
//  double  h = MediaQuery.of(context).size.height;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'B2 Q2',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const CatalogueScreen(),
    );
  }
}
// making the stateful widget for showing the list on the screen
class CatalogueScreen extends StatefulWidget {
  const CatalogueScreen({super.key});

  static final List<String> courses =
      List.generate(40, (i) => 'Course ${i + 1}');

  @override
  State<CatalogueScreen> createState() => _CatalogueScreenState();
}

class _CatalogueScreenState extends State<CatalogueScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          
          children: [
            const Padding(
              padding: EdgeInsetsDirectional.symmetric(vertical: 10),
              child: Text(
                'Available Courses',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
            ),

            // correcting the available course and search field layout by adding sized box
            
            SizedBox(
              height: 60,
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search courses',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
            ),

            // adding the expanded view to make the list can take equal spce.If expanded is not then list will not show on the screens 

            Expanded(
              child: ListView.builder(
                itemCount: CatalogueScreen.courses.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: CircleAvatar(child: Text('${index + 1}')),
                    title: Text(CatalogueScreen.courses[index]),
                    subtitle: Text('${(index % 4) + 2} weeks'),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
