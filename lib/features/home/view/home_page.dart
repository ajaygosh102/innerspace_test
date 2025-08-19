import 'package:app/app/palette.dart';
import 'package:app/app/theme_x.dart';
import 'package:app/features/home/controller/home_controller.dart';
import 'package:app/features/home/view/details_page.dart';
import 'package:app/util/ui_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  TextEditingController searchController = TextEditingController();
  String searchQuery = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(4.0),
          child: Column(
            children: [
              verticalSpaceMedium,
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextField(
                  controller: searchController,
                  onChanged: (value) {
                    setState(() {
                      searchQuery = value.toLowerCase();
                    });
                    ref
                        .read(homeControllerProvider.notifier)
                        .getData(keyWord: searchQuery);
                  },
                  decoration: InputDecoration(
                    hintText: 'Search by name or location',
                    hintStyle: context.bodyMedium(),
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    filled: true,
                    fillColor: Palette.chipBg,
                  ),
                ),
              ),

              verticalSpaceSmall,
              Expanded(
                child: Consumer(
                  builder: (context, ref, child) {
                    final res = ref.watch(homeControllerProvider);
                    return res.when(
                      loading: () =>
                          const Center(child: CupertinoActivityIndicator()),
                      error: (err) => Center(child: Text('Error: $err')),
                      success: (data) {
                        return ListView.builder(
                          itemCount: data.length,
                          itemBuilder: (context, index) => Padding(
                            padding: const EdgeInsets.all(2.0),
                            child: InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => DetailsPage(
                                      workspaceModel: data[index],
                                    ),
                                  ),
                                );
                              },
                              child: Card(
                                elevation: 0.5,
                                child: Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            data[index].name ?? '',
                                            style: context.titleMedium(),
                                          ),
                                          verticalSpaceTiny,
                                          Text(
                                            data[index].location ?? '',
                                            style: context.bodyMedium(),
                                          ),
                                          Text(
                                            '${data[index].rating} - ${data[index].rating} reviews',
                                            style: context.bodySmall(),
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        height: 70,
                                        child: AspectRatio(
                                          aspectRatio: 260 / 140,
                                          child: Image.asset(
                                            data[index].imageUrl ?? '',
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
