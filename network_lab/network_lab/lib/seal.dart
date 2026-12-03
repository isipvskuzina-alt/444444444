import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'lolkek.dart';
import 'wel.dart';

class Seal extends StatefulWidget {
  const Seal({super.key});

  @override
  State<Seal> createState() => _SealState();
}

class _SealState extends State<Seal> {
  final wel = GetIt.I<Wel>();
  final controller = TextEditingController();

  List<Lolkek> lolkekList = [];
  bool loading = false;
  String? error;

  Future<void> search() async {
    final text = controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      loading = true;
      error = null;
    });

    try {
      final result = await wel.search(text);
      setState(() => lolkekList = result);
    } on DioException catch (e) {
      setState(() {
        lolkekList = [];
        error = 'Ошибка сети: ${e.response?.statusCode ?? e.message}';
      });
    } finally {
      setState(() => loading = false);
    }
  }

  void openDetails(Lolkek lolkek) {
    showModalBottomSheet(
      context: context,
      builder: (_) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(lolkek.name,
                style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text('Научное название: ${lolkek.scientificName ?? '-'}'),
            Text('Класс: ${lolkek.animalClass ?? '-'}'),
            Text('Ареал: ${lolkek.locations.join(', ')}'),
            Text('Питание: ${lolkek.diet ?? '-'}'),
            Text('Среда обитания: ${lolkek.habitat ?? '-'}'),
            Text('Продолжительность жизни: ${lolkek.lifespan ?? '-'}'),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Поиск животных')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration:
                        const InputDecoration(hintText: 'Например: fox'),
                    onSubmitted: (_) => search(),
                  ),
                ),
                IconButton(onPressed: search, icon: const Icon(Icons.search)),
              ],
            ),
            const SizedBox(height: 16),
            if (loading) const CircularProgressIndicator(),
            if (error != null) Text(error!),
            Expanded(
              child: ListView.builder(
                itemCount: lolkekList.length,
                itemBuilder: (_, i) {
                  final lolkek = lolkekList[i];
                  return ListTile(
                    title: Text(lolkek.name),
                    subtitle: Text(lolkek.scientificName ?? ''),
                    onTap: () => openDetails(lolkek),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
