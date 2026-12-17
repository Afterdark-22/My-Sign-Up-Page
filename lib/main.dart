
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'APP DEV',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  int selectedIndex = 0;

  void onTabTapped(int index) {
    setState(() {
      selectedIndex = index;
    });

    if (index == 0) {
      debugPrint('Home button is clicked');
    } else if (index == 1) {
      debugPrint('Images button is clicked');
    } else if (index == 2) {
      debugPrint('Shop button is clicked');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: const Color.fromARGB(255, 37, 37, 37),

      // APP BAR
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 214, 206, 206),
        elevation: 0,

        // MENU BUTTON
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(
              Icons.menu,
              color: Colors.green,
            ),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        ),

        title: const Text(
          'APP DEV',
          style: TextStyle(
            color: Color.fromARGB(255, 163, 162, 162),
            fontSize: 24,
            fontWeight: FontWeight.w400,
          ),
        ),

        centerTitle: true,

        actions: [

          // SEARCH BUTTON
          IconButton(
            icon: const Icon(
              Icons.search,
              color: Colors.grey,
            ),
            onPressed: () {
              debugPrint('Search bar is clicked');
            },
          ),

          // PROFILE BUTTON
          IconButton(
            icon: const Icon(
              Icons.person,
              color: Colors.green,
            ),
            onPressed: () {
              debugPrint('Profile button is clicked');
            },
          ),

          // LOGOUT BUTTON
          IconButton(
            icon: const Icon(
              Icons.logout,
              color: Colors.green,
            ),
            onPressed: () {
              debugPrint('Logout button is clicked');
            },
          ),
        ],
      ),

      // DRAWER
      drawer: Drawer(
        backgroundColor: Colors.white,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [

            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.green,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Icon(
                    Icons.account_circle,
                    color: Colors.white,
                    size: 60,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'APP DEV',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Welcome to my app!',
                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),

            ListTile(
              leading: const Icon(Icons.home, color: Colors.green),
              title: const Text('Home'),
              onTap: () {
                Navigator.pop(context);
                onTabTapped(0);
              },
            ),

            ListTile(
              leading: const Icon(Icons.image, color: Colors.green),
              title: const Text('Images'),
              onTap: () {
                Navigator.pop(context);
                onTabTapped(1);
              },
            ),

            ListTile(
              leading: const Icon(Icons.shopping_bag, color: Colors.green),
              title: const Text('Shop'),
              onTap: () {
                Navigator.pop(context);
                onTabTapped(2);
              },
            ),

            const Divider(),

            ListTile(
              leading: const Icon(Icons.settings, color: Colors.grey),
              title: const Text('Settings'),
              onTap: () {
                Navigator.pop(context);
                debugPrint('Settings button is clicked');
              },
            ),

            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text('Logout'),
              onTap: () {
                Navigator.pop(context);
                debugPrint('Logout button is clicked');
              },
            ),
          ],
        ),
      ),

      // BODY
      body: const Center(
        child: Text(
          'THIS IS THE BODY',
          style: TextStyle(
            color: Color(0xFF39FF14),
            fontSize: 32,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),

      // FLOATING BUTTON
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.white,
        foregroundColor: Colors.green,
        onPressed: () {
          debugPrint('Add (+) button is clicked');
        },
        child: const Icon(Icons.add),
      ),

      // BOTTOM NAVIGATION
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        currentIndex: selectedIndex,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        onTap: onTabTapped,

        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.image),
            label: 'Images',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag),
            label: 'Shop',
          ),

        ],
      ),
    );
  }
}