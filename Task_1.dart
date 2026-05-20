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
      home: ProductPage(),
    );
  }
}

class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  int count = 1;

  void increment() {
    setState(() {
      count++;
    });
  }

  void decrement() {
    if (count > 1) {
      setState(() {
        count--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],

      appBar: AppBar(
        backgroundColor: Colors.purple,
        elevation: 0,
        centerTitle: true,

        leading: IconButton(
          onPressed: () { },
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.white,
          ),
        ),

        title: const Text(
          "Welcome",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Container(
          padding: const EdgeInsets.all(16),

          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),

            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 12,
                offset: const Offset(0, 5),
              ),
            ],
          ),

          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [


                ClipRRect(
                  borderRadius: BorderRadius.circular(20),

                  child: Image.network(
                    "https://assets.goal.com/images/v3/bltb6453848bb0be685/Social-16x9.png?auto=webp&format=pjpg&width=3840&quality=60",

                    height: 220,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),

                const SizedBox(height: 20),


                const Text(
                  "Leo Messi For Ever!",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                // العنوان الصغير
                const Text(
                  "Words For King",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 16),


                const Text(
                  """
Lionel Messi is widely regarded as one of the greatest football players in the history of the sport.

Born on June 24, 1987, in Rosario, Argentina, Messi showed extraordinary talent from a very young age. His passion for football and natural skill quickly set him apart from other children.

Despite his talent, Messi faced a major challenge early in life. He was diagnosed with a growth hormone deficiency, which threatened his future in football.

However, FC Barcelona recognized his potential and offered to pay for his medical treatment. At the age of 13, Messi moved to Spain to join the club’s youth academy, La Masia.

Messi’s rise through the ranks at Barcelona was rapid. He made his first-team debut in 2004, and over the years, he became the heart of the team.

Known for his incredible dribbling, vision, and goal-scoring ability, Messi broke numerous records and won multiple titles.
                  """,

                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                    height: 1.7,
                  ),
                ),

                const SizedBox(height: 25),


                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [


                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8),

                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                          color: Colors.grey.shade300,
                        ),
                      ),

                      child: Row(
                        children: [

                          IconButton(
                            onPressed: decrement,
                            icon: const Icon(Icons.remove),
                          ),

                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 300),

                            child: Text(
                              "$count",
                              key: ValueKey(count),

                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          IconButton(
                            onPressed: increment,
                            icon: const Icon(Icons.add),
                          ),
                        ],
                      ),
                    ),


                    ElevatedButton(
                      onPressed: () {},

                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.purple,

                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 16,
                        ),

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),

                        elevation: 5,
                      ),

                      child: const Text(
                        "Save This Esse",

                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}