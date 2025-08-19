import 'package:app/features/home/model/workspace_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_repository.g.dart';

/// The provider for accessing the [HomeRepository]
@riverpod
HomeRepository homeRepo(Ref ref) => HomeRepository(ref);

class HomeRepository {
  HomeRepository(this.ref);

  final Ref ref;

  Future<dynamic> getWorkSpaceData() async {
    try {
      await Future.delayed(const Duration(seconds: 1));
      var response = jsonData;
      final json = response['workspaces'] as List<dynamic>;
      return json.map((e) => WorkspaceModel.fromJson(e)).toList();
    } catch (e) {
      // throw RepositoryException(message: e.message);
    }
  }
}

var jsonData = {
  'workspaces': [
    {
      'id': '1',
      'name': 'Workspace 1',
      'location': 'Bangalore',
      'rating': '4.5',
      'reviews': '120',
      'imageUrl': 'assets/img1.png',
      'description':
          'A vibrant coworking space in the heart of the city, offering flexible workspaces, meeting rooms, and a collaborative atmosphere.',
    },
    {
      'id': '2',
      'name': 'Workspace 2',
      'location': 'Mumbai',
      'rating': '4.2',
      'reviews': '95',
      'imageUrl': 'assets/img2.png',
      'description':
          'A modern workspace with stunning sea views, equipped with private cabins, high-speed internet, and a creative community.',
    },
    {
      'id': '3',
      'name': 'Workspace 3',
      'location': 'Delhi',
      'rating': '4.7',
      'reviews': '150',
      'imageUrl': 'assets/img3.png',
      'description':
          'A premium coworking hub near Connaught Place, designed with open seating, dedicated desks, and professional event spaces.',
    },
    {
      'id': '4',
      'name': 'Workspace 4',
      'location': 'Hyderabad',
      'rating': '4.3',
      'reviews': '80',
      'imageUrl': 'assets/img1.png',
      'description':
          'A spacious coworking environment in Hitech City, offering flexible offices, modern interiors, and a collaborative culture.',
    },
  ],
};
