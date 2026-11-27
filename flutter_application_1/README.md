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