import 'package:flutter/material.dart';
import '../utils/local_storage.dart';
import 'login.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final line1Ctrl = TextEditingController();
  final line2Ctrl = TextEditingController();

  List<String> addresses = [];
  String? user;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  @override
  void dispose() {
    line1Ctrl.dispose();
    line2Ctrl.dispose();
    super.dispose();
  }

  Future<void> _loadUserData() async {
    user = await LocalStorage.getCurrentUser();
    if (user == null) return;

    addresses = await LocalStorage.getAddressesForUser(user!);
    setState(() {});
  }

  // ➕ ADD ADDRESS
  void _addAddress() async {
    final line1 = line1Ctrl.text.trim();
    final line2 = line2Ctrl.text.trim();

    if (line1.isEmpty && line2.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Enter at least one address line"),
        ),
      );
      return;
    }

    String address;
    if (line1.isNotEmpty && line2.isNotEmpty) {
      address = "$line1\n$line2";
    } else {
      address = line1.isNotEmpty ? line1 : line2;
    }

    addresses.add(address);
    await LocalStorage.saveAddressesForUser(user!, addresses);

    line1Ctrl.clear();
    line2Ctrl.clear();
    setState(() {});
  }

  // 🗑️ DELETE ADDRESS
  void _deleteAddress(int index) async {
    addresses.removeAt(index);
    await LocalStorage.saveAddressesForUser(user!, addresses);
    setState(() {});
  }

  // ✏️ EDIT ADDRESS
  void _editAddress(int index) {
    final controller =
        TextEditingController(text: addresses[index]);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Address"),
        content: TextField(
          controller: controller,
          maxLines: 3,
          decoration: const InputDecoration(
            hintText: "Edit address",
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () async {
              final updated = controller.text.trim();
              if (updated.isEmpty) return;

              addresses[index] = updated;
              await LocalStorage.saveAddressesForUser(
                  user!, addresses);

              Navigator.pop(context);
              setState(() {});
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await LocalStorage.logout();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                    builder: (_) => const LoginScreen()),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(
              controller: line1Ctrl,
              decoration:
                  const InputDecoration(labelText: "Address Line 1"),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: line2Ctrl,
              decoration:
                  const InputDecoration(labelText: "Address Line 2"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _addAddress,
              child: const Text("Done"),
            ),
            const SizedBox(height: 30),

            // 📋 ADDRESS LIST
            Expanded(
              child: addresses.isEmpty
                  ? const Center(
                      child: Text("No addresses added"),
                    )
                  : ListView.builder(
                      itemCount: addresses.length,
                      itemBuilder: (_, i) => Card(
                        child: ListTile(
                          title: Text(addresses[i]),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit),
                                onPressed: () => _editAddress(i),
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                                onPressed: () => _deleteAddress(i),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}