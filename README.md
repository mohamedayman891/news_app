<div align="center">

# News App

Browse the latest headlines by topic, search for articles, and switch between light and dark themes.

Built with Flutter and the News API.

</div>

## Light App Screens

<table>
  <tr>
    <td align="center"><img src="assets/screenshot/splash_light.png" width="150" alt="Splash screen, light mode"><br><sub>Splash Screen</sub></td>
    <td align="center"><img src="assets/screenshot/home_light.png" width="150" alt="Home screen, light mode"><br><sub>Home Screen</sub></td>
    <td align="center"><img src="assets/screenshot/home_drawer_light.png" width="150" alt="Navigation drawer, light mode"><br><sub>Navigation Drawer</sub></td>
    <td align="center"><img src="assets/screenshot/news_light.png" width="150" alt="News screen, light mode"><br><sub>News Screen</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="assets/screenshot/news_article_light.png" width="150" alt="Article list, light mode"><br><sub>Article List</sub></td>
    <td align="center"><img src="assets/screenshot/news_details_light.png" width="150" alt="Article details, light mode"><br><sub>Article Details</sub></td>
    <td align="center"><img src="assets/screenshot/news_search_light.png" width="150" alt="Search screen, light mode"><br><sub>Search Screen</sub></td>
    <td></td>
  </tr>
</table>

## Dark App Screens

<table>
  <tr>
    <td align="center"><img src="assets/screenshot/splash_dark.png" width="150" alt="Splash screen, dark mode"><br><sub>Splash Screen</sub></td>
    <td align="center"><img src="assets/screenshot/home_dark.png" width="150" alt="Home screen, dark mode"><br><sub>Home Screen</sub></td>
    <td align="center"><img src="assets/screenshot/home_drawer_dark.png" width="150" alt="Navigation drawer, dark mode"><br><sub>Navigation Drawer</sub></td>
    <td align="center"><img src="assets/screenshot/news_dark.png" width="150" alt="News screen, dark mode"><br><sub>News Screen</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="assets/screenshot/news_article_dark.png" width="150" alt="Article list, dark mode"><br><sub>Article List</sub></td>
    <td align="center"><img src="assets/screenshot/news_details_dark.png" width="150" alt="Article details, dark mode"><br><sub>Article Details</sub></td>
    <td align="center"><img src="assets/screenshot/news_search_dark.png" width="150" alt="Search screen, dark mode"><br><sub>Search Screen</sub></td>
    <td></td>
  </tr>
</table>

## Features

- Browse news by category and source.
- Load article headlines from the News API, with pagination for source feeds.
- Search articles by title.
- Cache sources and article pages locally with Hive for offline access to previously loaded content.
- Switch between light and dark themes from the app drawer.
- Open article links from the app.
- Responsive for all platforms.

## Tech stack

- **Flutter / Dart** for the app.
- **flutter_bloc** for state management.
- **GoRouter** for navigation.
- **Dio** for HTTP requests to News API.
- **Hive** for local caching.
- **get_it** for dependency injection.
- **cached_network_image** for article imagery.
- **animate_do** for animations.

## Architecture

The app separates presentation, business rules, and data access by feature:

- Clean Architecture
- Repository Pattern
- Dependency Injection
- Cubit State Management

```text

lib/
├── core/                 # API client, shared utilities, themes, and dependency setup
├── feature/
│   ├── home/
│   │   ├── data/         # Category data source, mapper, and repository
│   │   ├── domain/       # Category entity, repository contract, and use cases
│   │   └── ui/           # Home screen and category state management
│   ├── news/
│   │   ├── data/         # Remote/local sources, models, mappers, and repository
│   │   ├── domain/       # Article/source entities, repository contract, and use cases
│   │   └── ui/           # News, search, article widgets, and cubits
│   └── splash/           # Splash screen
└── main.dart             # App initialization and root widget
```

---

# 👨‍💻 Developer

<div align="center">

## Mohamed Ayman

**Flutter Developer**

Passionate about building modern, responsive, and scalable Flutter applications.

<p align="center">
<a href="https://github.com/mohamedayman891">
<img src="https://img.shields.io/badge/GitHub-mohamedayman891-181717?style=for-the-badge&logo=github"/>
</a>

<a href="https://www.linkedin.com/in/mohamed-ayman09">
<img src="https://img.shields.io/badge/LinkedIn-Mohamed%20Ayman-0A66C2?style=for-the-badge&logo=linkedin"/>
</a>
</p>

</div>

---
