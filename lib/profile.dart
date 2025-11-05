// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_application_1/login.dart';

// class Profile extends StatefulWidget {
//   const Profile({super.key});

//   @override
//   State<Profile> createState() => _ProfileState();
// }

// class _ProfileState extends State<Profile> {
//    final user = FirebaseAuth.instance.currentUser;
//   @override
//   Widget build(BuildContext context) {
//         String displayName = user?.displayName ?? "User";
//     String email = user?.email ?? "No email";
//     String firstLetter = displayName.isNotEmpty ? displayName[0].toUpperCase() : "?";
//     return Drawer(
//       child: Padding(
//         padding: const EdgeInsets.only(top: 40),
//         child: Column(
//           children: [
//             CircleAvatar(
//               radius: 60,
//               child: Text(
//                 "$firstLetter",
//                 style: TextStyle(
//                   fontSize: 40,
//                   fontWeight: FontWeight.w800,
//                 ),
//               ),
//             ),
//             const SizedBox(height: 20),
//             Text(
//               "$displayName",
//               style: TextStyle(
//                 fontSize: 20,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//             const SizedBox(height: 5),
//             Text(
//               "$email",
//               style: TextStyle(
//                 fontSize: 16,
//                 color: Colors.grey[700],
//               ),
//             ),
//             const SizedBox(height: 15),
//             SizedBox(
//               height: 45,
//               width: 120,
//               child: ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.blueGrey,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                 ),
//                 onPressed: () {},
//                 child: const Text(
//                   "Edit",
//                   style: TextStyle(color: Colors.white),
//                 ),
//               ),
//             ),
//             const Spacer(),
//             Column(
//               children: [
//                 IconButton(
//                   onPressed: () {
//                       FirebaseAuth.instance.signOut().then((value){
//                         print("Signed Out");
//                       }
//                       );
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => const LoginRegisterScreen(),
//                       ),
//                     );
//                   },
//                   icon: const Icon(Icons.logout, color: Colors.red),
//                 ),
//                 const Text(
//                   "Logout",
//                   style: TextStyle(fontSize: 15),
//                 ),
//                 const SizedBox(height: 30),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/login.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  User? user = FirebaseAuth.instance.currentUser;

  Future<void> _editProfile(BuildContext context) async {
    String newName = user?.displayName ?? "";
    String newEmail = user?.email ?? "";

    final nameController = TextEditingController(text: newName);
    final emailController = TextEditingController(text: newEmail);

    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Edit Profile"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Username"),
            ),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: "Email"),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () async {
              try {
                // Update display name
                await user?.updateDisplayName(nameController.text);

                // If email changed, send verification
                if (emailController.text != user?.email) {
                  await user?.verifyBeforeUpdateEmail(emailController.text);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        "Verification email sent to new address. Please verify to complete update.",
                      ),
                    ),
                  );
                }

                // Force reload user data immediately
                await FirebaseAuth.instance.currentUser?.reload();
                user = FirebaseAuth.instance.currentUser;

                // Update UI
                setState(() {});

                if (context.mounted) Navigator.pop(context);
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Error updating profile: $e")),
                );
              }
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    String displayName = user?.displayName ?? "User";
    String email = user?.email ?? "No email";
    String firstLetter =
        displayName.isNotEmpty ? displayName[0].toUpperCase() : "?";

    return Drawer(
      child: Padding(
        padding: const EdgeInsets.only(top: 40),
        child: Column(
          children: [
            CircleAvatar(
              radius: 60,
              child: Text(
                "$firstLetter",
                style: const TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              displayName,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              email,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[700],
              ),
            ),
            const SizedBox(height: 15),
            SizedBox(
              height: 45,
              width: 120,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueGrey,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () => _editProfile(context),
                child: const Text(
                  "Edit",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
            const Spacer(),
            Column(
              children: [
                IconButton(
                  onPressed: () async {
                    await FirebaseAuth.instance.signOut();
                    if (context.mounted) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginRegisterScreen(),
                        ),
                      );
                    }
                  },
                  icon: const Icon(Icons.logout, color: Colors.red),
                ),
                const Text(
                  "Logout",
                  style: TextStyle(fontSize: 15),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
