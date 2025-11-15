import 'package:flutter/material.dart';
import '../models/contact_model.dart';
import '../widgets/contact_card.dart';

class ContactListScreen extends StatefulWidget {
  const ContactListScreen({super.key});

  @override
  State<ContactListScreen> createState() => _ContactListScreenState();
}

class _ContactListScreenState extends State<ContactListScreen> {
  final List<Contact> contacts = [
    Contact(
      name: "Ahmad Rizki",
      phone: "+62 812-3456-7890",
      status: ContactStatus.online,
      avatar: "👨",
    ),
    Contact(
      name: "Siti Aminah",
      phone: "+62 813-9876-5432",
      status: ContactStatus.away,
      avatar: "👩",
    ),
    Contact(
      name: "Budi Santoso",
      phone: "+62 811-2233-4455",
      status: ContactStatus.offline,
      avatar: "👨‍💼",
    ),
    Contact(
      name: "Maya Sari",
      phone: "+62 817-5566-7788",
      status: ContactStatus.online,
      avatar: "👩‍🎓",
    ),
    Contact(
      name: "Rizky Pratama",
      phone: "+62 814-6677-8899",
      status: ContactStatus.online,
      avatar: "👦",
    ),
    Contact(
      name: "Dewi Lestari",
      phone: "+62 815-9988-7766",
      status: ContactStatus.away,
      avatar: "👩‍🏫",
    ),
    Contact(
      name: "Joko Widodo",
      phone: "+62 816-1122-3344",
      status: ContactStatus.offline,
      avatar: "👨‍🌾",
    ),
    Contact(
      name: "Ani Wijaya",
      phone: "+62 818-4433-2211",
      status: ContactStatus.online,
      avatar: "👩‍💻",
    ),
  ];

  bool _isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: _isDarkMode ? _darkTheme : _lightTheme,
      home: Scaffold(
        backgroundColor: _isDarkMode ? Colors.grey[900] : Colors.grey[50],
        appBar: AppBar(
          title: const Text('Daftar Kontak'),
          backgroundColor: _isDarkMode ? Colors.grey[800] : Colors.blue[700],
          foregroundColor: Colors.white,
          elevation: 0,
          actions: [
            // ✅ BONUS: Dark Mode Toggle
            IconButton(
              icon: Icon(_isDarkMode ? Icons.light_mode : Icons.dark_mode),
              onPressed: () {
                setState(() {
                  _isDarkMode = !_isDarkMode;
                });
              },
            ),
          ],
        ),
        body: ListView.builder(
          padding: const EdgeInsets.all(16.0),
          itemCount: contacts.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: ContactCard(
                contact: contacts[index],
                onCallPressed: () => _showCallDialog(context, contacts[index]),
              ),
            );
          },
        ),
        // ✅ Floating Action Button untuk tambah kontak
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Text('Fitur tambah kontak akan datang!'),
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
              ),
            );
          },
          backgroundColor: _isDarkMode ? Colors.blue[600] : Colors.blue[700],
          child: const Icon(Icons.person_add, color: Colors.white),
        ),
      ),
    );
  }

  // ✅ UX: Dialog konfirmasi panggilan
  void _showCallDialog(BuildContext context, Contact contact) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
          ),
          title: Row(
            children: [
              CircleAvatar(
                backgroundColor: contact.status.lightColor,
                child: Text(contact.avatar),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Panggil ${contact.name}?',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      contact.phone,
                      style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
            ],
          ),
          content: Text(
            'Apakah Anda ingin melakukan panggilan ke ${contact.name}?',
            style: const TextStyle(fontSize: 16),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                _showCallingSnackbar(context, contact);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.phone, size: 18),
                  SizedBox(width: 6),
                  Text('Panggil'),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  // ✅ UX: Snackbar feedback
  void _showCallingSnackbar(BuildContext context, Contact contact) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(Icons.phone, color: Colors.white),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Memanggil ${contact.name}',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(contact.phone, style: TextStyle(fontSize: 12)),
                ],
              ),
            ),
          ],
        ),
        backgroundColor: Colors.green[600],
        duration: const Duration(seconds: 3),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        action: SnackBarAction(
          label: 'Tutup',
          textColor: Colors.white,
          onPressed: () {},
        ),
      ),
    );
  }

  // ✅ BONUS: Dark Theme
  final ThemeData _darkTheme = ThemeData(
    primarySwatch: Colors.blue,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: Colors.grey[900],
    cardColor: Colors.grey[800],
    dialogTheme: DialogThemeData(backgroundColor: Colors.grey[800]),
  );

  final ThemeData _lightTheme = ThemeData(
    primarySwatch: Colors.blue,
    brightness: Brightness.light,
    scaffoldBackgroundColor: Colors.grey[50],
  );
}
