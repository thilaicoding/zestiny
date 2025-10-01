// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

void main() {
  runApp(const ZestinyApp());
}

class ZestinyApp extends StatelessWidget {
  const ZestinyApp({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Zestiny Travel App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Colors.teal[400],
        scaffoldBackgroundColor: Colors.white,
      ),
      home:const LoginScreen(),
    );
  }
}

//////////////////////
/// 1️⃣ Login Screen
//////////////////////
class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);
  @override
  LoginScreenState createState() => LoginScreenState();
}

class LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  void _login() {
    if (emailController.text.isNotEmpty && passwordController.text.isNotEmpty) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (BuildContext context) => const HomeScreen()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter email & password")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const Text("Zestiny Travel", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
                const SizedBox(height: 40),
                TextField(
                  controller: emailController,
                  decoration: InputDecoration(
                    labelText: "Email",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: "Password",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: _login,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 100, vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text("Login", style: TextStyle(fontSize: 18)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

//////////////////////
/// 2️⃣ Home Screen
//////////////////////
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home - Zestiny"),
        backgroundColor: Colors.teal[400],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (BuildContext context) => const ExploreScreen()),
              ),
              style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 60)),
              child: const Text("Explore", style: TextStyle(fontSize: 18)),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (BuildContext context) => const ChatbotScreen()),
              ),
              style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 60)),
              child: const Text("AI Chatbot", style: TextStyle(fontSize: 18)),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => _showSOSDialog(context),
              style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 60), backgroundColor: Colors.redAccent),
              child: const Text("SOS", style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }

  void _showSOSDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: const Text("SOS Activated!"),
        content: const Text("Emergency services notified."),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("OK"))
        ],
      ),
    );
  }
}

//////////////////////
/// 3️⃣ Explore Screen
//////////////////////
class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  ExploreScreenState createState() => ExploreScreenState();
}

class ExploreScreenState extends State<ExploreScreen> {
  final List<Map<String, dynamic>> allPlaces = [
    {"name": "The Grand Hotel", "type": "Hotel", "location": const LatLng(12.9716, 77.5946), "asset": "assets/hotel.png"},
    {"name": "Ocean View Restaurant", "type": "Restaurant", "location": const LatLng(12.9352, 77.6245), "asset": "assets/restaurant.png"},
    {"name": "Secret Waterfall", "type": "Hidden Spot", "location": const LatLng(13.0827, 80.2707), "asset": "assets/hidden_spot.png"},
    {"name": "City Palace Hotel", "type": "Hotel", "location": const LatLng(28.6139, 77.2090), "asset": "assets/hotel.png"},
  ];

  String searchQuery = "";
  String filterType = "All";

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> filteredPlaces = allPlaces.where((place) {
      final matchesType = filterType == "All" || place["type"] == filterType;
      final matchesSearch = place["name"].toLowerCase().contains(searchQuery.toLowerCase());
      return matchesType && matchesSearch;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Explore"), backgroundColor: Colors.teal[400]),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search places...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onChanged: (value) => setState(() => searchQuery = value),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: ["All", "Hotel", "Restaurant", "Hidden Spot"].map((type) {
                final isSelected = filterType == type;
                return ElevatedButton(
                  onPressed: () => setState(() => filterType = type),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isSelected ? Colors.teal[400] : Colors.grey[300],
                    foregroundColor: isSelected ? Colors.white : Colors.black,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text(type),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: FlutterMap(
              options: const MapOptions(
                center: LatLng(20.5937, 78.9629),
                zoom: 5,
              ),
              children: [
                TileLayer(
                  urlTemplate: "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                  subdomains: const ['a', 'b', 'c'],
                  userAgentPackageName: 'com.example.travel_app',
                ),
                MarkerLayer(
                  markers: filteredPlaces.map((place) {
                    return Marker(
                      point: place["location"],
                      width: 48,
                      height: 48,
                      child:GestureDetector(
                        onTap: () => _showPlacePopup(context, place),
                        child: Image.asset(place["asset"]),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showPlacePopup(BuildContext context, Map<String, dynamic> place) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(20),
          height: 200,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(place["name"], style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Text(place["type"], style: TextStyle(fontSize: 18, color: Colors.grey[700])),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal[400],
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text("View Details", style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        );
      },
    );
  }
}

//////////////////////
/// 4️⃣ AI Chatbot Screen
//////////////////////
class ChatbotScreen extends StatefulWidget {
  const ChatbotScreen({super.key});

  @override
  ChatbotScreenState createState() => ChatbotScreenState();
}

class ChatbotScreenState extends State<ChatbotScreen> {
  final TextEditingController messageController = TextEditingController();
  final List<String> chatMessages = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("AI Chatbot"), backgroundColor: Colors.teal[400]),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: chatMessages.length,
              itemBuilder: (BuildContext context, int index) => ListTile(title: Text(chatMessages[index])),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: messageController,
                    decoration: InputDecoration(
                      hintText: "Type your message...",
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {
                    if (messageController.text.isNotEmpty) {
                      setState(() {
                        chatMessages.add(messageController.text);
                        messageController.clear();
                      });
                    }
                  },
                  child: const Icon(Icons.send),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}