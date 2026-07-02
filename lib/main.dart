import 'package:flutter/material.dart';

void main() {
  runApp(const PlantShopApp());
}

class PlantShopApp extends StatelessWidget {
  const PlantShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tienda de Plantas',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
        useMaterial3: true,
      ),
      home: const PlantShopScreen(),
    );
  }
}

class Plant {
  final String name;
  final double price;
  final String imageUrl;
  bool disponible;

  Plant({
    required this.name,
    required this.price,
    this.imageUrl = '',
    required this.disponible,
  });
}

class PlantShopScreen extends StatefulWidget {
  const PlantShopScreen({super.key});

  @override
  State<PlantShopScreen> createState() => _PlantShopScreenState();
}

class _PlantShopScreenState extends State<PlantShopScreen> {
  final List<Plant> _plants = [
    Plant(
      name: 'Manzanilla',
      price: 12.00,
      imageUrl: 'https://loremflickr.com/200/200/chamomile,plant',
      disponible: true,
    ),
    Plant(
      name: 'Cactus',
      price: 8.00,
      imageUrl: 'https://loremflickr.com/200/200/cactus,plant',
      disponible: false,
    ),
    Plant(
      name: 'Manzana',
      price: 20.50,
      imageUrl: 'https://loremflickr.com/200/200/apple,tree',
      disponible: true,
    ),
    Plant(
      name: 'Pera',
      price: 18.75,
      imageUrl: 'https://loremflickr.com/200/200/pear,tree',
      disponible: false,
    ),
    Plant(
      name: 'Ruda',
      price: 10.00,
      imageUrl: 'https://loremflickr.com/200/200/rue,herb',
      disponible: true,
    ),
  ];

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  bool _newPlantDisponible = true;

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  void _addPlant() {
    final String name = _nameController.text.trim();
    final String priceText = _priceController.text.trim();

    if (name.isEmpty || priceText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Completa nombre y precio')),
      );
      return;
    }

    final double? price = double.tryParse(priceText);
    if (price == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('El precio debe ser un número válido')),
      );
      return;
    }

    setState(() {
      _plants.add(
        Plant(
          name: name,
          price: price,
          imageUrl:
          'https://picsum.photos/seed/${DateTime.now().millisecondsSinceEpoch}/200/200',
          disponible: _newPlantDisponible,
        ),
      );
    });

    _nameController.clear();
    _priceController.clear();
    _newPlantDisponible = true;

    Navigator.of(context).pop();
  }

  void _showAddPlantDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Añadir nueva planta'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        labelText: 'Nombre de la planta',
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _priceController,
                      keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                      decoration: const InputDecoration(
                        labelText: 'Precio (Bs.)',
                        prefixText: '\$ ',
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('¿Disponible?'),
                        Switch(
                          value: _newPlantDisponible,
                          onChanged: (value) {
                            setDialogState(() {
                              _newPlantDisponible = value;
                            });
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    _nameController.clear();
                    _priceController.clear();
                    Navigator.of(context).pop();
                  },
                  child: const Text('Cancelar'),
                ),
                ElevatedButton(
                  onPressed: _addPlant,
                  child: const Text('Guardar'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tienda de Plantas'),
        backgroundColor: Colors.green[700],
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: _plants.length,
        itemBuilder: (context, index) {
          final plant = _plants[index];
          return PlantCard(plant: plant);
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddPlantDialog,
        backgroundColor: Colors.green[700],
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

class PlantCard extends StatelessWidget {
  final Plant plant;

  const PlantCard({super.key, required this.plant});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                plant.imageUrl,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  width: 80,
                  height: 80,
                  color: Colors.green[100],
                  child: const Icon(Icons.local_florist, color: Colors.green),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    plant.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Bs. ${plant.price.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                    ),
                  ),
                  const SizedBox(height: 6),
                  if (plant.disponible)
                    const Chip(
                      label: Text(
                        'Disponible',
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
                      backgroundColor: Colors.green,
                      visualDensity: VisualDensity.compact,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    )
                  else
                    const Chip(
                      label: Text(
                        'Agotado',
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
                      backgroundColor: Colors.red,
                      visualDensity: VisualDensity.compact,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}