# AI log

This file is part of my assignment submission. I have recorded how AI helped me during development, what problems I faced, and what I learned.

## Week 5

Entry 1 is required this week. Step 8 of the handout tells you what to do.

### Entry 1: two solutions, compared

- **The prompt (or a summary of it):** I asked AI to help me compare two solutions for the Roznamcha application.
- **What the AI produced:** AI provided two possible approaches and explained their differences.
- **What was wrong or missing, and how I found it:** I checked both solutions against the assignment requirements and existing tests.
- **What I changed:** I selected the solution that matched the project requirements and worked correctly with the existing application.
- **One thing I learned:** Comparing different solutions helps me understand which approach is more suitable.

## Week 6

Entry 1 is required this week. Steps 6 and 7 of the handout tell you what to do.

### Entry 1: a model class from JSON, checked with a test

- **The prompt (or a summary of it):** I asked AI to create a Dart Weather model that reads temperature and its unit from Open-Meteo JSON data.
- **What the AI produced:** AI provided a factory constructor using nested JSON maps to extract the temperature and unit.
- **What was wrong or missing, and how I found it:** Initially, I pasted the factory constructor outside the Weather class. Dart showed syntax errors. I identified the problem from the error messages.
- **What I changed:** I replaced the file with a complete Weather class and tested it using the provided test and my own Lahore weather response.
- **One thing I learned:** A factory constructor belongs inside its class, and JSON data can be converted into Dart model objects using fromJson.
## Week 7

### Entry 1: one notifier and three layers

- **The prompt (or a summary of it):** I asked AI for help implementing a shared EntriesNotifier and organizing the app into data, logic, and UI layers.
- **What the AI produced:** AI provided code for loading, adding, updating, and deleting diary entries through the notifier.
- **What was wrong or missing, and how I found it:** Some tests failed because the Home Screen and entry form were not properly connected to the notifier. I identified the issues by running the Flutter tests.
- **What I changed:** I updated the notifier, Home Screen, and entry form. I also fixed the weather test import and checked the app on my phone.
- **One thing I learned:** A shared ChangeNotifier helps keep multiple screens updated when data changes.

