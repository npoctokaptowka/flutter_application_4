import 'package:flutter/material.dart';

class AnimalDetails extends StatelessWidget {
  final Map<String, dynamic> animal;

  const AnimalDetails({super.key, required this.animal});

  @override
  Widget build(BuildContext context) {
    final characteristics = animal['characteristics'] ?? {};
    final taxonomy = animal['taxonomy'] ?? {};

    return Scaffold(
      appBar: AppBar(
        title: Text(animal['name']),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Icon(Icons.pets, size: 80),
          Center(
            child: Text(
              animal['name'],
              style: const TextStyle(fontSize: 26),
            ),
          ),
          const SizedBox(height: 20),
          ListTile(
            title: const Text('Научное название'),
            subtitle: Text(taxonomy['scientific_name'] ?? 'Нет данных'),
          ),
          ListTile(
            title: const Text('Семейство'),
            subtitle: Text(taxonomy['family'] ?? 'Нет данных'),
          ),
          ListTile(
            title: const Text('Среда обитания'),
            subtitle: Text(characteristics['habitat'] ?? 'Нет данных'),
          ),
          ListTile(
            title: const Text('Питание'),
            subtitle: Text(characteristics['diet'] ?? 'Нет данных'),
          ),
          ListTile(
            title: const Text('Продолжительность жизни'),
            subtitle: Text(characteristics['lifespan'] ?? 'Нет данных'),
          ),
          ListTile(
            title: const Text('Вес'),
            subtitle: Text(characteristics['weight'] ?? 'Нет данных'),
          ),
        ],
      ),
    );
  }
}