import 'package:flutter/material.dart';
import '../models/anime_model.dart';

class DetailPage extends StatefulWidget {
  final AnimeModel anime;

  const DetailPage({super.key, required this.anime});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  TextEditingController reviewController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.anime.title),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Image.network(
                widget.anime.image,
                height: 250,
              ),
              SizedBox(height: 20),
              Text(
                widget.anime.title,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 15),
              Text(
                widget.anime.description,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 30),

              // Form sederhana
              TextField(
                controller: reviewController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Masukkan review anime',
                  hintText: 'Anime ini sangat seru...',
                ),
              ),

              SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text('Review Berhasil'),
                      content: Text(
                        'Review kamu:\n${reviewController.text}',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text('OK'),
                        )
                      ],
                    ),
                  );
                },
                child: Text('Kirim Review'),
              )
            ],
          ),
        ),
      ),
    );
  }
}