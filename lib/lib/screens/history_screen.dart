import 'package:flutter/material.dart';
import '../services/api_service.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Calculation History')),
      body: FutureBuilder<List>(
        future: ApiService.getHistory(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) return Center(child: CircularProgressIndicator());
          if (snapshot.hasError) return Center(child: Text('Error fetching history'));
          if (!snapshot.hasData || snapshot.data!.isEmpty) return Center(child: Text('No history found'));

          final history = snapshot.data!;
          return ListView.builder(
            itemCount: history.length,
            itemBuilder: (context, index) {
              final item = history[index];
              return ListTile(
                title: Text(item['input'] ?? ''),
                trailing: Text(item['result'] ?? ''),
              );
            },
          );
        },
      ),
    );
  }
}
