# Pineapple Digital Picture Frame - Flutter App

This is a simple Flutter app that works like a digital picture frame. It automatically cycles through a set of images and lets you pause or resume the slideshow whenever you want. It's a fun way to showcase your favorite pictures with smooth transitions and a polished look.

## Features

- Automatically changes images every **10 seconds**.  
- **Pause/Resume** button to control the slideshow.  
- Smooth transitions using **AnimatedContainer**.  
- Nice border, shadow, and rounded corners for a realistic frame effect.  
- Works well on both **Android** and **iOS** devices.

## How to Use

* The app will start cycling through the images you have in the `assets/` folder automatically.
* Tap the **pause/play** button to stop or start the slideshow at any time.

## Project Structure

lib/
  main.dart           # Main code for the app
assets/
  pineapplee1.jpg     # Sample images
  pineapplee2.jpg
  pineapplee3.jpg
  pineapplee4.jpg
pubspec.yaml          # Flutter dependencies

## Customization

* Add your own images in the `assets/` folder.
* Update the `imagePaths` list in `main.dart` with the new image filenames.
* You can change how fast the images rotate by modifying the `Duration` in `_startRotation()`.

## Dependencies

* Flutter SDK
* No extra packages are required—everything is built with Flutter's standard widgets.

This project is open for anyone to use.
Made with using Flut

-use ai for the solve the errors and also get idea to design the page in good layout also use for structure the code and get the new idea for the app 
