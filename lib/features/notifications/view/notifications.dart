import 'package:app/app/theme_x.dart';
import 'package:app/util/ui_helper.dart';
import 'package:flutter/material.dart';

class Notifications extends StatefulWidget {
  const Notifications({super.key});

  @override
  State<Notifications> createState() => _NotificationsState();
}

class _NotificationsState extends State<Notifications> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Notifications'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView.builder(
          itemCount: 5,
          itemBuilder: (context, index) => Padding(
            padding: const EdgeInsets.all(4.0),
            child: Card(
              elevation: 0.1,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Booking Confirmed', style: context.headlineMedium()),
                    verticalSpaceTiny,
                    Text(
                      'Your workspace at Innerspace Coworking is booked for Aug 20, 2025 at 10:00 AM.',
                      style: context.bodyMedium(),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Text('19-8-2025', style: context.bodySmall()),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
