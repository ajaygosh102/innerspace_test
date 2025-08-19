class WorkspaceModel {
  final String? id;
  final String? name;
  final String? location;
  final String? rating;
  final String? reviews;
  final String? imageUrl;
  final String? description;
  final bool? isBooked;

  const WorkspaceModel({
    this.id,
    this.name,
    this.location,
    this.rating,
    this.reviews,
    this.imageUrl,
    this.description,
    this.isBooked,
  });

  factory WorkspaceModel.fromJson(Map<String, dynamic> json) {
    return WorkspaceModel(
      id: json['id'] as String?,
      name: json['name'] as String?,
      location: json['location'] as String?,
      rating: json['rating'] as String?,
      reviews: json['reviews'] as String?,
      imageUrl: json['imageUrl'] as String?,
      description: json['description'] as String?,
      isBooked: json['isBooked'] as bool?,
    );
  }
}
