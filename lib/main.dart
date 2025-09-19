import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Midterm',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // A list of widgets to display based on the selected bottom navigation item.
  final List<Widget> _pages = <Widget>[
    const AppBody(), // Main content page
    const Center(
      child: Text(
        'This is the second page, accessed via the bottom navigation bar.',
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. Basic Layout & AppBar (10 points)
      appBar: AppBar(
        // 1.a Title with padding
        title: const Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.0),
          child: Text('Jea Marie M. Japay'),
        ),
        // 1.c Background color
        backgroundColor: Colors.indigo,
        // 1.b Leading and trailing IconButtons
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {},
          tooltip: 'Menu',
        ),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
            tooltip: 'Search',
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {},
            tooltip: 'Settings',
          ),
        ],
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          // 4.b Two items with icons and labels
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.business),
            label: 'Business',
          ),
        ],
        // 4.a Current index
        currentIndex: _selectedIndex,
        // 4.c Selected and unselected item colors
        selectedItemColor: Colors.amber[800],
        unselectedItemColor: Colors.grey,
        // 4.d Tap handler
        onTap: _onItemTapped,
      ),
    );
  }
}

// 2. Main Content Page (AppBody) (10 points)
class AppBody extends StatelessWidget {
  const AppBody({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              // 2.a Image from a network URL
              Image.network(
                'https://picsum.photos/400/200',
                height: 200,
                fit: BoxFit.cover,
                loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
                  if (loadingProgress == null) {
                    return child;
                  }
                  return Center(
                    child: CircularProgressIndicator(
                      value: loadingProgress.expectedTotalBytes != null
                          ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                          : null,
                    ),
                  );
                },
              ),
              const SizedBox(height: 20),
              // 2.b Text with specific styling
              const Text(
                'Welcome to Flutter!',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo,
                ),
              ),
              const SizedBox(height: 10),
              // 2.c Description Text with padding
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: Text(
                  'This application demonstrates various Flutter widgets and layouts as part of a midterm exercise. It includes an AppBar, a BottomNavigationBar, and a dynamic content area.',
                  style: TextStyle(fontSize: 16),
                ),
              ),
              const SizedBox(height: 20),
              // 2.d Card Widget (5 points)
              Card(
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15.0),
                ),
                child: const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                    children: <Widget>[
                      ListTile(
                        leading: Icon(Icons.info_outline, color: Colors.indigo),
                        title: Text('About This App', style: TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text('This card widget highlights a key feature of the application.'),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // 3. Buttons (5 points)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: <Widget>[
                  // 3.a Elevated button
                  ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Elevated Button pressed!')),
                      );
                    },
                    child: const Text('Click Me'),
                  ),
                  // 3.b Outlined button
                  OutlinedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Outlined Button pressed!')),
                      );
                    },
                    child: const Text('Learn More'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}