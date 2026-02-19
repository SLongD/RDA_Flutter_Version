import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_start/Model/album.dart';
import 'package:flutter_start/extensions/date_format_extension.dart';
import 'package:http/http.dart' as http;


// const String _baseUrl = 'http://localhost:9090/api/categories';

Future<List<Album>> fetchAlbums() async {
  final response = await http.get(Uri.parse('http://localhost:9090/api/categories'));

  if (response.statusCode == 200) {
    final decoded = jsonDecode(response.body);
    if (decoded is List) {
      return decoded
          .map((e) => Album.fromJson(e as Map<String, dynamic>))
          .toList();
    }
    if (decoded is Map<String, dynamic>) {
      return [Album.fromJson(decoded)];
    }
    throw const FormatException('Unexpected API response shape');
  } else {
    throw Exception('Failed to load categories: ${response.statusCode}');
  }
}

class TestAPi extends StatefulWidget {
  const TestAPi({super.key});

  @override
  State<TestAPi> createState() => _TestAPIState();
}

class _TestAPIState extends State<TestAPi> {
  late Future<List<Album>> futureAlbums;

  @override
  void initState() {
    super.initState();
    futureAlbums = fetchAlbums();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Attendance / Categories'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: FutureBuilder<List<Album>>(
          future: futureAlbums,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline, size: 48, color: Colors.red[300]),
                    const SizedBox(height: 16),
                    Text(
                      'Error: ${snapshot.error}',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.red[700]),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        futureAlbums = fetchAlbums();
                        // setState(() {
                          
                        // });
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }
            final list = snapshot.data ?? [];
            if (list.isEmpty) {
              return const Center(child: Text('No categories found'));
            }
            return ListView.builder(
              itemCount: list.length,
              itemBuilder: (context, index) {
                final album = list[index];
                return AttendanceCardItem(album: album);
              },
            );
          },
        ),
      ),
    );
  }
}

class AttendanceCardItem extends StatelessWidget {
  const AttendanceCardItem({super.key,required this.album});

  final Album album;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: Colors.white, 
      surfaceTintColor: Colors.black,
      borderOnForeground: false,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
      
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    album.name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        
                        const SizedBox(height: 4),
                        Text(
                          album.createdAt.toFormattedDate,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[800],
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          "Check-In",
                          style: TextStyle(
                            fontSize: 16,
                            color: const Color.fromARGB(255, 78, 129, 225),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        // Text(
                        //   album.isActive ? 'Active' : 'Inactive',
                        //   style: TextStyle(
                        //     fontSize: 12,
                        //     color: album.isActive ? Colors.green : Colors.red,
                        //     fontWeight: FontWeight.bold,
                        //   ),
                        // ),
                      ],
                    ),
                    const Spacer(), 
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        
                        const SizedBox(height: 4),
                        Text(
                          album.updatedAt.toFormattedDate,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[800],
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          "Check-out",
                          style: TextStyle(
                            fontSize: 16,
                            color: const Color.fromARGB(255, 78, 129, 225),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        // Text(
                        //   album.isActive ? 'Active' : 'Inactive',
                        //   style: TextStyle(
                        //     fontSize: 12,
                        //     color: album.isActive ? Colors.green : Colors.red,
                        //     fontWeight: FontWeight.bold,
                        //   ),
                        // ),
                      ],
                    ),
                  ],
                )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


