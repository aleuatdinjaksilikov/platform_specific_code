# Flutter Platform Channel Example

This project demonstrates how to use **Platform Channels** in Flutter to communicate with native Android code.

## Technologies Used

* Flutter
* Kotlin (Android)
* Platform Channels

## Features

### MethodChannel

The app uses **MethodChannel** to retrieve the **battery level percentage** from the native Android side.

Flutter calls a method implemented in Android, and the native code returns the current battery level of the device.

### EventChannel

The app uses **EventChannel** to receive the **current time** from the native Android side as a stream of events.

The native Android code continuously sends time updates, and Flutter listens to these events.

## Purpose of the Project

The purpose of this project is to demonstrate how Flutter applications can interact with native Android functionality using Platform Channels.

