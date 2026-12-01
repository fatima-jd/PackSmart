import 'package:flutter/material.dart';
import 'item.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Item> items = [
    Item(name: 'Passport', category: 'Documents'),
    Item(name: 'T-shirt', category: 'Clothes'),
    Item(name: 'Charger', category: 'Electronics'),
    Item(name: 'Toothbrush', category: 'Personal Care'),
    Item(name: 'Medicine', category: 'Medicine'),
  ];

  final List<String> categories = [
    'Documents',
    'Clothes',
    'Electronics',
    'Personal Care',
    'Medicine',
    'Other',
  ];

  String search = '';
  String selectedCategory = 'All';

  IconData categoryIcon(String category) {
    switch (category) {
      case 'Documents':
        return Icons.description_outlined;
      case 'Clothes':
        return Icons.checkroom;
      case 'Electronics':
        return Icons.devices;
      case 'Personal Care':
        return Icons.spa_outlined;
      case 'Medicine':
        return Icons.medical_services_outlined;
      default:
        return Icons.inventory_2_outlined;
    }
  }

  Color categoryColor(String category) {
    switch (category) {
      case 'Documents':
        return Colors.blue;
      case 'Clothes':
        return Colors.orange;
      case 'Electronics':
        return Colors.purple;
      case 'Personal Care':
        return Colors.teal;
      case 'Medicine':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  void itemDialog({Item? item}) {
    String name = item?.name ?? '';
    String category = item?.category ?? 'Other';

    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, updateDialog) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
              title: Text(
                item == null ? 'Add Item' : 'Edit Item',
              ),
              content: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextFormField(
                      initialValue: name,
                      decoration: const InputDecoration(
                        labelText: 'Item Name',
                        prefixIcon: Icon(Icons.luggage),
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (value) {
                        name = value;
                      },
                      validator: (value) {
                        if (value == null ||
                            value.trim().isEmpty) {
                          return 'Enter an item name';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      value: category,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'Category',
                        border: OutlineInputBorder(),
                      ),
                      items: categories.map((value) {
                        return DropdownMenuItem(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                      onChanged: (value) {
                        updateDialog(() {
                          category = value!;
                        });
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                  },
                  child: const Text('Cancel'),
                ),
                FilledButton(
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      setState(() {
                        if (item == null) {
                          items.add(
                            Item(
                              name: name.trim(),
                              category: category,
                            ),
                          );
                        } else {
                          item.name = name.trim();
                          item.category = category;
                        }
                      });

                      Navigator.pop(dialogContext);
                    }
                  },
                  child: Text(
                    item == null ? 'Add' : 'Save',
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void deleteItem(Item item) {
    setState(() {
      items.remove(item);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Item deleted successfully'),
      ),
    );
  }

  void resetItems() {
    setState(() {
      for (var item in items) {
        item.isPacked = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    int total = items.length;

    int packed = items
        .where((item) => item.isPacked)
        .length;

    int remaining = total - packed;

    double progress = total == 0
        ? 0.0
        : packed / total;

    List<Item> filteredItems = items.where((item) {
      bool matchesSearch = item.name
          .toLowerCase()
          .contains(search.toLowerCase());

      bool matchesCategory =
          selectedCategory == 'All' ||
              item.category == selectedCategory;

      return matchesSearch && matchesCategory;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFEAF5FF),

      appBar: AppBar(
        backgroundColor: const Color(0xFF0D47A1),
        foregroundColor: Colors.white,
        title: const Row(
          children: [
            Icon(Icons.luggage, size: 30),
            SizedBox(width: 10),
            Text(
              'PackSmart',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(width: 8),
            Icon(Icons.flight_takeoff),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Reset packing',
            onPressed: resetItems,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),

      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              'assets/background.jpeg',
            ),
            fit: BoxFit.cover,
            opacity: 0.35,
          ),
        ),

        child: SafeArea(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(18),

                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF0D47A1),
                      Color(0xFF42A5F5),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius:
                  BorderRadius.circular(25),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),

                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Ready for your trip?',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Icon(
                          Icons.flight_takeoff,
                          color: Colors.white,
                          size: 35,
                        ),
                      ],
                    ),

                    const SizedBox(height: 5),

                    const Text(
                      'Pack smart. Travel better.',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),

                    const SizedBox(height: 18),

                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Packing Progress',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '${(progress * 100).round()}%',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    ClipRRect(
                      borderRadius:
                      BorderRadius.circular(15),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 12,
                        backgroundColor: Colors.white30,
                        color: Colors.greenAccent,
                      ),
                    ),

                    const SizedBox(height: 18),

                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceAround,
                      children: [
                        counter(
                          'Total',
                          total,
                          Icons.luggage,
                        ),
                        counter(
                          'Packed',
                          packed,
                          Icons.check_circle_outline,
                        ),
                        counter(
                          'Remaining',
                          remaining,
                          Icons.hourglass_empty,
                        ),
                      ],
                    ),

                    if (total > 0 && packed == total)
                      const Padding(
                        padding: EdgeInsets.only(top: 12),
                        child: Text(
                          'All packed! Enjoy your trip!',
                          style: TextStyle(
                            color: Colors.greenAccent,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                ),
                child: TextField(
                  onChanged: (value) {
                    setState(() {
                      search = value;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'Search items...',
                    prefixIcon: const Icon(
                      Icons.search,
                      color: Color(0xFF0D47A1),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius:
                      BorderRadius.circular(25),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              SizedBox(
                height: 45,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                  ),
                  children: [
                    'All',
                    ...categories,
                  ].map((category) {
                    return Padding(
                      padding:
                      const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(category),
                        backgroundColor: Colors.white,
                        selectedColor:
                        const Color(0xFFBBDEFB),
                        selected:
                        selectedCategory == category,
                        onSelected: (value) {
                          setState(() {
                            selectedCategory = category;
                          });
                        },
                      ),
                    );
                  }).toList(),
                ),
              ),

              const Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(
                      Icons.checklist,
                      color: Color(0xFF0D47A1),
                      size: 27,
                    ),
                    SizedBox(width: 8),
                    Text(
                      'My Packing List',
                      style: TextStyle(
                        color: Color(0xFF0D47A1),
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: filteredItems.isEmpty
                    ? const Center(
                  child: Text(
                    'No items found',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
                    : ListView.builder(
                  padding:
                  const EdgeInsets.fromLTRB(
                    16, 0, 16, 90,
                  ),
                  itemCount: filteredItems.length,
                  itemBuilder: (context, index) {
                    Item item = filteredItems[index];

                    Color color =
                    categoryColor(item.category);

                    return Card(
                      color: Colors.white,
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius.circular(18),
                      ),
                      margin: const EdgeInsets.only(
                        bottom: 10,
                      ),

                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor:
                          color.withOpacity(0.15),
                          child: Icon(
                            categoryIcon(item.category),
                            color: color,
                          ),
                        ),

                        title: Text(
                          item.name,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            decoration: item.isPacked
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                          ),
                        ),

                        subtitle: Text(item.category),

                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Checkbox(
                              value: item.isPacked,
                              activeColor: Colors.green,
                              onChanged: (value) {
                                setState(() {
                                  item.isPacked = value!;
                                });
                              },
                            ),

                            PopupMenuButton<String>(
                              onSelected: (value) {
                                if (value == 'edit') {
                                  itemDialog(item: item);
                                } else {
                                  deleteItem(item);
                                }
                              },
                              itemBuilder: (context) => [
                                const PopupMenuItem(
                                  value: 'edit',
                                  child: Row(
                                    children: [
                                      Icon(Icons.edit),
                                      SizedBox(width: 8),
                                      Text('Edit'),
                                    ],
                                  ),
                                ),
                                const PopupMenuItem(
                                  value: 'delete',
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.delete,
                                        color: Colors.red,
                                      ),
                                      SizedBox(width: 8),
                                      Text('Delete'),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),

      floatingActionButton:
      FloatingActionButton.extended(
        backgroundColor: const Color(0xFF0D47A1),
        foregroundColor: Colors.white,
        onPressed: () {
          itemDialog();
        },
        icon: const Icon(Icons.add),
        label: const Text(
          'Add Item',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget counter(
      String title,
      int number,
      IconData icon,
      ) {
    return Column(
      children: [
        Icon(
          icon,
          color: Colors.white,
          size: 25,
        ),
        const SizedBox(height: 5),
        Text(
          '$number',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 23,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          title,
          style: const TextStyle(
            color: Colors.white70,
          ),
        ),
      ],
    );
  }
}