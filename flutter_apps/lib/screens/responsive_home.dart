import 'package:flutter/material.dart';

class ResponsiveHome extends StatelessWidget {
  const ResponsiveHome({super.key});

  @override
  Widget build(BuildContext context) {
    // 2. Implement Responsiveness with MediaQuery
    final size = MediaQuery.of(context).size;
    final isTabletOrDesktop = size.width > 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Responsive Layout Task'),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (isTabletOrDesktop) {
            return _buildWideLayout();
          } else {
            return _buildNarrowLayout();
          }
        },
      ),
    );
  }

  Widget _buildNarrowLayout() {
    return Column(
      children: [
        // Header / Intro
        Container(
          height: 150,
          color: Colors.blueAccent,
          alignment: Alignment.center,
          child: const Text('Narrow Layout (Mobile)', style: TextStyle(color: Colors.white, fontSize: 24)),
        ),
        // Main Content
        Expanded(
          child: ListView.builder(
            itemCount: 10,
            itemBuilder: (context, index) => Card(
              margin: const EdgeInsets.all(8.0),
              child: ListTile(
                leading: const Icon(Icons.person),
                title: Text('Item $index'),
                subtitle: const Text('Description for item'),
              ),
            ),
          ),
        ),
        // Footer
        Container(
          padding: const EdgeInsets.all(16),
          color: Colors.grey[200],
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Icon(Icons.home),
              Icon(Icons.search),
              Icon(Icons.settings),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildWideLayout() {
    return Row(
      children: [
        // Sidebar Navigation
        Container(
          width: 200,
          color: Colors.grey[200],
          child: ListView(
            children: const [
              ListTile(leading: Icon(Icons.home), title: Text('Home')),
              ListTile(leading: Icon(Icons.search), title: Text('Search')),
              ListTile(leading: Icon(Icons.settings), title: Text('Settings')),
            ],
          ),
        ),
        // Main Content Area
        Expanded(
          child: Column(
            children: [
              // Header
              Container(
                height: 150,
                color: Colors.deepPurpleAccent,
                alignment: Alignment.center,
                child: const Text('Wide Layout (Tablet/Desktop)', style: TextStyle(color: Colors.white, fontSize: 24)),
              ),
              // Content Grid
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    childAspectRatio: 1.5,
                  ),
                  itemCount: 10,
                  itemBuilder: (context, index) => Card(
                    margin: const EdgeInsets.all(16.0),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.grid_view, size: 40),
                          const SizedBox(height: 10),
                          Text('Grid Item $index'),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
