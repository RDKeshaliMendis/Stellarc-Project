import 'package:flutter_test/flutter_test.dart';
import 'package:stellarc/models/gallery_image_model.dart'; 

void main() {

  // test 1 - create object with valid data
  test('should create GalleryImageModel with correct values', () {

    
    const id = "1";
    const title = "Mars Image";
    const description = "A photo of Mars";
    const date = "2024-01-01";
    const imageUrl = "https://example.com/mars.jpg";

    final image = GalleryImageModel(
      id: id,
      title: title,
      description: description,
      date: date,
      imageUrl: imageUrl,
    );

    expect(image.id, id);
    expect(image.title, title);
    expect(image.description, description);
    expect(image.date, date);
    expect(image.imageUrl, imageUrl);
  });


  // test 2 - handle different values
  test('should handle different image data correctly', () {

    
    const id = "2";
    const title = "Moon Image";
    const description = "A photo of the Moon";
    const date = "2023-12-01";
    const imageUrl = "https://example.com/moon.jpg";

   
    final image = GalleryImageModel(
      id: id,
      title: title,
      description: description,
      date: date,
      imageUrl: imageUrl,
    );

   
    expect(image.title, "Moon Image");
    expect(image.imageUrl.contains("moon"), true);
  });

}