import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Music Playlist App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: MusicPlaylistScreen(),
    );
  }
}

class MusicPlaylistScreen extends StatefulWidget {
  @override
  _MusicPlaylistScreenState createState() => _MusicPlaylistScreenState();
}

class _MusicPlaylistScreenState extends State<MusicPlaylistScreen> {
  final List<Map<String, String>> songs = [
    {'title': 'Shape of You', 'artist': 'Ed Sheeran'},
    {'title': 'Blinding Lights', 'artist': 'The Weeknd'},
    {'title': 'Levitating', 'artist': 'Dua Lipa'},
    {'title': 'Uptown Funk', 'artist': 'Bruno Mars'},
  ];

  String? selectedSongTitle;

  void _onPlayPressed(BuildContext context, String title, String artist) {
    String message;

    if (selectedSongTitle == title) {
      message = 'Now playing $title!';
    } else {
      selectedSongTitle = title;
      message = 'You selected $title by $artist.';
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Music Playlist'),
      ),
      body: ListView.builder(
        itemCount: songs.length,
        itemBuilder: (context, index) {
          final song = songs[index];
          final title = song['title']!;
          final artist = song['artist']!;

          return Card(
            margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: ListTile(
              leading: Icon(Icons.music_note),
              title: Text(title),
              subtitle: Text(artist),
              trailing: ElevatedButton(
                onPressed: () => _onPlayPressed(context, title, artist),
                child: Text('Play'),
              ),
            ),
          );
        },
      ),
    );
  }
}
