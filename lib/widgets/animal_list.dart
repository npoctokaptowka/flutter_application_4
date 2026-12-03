import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import '../services/animal_service.dart';
import 'animal_details.dart';

class AnimalList extends StatefulWidget {
  const AnimalList({super.key});

  @override
  State<AnimalList> createState() => _AnimalListState();
}

class _AnimalListState extends State<AnimalList> {
  final animalService = GetIt.instance<AnimalService>();
  final controller = TextEditingController();

  List<dynamic> animals = [];
  bool isLoading = false;
  String message = 'Введите название животного';

  Future<void> searchAnimals() async {
    if (controller.text.trim().isEmpty || isLoading) {
      return;
    }

    setState(() {
      isLoading = true;
      animals = [];
      message = '';
    });

    try {
      final result = await animalService.fetchAnimals(
        controller.text.trim(),
      );

      if (!mounted) return;

      setState(() {
        animals = result;
        if (animals.isEmpty) {
          message = 'Животные не найдены';
        }
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        message = 'Ошибка загрузки данных';
      });
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(
            controller: controller,
            decoration: const InputDecoration(
              labelText: 'Название животного на английском',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.search),
            ),
            onSubmitted: (_) => searchAnimals(),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: isLoading ? null : searchAnimals,
            child: const Text('Найти'),
          ),
          const SizedBox(height: 20),
          if (isLoading)
            const CircularProgressIndicator()
          else if (animals.isEmpty)
            Text(message)
          else
            Expanded(
              child: ListView.builder(
                itemCount: animals.length,
                itemBuilder: (context, index) {
                  final animal = animals[index];

                  return Card(
                    child: ListTile(
                      leading: const Icon(Icons.pets),
                      title: Text(animal['name']),
                      trailing: const Icon(Icons.arrow_forward_ios),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => AnimalDetails(
                              animal: animal,
                            ),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}