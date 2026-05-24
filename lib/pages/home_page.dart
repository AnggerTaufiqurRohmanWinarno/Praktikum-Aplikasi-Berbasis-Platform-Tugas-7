import 'package:flutter/material.dart';
import '../models/anime_model.dart';
import 'detail_page.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final List<AnimeModel> animeList = [
    AnimeModel(
      title: 'Naruto',
      image: 'lib/images/naruto.jpg',
      description:
          'Anime ninja terkenal dengan karakter utama Naruto Uzumaki.',
    ),

    AnimeModel(
      title: 'One Piece',
      image: 'lib/images/one_piece.jpg',
      description:
          'Petualangan Luffy mencari harta karun legendaris One Piece.',
    ),

    AnimeModel(
      title: 'Attack on Titan',
      image: 'lib/images/attack_on_titan.jpg',
      description:
          'Anime aksi tentang perjuangan manusia melawan Titan.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Anime Favorit'),
        centerTitle: true,
      ),

      body: ListView.builder(
        itemCount: animeList.length,

        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,

                MaterialPageRoute(
                  builder: (context) => DetailPage(
                    anime: animeList[index],
                  ),
                ),
              );
            },

            child: Container(
              margin: const EdgeInsets.all(10),
              padding: const EdgeInsets.all(10),

              decoration: BoxDecoration(
                color: Colors.deepPurple.shade50,
                borderRadius: BorderRadius.circular(15),
              ),

              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),

                    child: Image.asset(
                      animeList[index].image,
                      width: 100,
                      height: 130,
                      fit: BoxFit.cover,
                    ),
                  ),

                  const SizedBox(width: 15),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,

                      children: [
                        Text(
                          animeList[index].title,

                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          animeList[index].description,

                          style: const TextStyle(
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}