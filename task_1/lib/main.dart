import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(home: MovieCard(), debugShowCheckedModeBanner: false),
  );
}

class MovieCard extends StatelessWidget {
  const MovieCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1C1C1E),
      body: SafeArea(child: SingleChildScrollView(
        padding: const EdgeInsets.all(17.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "THE DARK KNIGHT",
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Colors.white,


              ),
            ),
            SizedBox(height: 12),
            ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  'https://i.imgur.com/3jLPB46.jpg', 
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
            ),
            SizedBox(height: 15),
            Row(
              children: const[
                Text("2008", style: TextStyle(color: Colors.white70)),
                SizedBox(width:10),
                Text("152 mins", style: TextStyle(color: Colors.white70)),
                SizedBox(width:10),
                Text("PG-13", style: TextStyle(color: Colors.white70)),
              ],

            ),
          SizedBox(height: 10),
          Wrap(
            spacing: 10,
            children:const [
              Chip(label: Text("Action"), backgroundColor: Colors.green),
              Chip(label: Text("Drama"), backgroundColor: Colors.green),
              Chip(label: Text("Crime"), backgroundColor: Colors.green),
            ],
          ),
          SizedBox(height:12.0),
          Row(
            children:const [
              Icon(Icons.star, color: Colors.green, size: 20),
              SizedBox(width:4),
              Text("9.0/10", style: TextStyle(color: Colors.white)),
              SizedBox(width:6.0),
              Text("2.5 million votes", style: TextStyle(color: Colors.white)),

            ],
          ),
          const SizedBox(height: 12),
              const Text(
                "Director: Christopher Nolan",
                style: TextStyle(color: Colors.white),
              ),
              const SizedBox(height: 4),
              const Text(
                "Writers: Jonathan Nolan, Christopher Nolan",
                style: TextStyle(color: Colors.white),
              ),
            const SizedBox(height:13),
            Container(
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.all(12),
              child: const Text(
                "When the menace known as the Joker wreaks havoc and chaos on the people of Gotham, Batman must accept one of the greatest psychological and physical tests of his ability to fight injustice.",
                style: TextStyle(color: Colors.white70),  
              ),
              ),
               SizedBox(height: 12),
               const Row(
                children: [
                  Icon(Icons.language, color: Colors.white),
                  SizedBox(width: 8),
                  Text("English", style: TextStyle(color: Colors.white)),
                  SizedBox(width: 20),
                  Icon(Icons.flag, color: Colors.white),
                  SizedBox(width: 8),
                  Text("United States", style: TextStyle(color: Colors.white)),
             
          ],
        ),
        const SizedBox(height: 25),
        const Row(
          children: [
            Icon(Icons.emoji_events, color: Colors.white),
            SizedBox(width: 8),
            Text("Won 2 Oscars",style: TextStyle(color: Colors.white)),

          ],
          ),
          const SizedBox(height: 24),
          Center(
            child:ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
              ),
               onPressed: () {},
                  child: const Text("Shuffle", style: TextStyle(color: Colors.black)),
            ),
          ),
          ],
      ),
      ),
    ),
    );
  }
}
  