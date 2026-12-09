import 'package:flutter/material.dart';
import '../services/meal_api.dart';
import '../widgets/common.dart';

class AreasScreen extends StatefulWidget {
  final MealApi api;
  final ValueChanged<String> openArea;
  const AreasScreen({super.key, required this.api, required this.openArea});
  @override
  State<AreasScreen> createState() => _AreasScreenState();
}

class _AreasScreenState extends State<AreasScreen> {
  late Future<List<String>> areas;
  @override
  void initState() { super.initState(); areas = widget.api.areas(); }
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Explore by area')), body:
    FutureBuilder<List<String>>(future: areas, builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
      if (snapshot.hasError) return ErrorPanel(retry: () => setState(() => areas = widget.api.areas()));
      final items = snapshot.data ?? [];
      if (items.isEmpty) return const EmptyPanel(icon: Icons.public, title: 'No areas found', message: 'Try again later.');
      return ListView.separated(padding: const EdgeInsets.all(16), itemCount: items.length, separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, i) => ListTile(leading: const Icon(Icons.public), title: Text(items[i]), trailing: const Icon(Icons.chevron_right), onTap: () => widget.openArea(items[i])));
    }));
}
