import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FilmPage(),
    );
  }
}

class FilmPage extends StatefulWidget {
  const FilmPage({super.key});

  @override
  State<FilmPage> createState() => _FilmPageState();
}

class _FilmPageState extends State<FilmPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(
                  "https://m.media-amazon.com/images/M/MV5BMTJkMjFiMWUtNWFkYi00ZTg5LWEwM2QtYzBhZjQxNTljNjI0XkEyXkFqcGc@._V1_.jpg",
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // طبقة غامقة فوق الخلفية
          Container(
            color: Colors.black.withOpacity(0.45),
          ),


          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,

                children: [


                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [

                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.arrow_back_ios,
                          color: Colors.white,
                        ),
                      ),

                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.bookmark_border,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),


                  Center(
                    child: Container(
                      height: 260,
                      width: 180,

                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),

                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.5),
                            blurRadius: 15,
                            offset: const Offset(0, 8),
                          ),
                        ],

                        image: const DecorationImage(
                          image: NetworkImage(
                            "https://m.media-amazon.com/images/M/MV5BMTJkMjFiMWUtNWFkYi00ZTg5LWEwM2QtYzBhZjQxNTljNjI0XkEyXkFqcGc@._V1_.jpg",
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),


                  const Text(
                    "Sijjin Movie_Series / Part 6",
                    textAlign: TextAlign.center,

                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 10),


                  const Text(
                    "by Omar Mohamed",

                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  const SizedBox(height: 35),


                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                    children: [

                      infoItem("Ratings", "5"),
                      infoItem("Parts", "6"),
                      infoItem("Classification", "horror"),
                      infoItem("country", "Türkiye / Indonesia "),
                    ],
                  ),

                  const Spacer(),

                  // الأزرار
                  Row(
                    children: [

                      // زرار المشاهده
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {},

                          icon: const Icon(Icons.tv),

                          label: const Text(
                            "Watching Now!",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.deepPurple,
                            foregroundColor: Colors.white,

                            padding: const EdgeInsets.symmetric(
                              vertical: 18,
                            ),

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 15),

                      // زرار التحميل
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {},

                          icon: const Icon(Icons.download),

                          label: const Text(
                            "Downloading",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black87,
                            foregroundColor: Colors.white,

                            padding: const EdgeInsets.symmetric(
                              vertical: 18,
                            ),

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget infoItem(String title, String value) {
    return Column(
      children: [

        Text(
          title,

          style: const TextStyle(
            color: Colors.white70,
            fontSize: 14,
          ),
        ),

        const SizedBox(height: 8),

        Text(
          value,

          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}