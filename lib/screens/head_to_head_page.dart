import 'package:flutter/material.dart';
import '../services/api_service.dart';

class HeadToHeadPage extends StatefulWidget {
  const HeadToHeadPage({super.key});

  @override
  State<HeadToHeadPage> createState() => _HeadToHeadPageState();
}

class _HeadToHeadPageState extends State<HeadToHeadPage> {
  final ApiService apiService = ApiService();
  late Future<Map<String, dynamic>> _futureData;

  @override
  void initState() {
    super.initState();
    _futureData = apiService.fetchHeadToHead();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Head to Head")),
      body: FutureBuilder<Map<String, dynamic>>(
        future: _futureData,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData) {
            return const Center(child: Text("No data found"));
          }

          final data = snapshot.data!;
          final responseList = data["response"] as List;

          return ListView.builder(
            itemCount: responseList.length,
            itemBuilder: (context, index) {
              final fixture = responseList[index];

              final date = fixture["fixture"]["date"] ?? "N/A";
              final homeTeam = fixture["teams"]["home"]["name"] ?? "Home";
              final awayTeam = fixture["teams"]["away"]["name"] ?? "Away";
              final goalsHome = fixture["goals"]["home"] ?? 0;
              final goalsAway = fixture["goals"]["away"] ?? 0;

              return ListTile(
                title: Text("$homeTeam vs $awayTeam"),
                subtitle: Text("Date: $date"),
                trailing: Text("$goalsHome - $goalsAway"),
              );
            },
          );
        },
      ),
    );
  }
}
