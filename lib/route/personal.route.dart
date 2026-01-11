import 'package:collaborate_app/route/base.route.dart';
import 'package:collaborate_app/widget/personal_news_feed.widget.dart';
import 'package:flutter/material.dart';

class PersonalRouteWidget extends StatefulWidget {
  const PersonalRouteWidget({super.key});

  @override
  State<PersonalRouteWidget> createState() => PersonalRouteState();
}

class PersonalRouteState extends State<PersonalRouteWidget> {
  @override
  Widget build(BuildContext context) {
    return BaseRouteWidget(
      child: Container(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            // Avatar
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: CircleAvatar(
                    radius: 50,
                    backgroundColor:
                        Colors.brown, // Shown if image fails or while loading
                    backgroundImage: NetworkImage(
                      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ4Q8Oln3CJXbyAfQDV-yyuQBdnCHdfUDxq6Q&s',
                    ), // Example network image
                    child: Text(
                      'Person Avatar', // Fallback text if no image is provided
                      style: TextStyle(fontSize: 40, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),

            // News feed
            Expanded(child: PersonalNewsFeedWidget()),
          ],
        ),
      ),
    );
  }
}
