# Santos_mobprogAY2627

A new Flutter project.

# Laboratory Activity 0: Flutter Installation and Project Setup

**Name:** Vin Stephen S. Santos
**Section:** [Your Section]
**Date:** November 24, 2026

## Laboratory Discussion

**1. What challenges did you encounter while installing or configuring Flutter?**
While setting up the Flutter development environment and initializing my project in Visual Studio Code, I encountered several Android SDK and virtual device configuration hurdles[cite: 1, 4]. Specifically, attempting to provision a target device initially triggered the `avdmanager is missing from the Android SDK` error because the Android SDK Command-line Tools (`cmdline-tools`) package was not yet installed[cite: 1, 2, 3]. Navigating Android Studio's updated interface to locate the SDK Manager also required checking the SDK directory path manually[cite: 2, 3].

**2. Did you encounter any errors when running flutter doctor or launching your project?**
Yes[cite: 4]. After resolving the missing `avdmanager` issue and restarting Visual Studio Code, I encountered a secondary error stating `No suitable Android AVD system images are available`[cite: 4]. Once I configured a Medium Phone virtual device, launching it resulted in an emulator connection failure (`Failed to launch Medium Phone: Error: Emulator didn't connect with...`)[cite: 5, 7]. Additionally, `lib/main.dart` initially contained an incorrect `package:material_ui/material_ui.dart` import that needed to be replaced with `package:flutter/material.dart`, and workspace platform targets had to be enabled[cite: 1, 7].

**3. How did you resolve installation, dependency, SDK, or device-related issues?**
I diagnosed the missing tools by inspecting the local SDK folder (`C:\Users\Stephen\AppData\Local\Android\Sdk`) in File Explorer and opening Android Studio's SDK Tools settings[cite: 2, 3]. From there, I installed **Android SDK Command-line Tools (latest)** and restarted Visual Studio Code so the Flutter extension could detect the updated SDK[cite: 2, 3]. Next, I opened Android Studio's Device Manager to download a compatible system image and configure the `Medium Phone` virtual device[cite: 5, 6]. To handle emulator connection delays, I used Device Manager's cold-boot option, checked system virtualization, and noted VS Code's alternative workspace targets (`Enable web` and `Enable windows`)[cite: 7].

**4. How did resolving these issues improve your understanding of the Flutter toolchain, and what best practices will you adopt for future development?**
Working through these roadblocks clarified that Flutter does not run as an isolated tool; instead, it relies directly on external platform SDKs, system images, environment paths, and active ADB/emulator bridges to build and deploy applications[cite: 2, 3, 4, 7]. For future development tasks, I will adopt best practices such as running `flutter doctor` before coding, pre-installing essential SDK tools and system images ahead of lab sessions, restarting IDEs and terminals after environment updates, and keeping backup deployment targets—like a physical Android device with USB debugging enabled or web/desktop targets—ready for faster testing[cite: 8].

## Lab Activity 2A: List Widgets
 
### 1. Managing Posts and Notifications Efficiently

To keep the codebase modular, scalable, and easy to maintain, I separated the UI components from the screen layouts and used dynamic list rendering rather than hardcoding repetitive widgets:
 
* **Reusable Custom Widgets:** Instead of repeating UI code for every post and notification row, I created standalone, parameterized widget components (`NewsfeedCard` / `NotificationItem`) that accept dynamic properties such as user names, post titles, captions/descriptions, and icons.

* **Dynamic List Rendering with `ListView.builder`:** Both the newsfeed and notification screens store their sample entries in structured `List>` collections and render them using `ListView.builder`. This ensures that items are built lazily on demand as the user scrolls, keeping memory usage low and making it effortless to add or update entries.

* **Responsive Sizing with `flutter_screenutil`:** All padding, margins, icon sizes, and font dimensions use responsive units (`.w`, `.h`, `.sp`, `.r`) so the layout scales consistently across different Android screen sizes without manual recalculations.

* **Unified Navigation via `PageView` and `BottomNavigationBar`:** Managing the Newsfeed and Notification screens inside a `PageView` synced with a `BottomNavigationBar` allows smooth switching between tabs while keeping each screen's logic isolated in its own file.
 
---
 
### 2. Accomplishing the Enhancements, Challenges Encountered, and Solutions

During development and enhancement of the application, I encountered several technical and structural challenges and resolved them as follows:
 
* **Challenge 1: Repository & Folder Hierarchy Conflicts in Git**

  * *Issue:* Initializing Git at the root workspace (`Santos_mobprogAY2627`) while the Flutter project resided inside a nested subfolder (`flutter_application_1`) caused terminal path errors (`No pubspec.yaml file found`) and nested Git tracking conflicts.

  * *Solution:* I removed the conflicting inner `.git` directory so version control is managed cleanly from the root repository, and standardized running Flutter CLI commands (`flutter pub get`, `flutter run`) inside `flutter_application_1` while executing Git commands (`git add`, `git commit`, `git push`) from the root folder.
 
* **Challenge 2: Tab Navigation Showing a Blank Screen on Switch**

  * *Issue:* After implementing `NotificationScreen`, tapping the notification bell icon in the bottom navigation bar transitioned to an empty view instead of displaying the notifications list.

  * *Solution:* I traced the issue to an unlinked placeholder widget in `HomeScreen`'s `PageView` children list, imported `notification_screen.dart`, and mapped `NotificationScreen` directly to index `1` of both the `PageView` and `BottomNavigationBar`.
 
* **Challenge 3: Dart Type Syntax and Widget Immutability Errors**

  * *Issue:* Declaring the notification sample list inside a `StatelessWidget` initially triggered Dart immutability and generic type bracket syntax errors (`List>`).

  * *Solution:* I refactored the data collection into a `static const` list with clean type inference (`static const _notifications = [...]`), resolving analyzer errors and keeping the widget strictly immutable.
 
* **Challenge 4: Matching the Reference Layout with Multiple Sample Entries**

  * *Issue:* Ensuring all 10 custom notification samples matched the required visual hierarchy (leading profile avatar, bold sender name, post title, italicized description, trailing menu icon, and bottom divider) without overflow or spacing issues.

  * *Solution:* I structured each row using a `Row` containing a `CircleAvatar`, an `Expanded` `Column` with `CrossAxisAlignment.start` to prevent text overflow, and a trailing `IconButton`, wrapped in a bottom-bordered `Container`.
 