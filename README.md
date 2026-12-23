# Recipe Finder

## Project Idea

Recipe Finder is a Flutter application that helps users find
recipes, view ingredients and cooking instructions, and save
their favorite meals.

## Main Features

- Create an account.
- Login and logout.
- Search for recipes.
- Browse different types of meals.
- View recipe images, ingredients and instructions.
- Save and view favorite recipes.

## Database

The application uses Firebase Authentication for user accounts
and Cloud Firestore to store favorite recipes for each user.

## API

The application uses TheMealDB API to get real recipe data.

https://www.themealdb.com/api.php

## Object Oriented Programming

The Recipe class represents recipe data, including the ID,
name, image, ingredients and cooking instructions.

The application is divided into separate classes and files.

## How to Run

1. Install Flutter and Android Studio.
2. Download or clone the project.
3. Configure Firebase if needed.
4. Open the project in Android Studio.
5. Run the following commands:

```bash
flutter pub get
flutter run -d chrome
```

## Technologies

- Flutter
- Dart
- Firebase Authentication
- Cloud Firestore
- REST API