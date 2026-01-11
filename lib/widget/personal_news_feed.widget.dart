import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

class PersonalNewsFeedWidget extends StatefulWidget {
  const PersonalNewsFeedWidget({super.key});

  @override
  State<PersonalNewsFeedWidget> createState() => PersonalNewsFeedState();
}

class PersonalNewsFeedState extends State<PersonalNewsFeedWidget> {
  final List<Uint8List> _feed = [];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Personal feed view
        Expanded(
          child: FutureBuilder<List<Uint8List>>(
            future: _getFeedItems(),
            builder: (context, asyncSnapshot) {
              if (!asyncSnapshot.hasData) return Text('Waiting!');

              return ListView(
                padding: EdgeInsets.all(10),
                // scrollDirection: Axis.vertical,
                children: [
                  for (var imagebytes in asyncSnapshot.data!)
                    Container(
                      height: 600,
                      margin: EdgeInsets.only(bottom: 10),
                      decoration: BoxDecoration(
                        border: Border.all(width: 2, color: Colors.black),
                      ),
                      child: Image.memory(
                        imagebytes,                         
                        fit: BoxFit.contain,                       
                        errorBuilder: (context, error, stackTrace) {
                          // Optional: fallback widget if the image fails to load
                          return const Text('Could not load image');
                        },
                      ),
                    ),
                  // ... more containers
                ],
              );
            },
          ),
        ),

        // Add content section
        SizedBox(
          width: 200,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.text_format),
                onPressed: _uploadPhoto,
                tooltip: 'Add text',
              ),
              IconButton(
                icon: const Icon(Icons.add_a_photo),
                onPressed: _uploadPhoto,
                tooltip: 'Add photo',
              ),
              IconButton(
                icon: const Icon(Icons.video_file),
                onPressed: _uploadPhoto,
                tooltip: 'Add video',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<Uint8List?> _uploadPhoto() async {
    var result = await FilePicker.platform.pickFiles();

    if (result != null) {
      setState(() {
        _feed.add(result.files.single.bytes!);
      });

      return result.files.single.bytes;
    }

    return null;
  }

  Future<List<Uint8List>> _getFeedItems() async {
    return _feed;
  }
}
