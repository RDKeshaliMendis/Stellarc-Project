import 'package:flutter_test/flutter_test.dart';
import 'package:stellarc/models/apod_model.dart'; 

void main() {

  // test 1 check valid JSON parsing
  test('should create ApodModel from valid JSON', () {

    // arrange
    final Map<String, dynamic> json = {
      "title": "Galaxy",
      "explanation": "A beautiful galaxy",
      "date": "2024-01-01",
      "media_type": "image",
      "url": "https://example.com/image.jpg",
      "copyright": "NASA"
    };

    // act
    final apod = ApodModel.fromJson(json);

    // assert
    expect(apod.title, "Galaxy");
    expect(apod.explanation, "A beautiful galaxy");
    expect(apod.date, "2024-01-01");
    expect(apod.mediaType, "image");
    expect(apod.url, "https://example.com/image.jpg");
    expect(apod.copyright, "NASA");
  });


  // test 2 - handlemissing optional field
  test('should handle missing copyright field', () {

    // arrange
    final Map<String, dynamic> json = {
      "title": "Galaxy",
      "explanation": "A beautiful galaxy",
      "date": "2024-01-01",
      "media_type": "image",
      "url": "https://example.com/image.jpg",
    };

    // act
    final apod = ApodModel.fromJson(json);

    // assert
    expect(apod.copyright, null);
  });


  // test 3 - missing all fields → defaults
  test('should use default values when fields are missing', () {

    // arrange
    final Map<String, dynamic> json = {};

    // act
    final apod = ApodModel.fromJson(json);

    // assert
    expect(apod.title, "");
    expect(apod.explanation, "");
    expect(apod.date, "");
    expect(apod.mediaType, "image");
    expect(apod.url, "");
    expect(apod.copyright, null);
  });


  // test 4 - partial JSON
  test('should parse partial JSON correctly', () {

    // arrange
    final Map<String, dynamic> json = {
      "title": "Mars",
      "url": "mars.jpg"
    };

    // act
    final apod = ApodModel.fromJson(json);

    // assert
    expect(apod.title, "Mars");
    expect(apod.url, "mars.jpg");
    expect(apod.explanation, "");
    expect(apod.date, "");
    expect(apod.mediaType, "image");
    expect(apod.copyright, null);
  });

}