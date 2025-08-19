import 'package:app/app/palette.dart';
import 'package:app/app/theme_x.dart';
import 'package:app/features/home/model/workspace_model.dart';
import 'package:app/util/ui_helper.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class DetailsPage extends StatefulWidget {
  const DetailsPage({super.key, this.workspaceModel});

  final WorkspaceModel? workspaceModel;

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  List imageUrls = [
    "https://picsum.photos/400/400?random=1",
    "https://picsum.photos/400/400?random=2",
    "https://picsum.photos/400/400?random=3",
    "https://picsum.photos/400/400?random=4",
  ];

  final List<Map<String, dynamic>> items = [
    {"label": "WiFi", "icon": Icons.wifi},
    {"label": "Parking", "icon": Icons.local_parking},
    {"label": "Coffee", "icon": Icons.local_cafe_outlined},
    {"label": "AC", "icon": Icons.ac_unit},
    {"label": "Meeting Rooms", "icon": Icons.meeting_room},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.workspaceModel?.name ?? ''),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            CarouselSlider(
              options: CarouselOptions(
                height: 200,
                enlargeCenterPage: true,
                autoPlay: true,
                aspectRatio: 16 / 9,
                autoPlayCurve: Curves.linear,
                enableInfiniteScroll: true,
                autoPlayAnimationDuration: const Duration(milliseconds: 800),
                viewportFraction: 1,
              ),
              items: imageUrls.map((url) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    url,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                );
              }).toList(),
            ),
            verticalSpaceMedium,
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.workspaceModel?.name ?? '',
                    style: context.titleMedium(),
                  ),
                  verticalSpaceSX,
                  Text(
                    widget.workspaceModel?.description ?? '',
                    style: context.bodyMedium(),
                  ),
                  verticalSpaceMedium,

                  ///Amenities Section
                  Text('Amenities', style: context.titleMedium()),
                  verticalSpaceSX,
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: items.map((item) {
                      return Chip(
                        backgroundColor: Palette.chipBg,
                        avatar: Icon(
                          item["icon"],
                          size: 18,
                          color: Colors.black,
                        ),
                        label: Text(item["label"]),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                          side: BorderSide(width: 0, color: Palette.chipBg),
                        ),
                      );
                    }).toList(),
                  ),

                  ///operating hours section
                  verticalSpaceMedium,
                  Text('Operating Hours', style: context.titleMedium()),
                  verticalSpaceMedium,
                  Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            flex: 4,
                            child: Text(
                              'Monday to Friday',
                              style: context.bodyMedium(),
                            ),
                          ),
                          horizontalSpaceMedium,
                          Expanded(
                            flex: 6,
                            child: Text(
                              '9 AM - 5 PM',
                              style: context.bodyMedium(),
                            ),
                          ),
                        ],
                      ),
                      verticalSpaceSX,
                      horizontalDivider,
                    ],
                  ),

                  verticalSpaceSmall,
                  Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            flex: 4,
                            child: Text('Sunday', style: context.bodyMedium()),
                          ),
                          horizontalSpaceMedium,
                          Expanded(
                            flex: 6,
                            child: Text('Closed', style: context.bodyMedium()),
                          ),
                        ],
                      ),
                      verticalSpaceSX,
                      horizontalDivider,
                    ],
                  ),
                  verticalSpaceMedium,
                  verticalSpaceSmall,

                  ///booking button
                  Center(
                    child: ElevatedButton(
                      onPressed: () {
                        bookNow();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Palette.primary,
                        padding: const EdgeInsets.symmetric(
                          vertical: 12,
                          horizontal: 24,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text('Book Now', style: context.titleMedium()),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void bookNow() async {
    // select a date
    DateTime? selectedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(), // today
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (selectedDate == null) return;

    //  Select a time
    TimeOfDay? selectedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (selectedTime == null) return;

    //  Combine date and time
    final DateTime bookingDateTime = DateTime(
      selectedDate.year,
      selectedDate.month,
      selectedDate.day,
      selectedTime.hour,
      selectedTime.minute,
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Booking Confirmed'),
        content: Text(
          'You have booked for ${bookingDateTime.toLocal().toString()}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
