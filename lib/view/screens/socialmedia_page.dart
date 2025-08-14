// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'package:main_project_ziya/view/screens/Dash_board.dart';

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   int progress = 0;

//   bool facebookDone = false;
//   bool instagramDone = false;
//   bool youtubeDone = false;
//   bool whatsappDone = false;

//   Future<void> launchURL(String url) async {
//     final Uri uri = Uri.parse(url);
//     if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
//       throw 'Could not launch $url';
//     }
//   }

//   void markAsDone(String platform) {
//     setState(() {
//       switch (platform) {
//         case 'facebook':
//           if (!facebookDone) {
//             facebookDone = true;
//             progress++;
//           }
//           break;
//         case 'instagram':
//           if (!instagramDone) {
//             instagramDone = true;
//             progress++;
//           }
//           break;
//         case 'youtube':
//           if (!youtubeDone) {
//             youtubeDone = true;
//             progress++;
//           }
//           break;
//         case 'whatsapp':
//           if (!whatsappDone) {
//             whatsappDone = true;
//             progress++;
//           }
//           break;
//       }
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     double percentage = progress / 4;
//     bool allDone = progress == 4;

//     return WillPopScope(
//       onWillPop: () async {
//         exit(0);
//       },
//       child: Scaffold(
//         backgroundColor: Colors.grey[100],
//         body: SafeArea(
//           child: ListView(
//             padding: const EdgeInsets.all(20),
//             children: [
//               const SizedBox(height: 20),
//               Center(
//                 child: Column(
//                   children: [
//                     Image.asset("Assets/login_image.jpg", height: 80),
//                     const SizedBox(height: 10),
//                     const Text(
//                       "Welcome to\nPulsePost!",
//                       textAlign: TextAlign.center,
//                       style: TextStyle(
//                         fontSize: 22,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.blueAccent,
//                       ),
//                     ),
//                     const SizedBox(height: 10),
//                     const Text(
//                       "To get started, please follow us on the platforms below. "
//                       "This helps you stay informed and get priority in tasks.",
//                       textAlign: TextAlign.center,
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 20),
//               LinearProgressIndicator(
//                 value: percentage,
//                 minHeight: 10,
//                 backgroundColor: Colors.grey[300],
//                 color: Colors.blue,
//               ),
//               const SizedBox(height: 8),
//               Text(
//                 "$progress / 4 Completed",
//                 textAlign: TextAlign.center,
//                 style: const TextStyle(fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 20),
//               buildCard(
//                 imageUrl:
//                     'https://cdn-icons-png.flaticon.com/512/733/733547.png',
//                 title: "Facebook",
//                 subtitle: "Follow us on Facebook",
//                 url: "https://www.facebook.com",
//                 confirmText: "I've Followed",
//                 isDone: facebookDone,
//                 onDone: () => markAsDone('facebook'),
//               ),
//               buildCard(
//                 imageUrl:
//                     'https://cdn-icons-png.flaticon.com/512/2111/2111463.png',
//                 title: "Instagram",
//                 subtitle: "Follow us on Instagram",
//                 url: "https://www.instagram.com",
//                 confirmText: "I've Followed",
//                 isDone: instagramDone,
//                 onDone: () => markAsDone('instagram'),
//               ),
//               buildCard(
//                 imageUrl:
//                     'https://cdn-icons-png.flaticon.com/512/1384/1384060.png',
//                 title: "YouTube",
//                 subtitle: "Subscribe to our YouTube",
//                 url: "https://www.youtube.com",
//                 confirmText: "I've Subscribed",
//                 isDone: youtubeDone,
//                 onDone: () => markAsDone('youtube'),
//               ),
//               buildCard(
//                 imageUrl:
//                     'https://cdn-icons-png.flaticon.com/512/733/733585.png',
//                 title: "WhatsApp",
//                 subtitle: "Join our WhatsApp Broadcast",
//                 url: "https://wa.me/your-number",
//                 confirmText: "I've Joined",
//                 isDone: whatsappDone,
//                 onDone: () => markAsDone('whatsapp'),
//               ),
//               const SizedBox(height: 20),
//               const Center(
//                 child: Text(
//                   "Please follow all platforms above to unlock access",
//                 ),
//               ),
//               const SizedBox(height: 10),
//               ElevatedButton(
//                 onPressed: allDone
//                     ? () {
//                         Navigator.pushReplacement(
//                           context,
//                           MaterialPageRoute(builder: (_) => const DashBoard()),
//                         );
//                       }
//                     : null,
//                 style: ElevatedButton.styleFrom(
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.zero,
//                   ),
//                   backgroundColor: allDone ? Colors.blue : Colors.grey,
//                   foregroundColor: Colors.white,
//                   padding: const EdgeInsets.symmetric(vertical: 15),
//                 ),
//                 child: const Text("Complete all follows to continue"),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget buildCard({
//     required String imageUrl,
//     required String title,
//     required String subtitle,
//     required String url,
//     required String confirmText,
//     required bool isDone,
//     required VoidCallback onDone,
//   }) {
//     return Card(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       elevation: 4,
//       margin: EdgeInsets.symmetric(vertical: 10),
//       child: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             Row(
//               children: [
//                 Image.network(imageUrl, height: 40, width: 40),
//                 const SizedBox(width: 10),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       title,
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     Text(subtitle),
//                   ],
//                 ),
//               ],
//             ),
//             const SizedBox(height: 20),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 ElevatedButton(
//                   onPressed: () {
                    
//                   },
//                   // onPressed: () => launchURL(url),
//                   style: ElevatedButton.styleFrom(
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.zero,
//                     ),
//                   ),
//                   child: const Row(
//                     children: [
//                       Icon(Icons.person_add_alt),
//                       SizedBox(width: 4),
//                       Text("Follow"),
//                     ],
//                   ),
//                 ),
//                 ElevatedButton(
                  
//                   onPressed: () {isDone ? null : onDone;
//                     launchURL(url);},
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: isDone ? Colors.grey : Colors.blue,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.zero,
//                     ),
//                   ),
//                   child: Text(isDone ? "Done" : confirmText),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


import 'dart:io';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:main_project_ziya/view/screens/Dash_board.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int progress = 0;

  bool facebookDone = false;
  bool instagramDone = false;
  bool youtubeDone = false;
  bool whatsappDone = false;

  Future<void> launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  void markAsDone(String platform) {
    setState(() {
      switch (platform) {
        case 'facebook':
          if (!facebookDone) {
            facebookDone = true;
            progress++;
          }
          break;
        case 'instagram':
          if (!instagramDone) {
            instagramDone = true;
            progress++;
          }
          break;
        case 'youtube':
          if (!youtubeDone) {
            youtubeDone = true;
            progress++;
          }
          break;
        case 'whatsapp':
          if (!whatsappDone) {
            whatsappDone = true;
            progress++;
          }
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    double percentage = progress / 4;
    bool allDone = progress == 4;

    return WillPopScope(
      onWillPop: () async {
        return await showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Exit App'),
            content: const Text('Do you want to exit the app?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => exit(0),
                child: const Text('Exit'),
              ),
            ],
          ),
        );
      },
      child: Scaffold(
        backgroundColor: Colors.grey[100],
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const SizedBox(height: 20),
              Center(
                child: Column(
                  children: [
                    Image.asset("Assets/login_image.jpg", height: 80),
                    const SizedBox(height: 10),
                    const Text(
                      "Welcome to\nPulsePost!",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.blueAccent,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "To get started, please follow us on the platforms below. "
                      "This helps you stay informed and get priority in tasks.",
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              LinearProgressIndicator(
                value: percentage,
                minHeight: 10,
                backgroundColor: Colors.grey[300],
                color: Colors.blue,
              ),
              const SizedBox(height: 8),
              Text(
                "$progress / 4 Completed",
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              buildCard(
                imageUrl:
                    'https://cdn-icons-png.flaticon.com/512/733/733547.png',
                title: "Facebook",
                subtitle: "Follow us on Facebook",
                url: "https://www.facebook.com",
                confirmText: "I've Followed",
                isDone: facebookDone,
                platform: 'facebook',
              ),

              buildCard(
                imageUrl:
                    'https://cdn-icons-png.flaticon.com/512/2111/2111463.png',
                title: "Instagram",
                subtitle: "Follow us on Instagram",
                url: "https://www.instagram.com",
                confirmText: "I've Followed",
                isDone: instagramDone,
                platform: 'instagram',
              ),

              buildCard(
                imageUrl:
                    'https://cdn-icons-png.flaticon.com/512/1384/1384060.png',
                title: "YouTube",
                subtitle: "Subscribe to our YouTube",
                url: "https://www.youtube.com",
                confirmText: "I've Subscribed",
                isDone: youtubeDone,
                platform: 'youtube',
              ),

              buildCard(
                imageUrl:
                    'https://cdn-icons-png.flaticon.com/512/733/733585.png',
                title: "WhatsApp",
                subtitle: "Join our WhatsApp Broadcast",
                url: "https://wa.me/your-number",
                confirmText: "I've Joined",
                isDone: whatsappDone,
                platform: 'whatsapp',
              ),

              const SizedBox(height: 20),
              const Center(
                child: Text(
                  "Please follow all platforms above to unlock access",
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: allDone
                    ? () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) =>  DashBoard()),
                        );
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.zero,
                  ),
                  backgroundColor: allDone ? Colors.blue : Colors.grey,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                child: const Text("Complete all follows to continue"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildCard({
    required String imageUrl,
    required String title,
    required String subtitle,
    required String url,
    required String confirmText,
    required bool isDone,
    required String platform,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Image.network(imageUrl, height: 40, width: 40),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(subtitle),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () async {
                    await launchURL(url);
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.zero,
                    ),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.person_add_alt),
                      SizedBox(width: 4),
                      Text("Follow"),
                    ],
                  ),
                ),
                ElevatedButton(
                  onPressed: isDone
                      ? null
                      : () async {
                          await launchURL(url);
                          markAsDone(platform);
                        },
                 
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isDone ? Colors.grey : Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.zero,
                    ),
                  ),
                  child: Text(isDone ? "Done" : confirmText),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
