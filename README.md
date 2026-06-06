# Jordan Trips Guide

Jordan Trips Guide is a Flutter tourism application that helps users explore famous places in Jordan.

## Student Information

Name: Write Your Name Here  
Course: Flutter Final Project  

## App Idea

The app displays tourism places in Jordan such as Petra, Wadi Rum, Dead Sea, Jerash, Aqaba, and Ajloun.

## Features

- Home screen
- Places list screen
- Details screen
- Saved places screen
- About/Profile screen
- Bottom Navigation Bar
- ListView.builder from a list of model objects
- Search by name, city, or category
- Filter by category
- Passing data from list screen to details screen
- Asset images and network images
- google_fonts package
- url_launcher package
- Unique feature: saving favorite places

## Project Structure

```text
lib/
  main.dart
  models/
    place_model.dart
    category_model.dart
  controllers/
    place_controller.dart
  screens/
    home_screen.dart
    places_screen.dart
    details_screen.dart
    saved_screen.dart
    about_screen.dart
  widgets/
    place_card.dart
assets/
  images/
```

## OOP Concepts Used

1. Encapsulation: place information is stored inside PlaceModel using fields such as title, description, category, city, images, and rating.
2. Abstraction: PlaceController hides the data management logic and provides simple methods such as filterPlaces, toggleSaved, and findById.

## Packages Used

- google_fonts: used to improve app text style.
- url_launcher: used to open Google Maps location links.

## Screenshots

### Home Screen
![Home](screenshots/home.png)

### Places Screen
![Places](screenshots/places.png)

### Details Screen
![Details](screenshots/details.png)


### About Screen
![About](screenshots/about.png)

## How to Run

```bash
flutter pub get
flutter run
```

## Discussion Notes

- ListView.builder is used in PlacesScreen and SavedScreen.
- Data comes from PlaceController.
- The selected PlaceModel is passed to DetailsScreen using Navigator.push and constructor parameters.
- Assets are registered in pubspec.yaml under assets/images/.




## Live Discussion Preparation

I can explain the folder structure, models, controller, ListView.builder, navigation, packages, assets, and OOP concepts used in this project.


## Final Note

This project is ready for discussion and presentation.
