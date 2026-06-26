# Shop Demo

A small, static **e-commerce** example app built with Flutter.

## Features

- **Login screen** with **Facebook** and **Google** options that gate the app
  (simulated sign-in for the demo).
- **Product catalogue** in a responsive grid, loaded from **network image URLs**
  (works with any Google / CDN image link).
- **Category filter** chips.
- **Product detail** page.
- **Shopping cart** with quantity steppers, live item-count badge, subtotal and a
  mock checkout.
- State management with [`provider`](https://pub.dev/packages/provider).

## Run it

```bash
flutter pub get

# Web (easiest to preview)
flutter run -d chrome

# Windows desktop
flutter run -d windows

# Android device/emulator
flutter run -d <device-id>
```

A production web bundle builds with:

```bash
flutter build web
```

## Project layout

A **feature-first** structure: shared building blocks live in `core/`, `data/`
and `shared/`; each user-facing feature owns its screens, widgets and state.

```
lib/
  main.dart                       # Entry point — runApp(ShopApp)
  app.dart                        # ShopApp: providers + theme + router + AuthGate
  core/                           # Cross-cutting building blocks
    constants/app_colors.dart     #   brand colours
    constants/app_strings.dart    #   user-facing copy (easy to localise later)
    theme/app_theme.dart          #   MaterialApp theme
    routing/app_routes.dart       #   route name constants
    routing/app_router.dart       #   onGenerateRoute → screens
    utils/cart_feedback.dart      #   shared "added to cart" snackbar
  data/                           # Models + data sources
    models/product.dart, cart_item.dart, app_user.dart
    repositories/product_repository.dart   # catalogue source (swap for an API)
  features/                       # One folder per feature
    auth/    providers/ + screens/   # Facebook login + session
    catalog/ screens/ + widgets/     # product grid + detail + card
    cart/    providers/ + screens/   # cart state + cart/checkout screen
  shared/
    widgets/network_image_box.dart   # reusable network image (loading/error)
```

### Where to make common changes

| Want to…                         | Edit                                             |
|----------------------------------|--------------------------------------------------|
| Change products / images         | `data/repositories/product_repository.dart`      |
| Re-skin colours / theme          | `core/constants/app_colors.dart`, `core/theme/`  |
| Edit on-screen text              | `core/constants/app_strings.dart`                |
| Add a screen / route             | `core/routing/app_routes.dart` + `app_router.dart` |
| Add a feature                    | new folder under `features/`                     |

## Using your own images

The catalogue lives in `_demoProducts` inside
[product_repository.dart](lib/data/repositories/product_repository.dart). Each
item's `imageUrl` is just a network URL — drop in any Google-hosted image link
(e.g. `https://lh3.googleusercontent.com/...`) or your own CDN.

## Wiring up real Facebook login

The demo simulates the sign-in. To make it real:

1. Add the package: `flutter pub add flutter_facebook_auth`
2. Register a Facebook App and configure the native Android/iOS projects
   (App ID, client token, OAuth redirect) per the package docs.
3. Replace the body of `signInWithFacebook()` in
   [auth_provider.dart](lib/features/auth/providers/auth_provider.dart) with the
   real `FacebookAuth.instance.login()` call (a ready-to-paste snippet is in the
   method's doc comment).

## Note on tests

`flutter test` may fail to launch on machines where Windows **Application Control**
blocks `flutter_tester.exe` — that's an OS policy, not a code issue. The app builds
and runs normally (`flutter analyze` is clean, `flutter build web` succeeds).
"# example-ecommerce-flutter" 
