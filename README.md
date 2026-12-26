












https://github.com/user-attachments/assets/639f9d5c-8e93-470f-a77a-73257646cb71

# Food Delivery App
A Flutter UI project for browsing food categories, discovering restaurants, exploring menus, customizing meals, viewing kitchen utensils and managing delivery addresses.

**Project stage:** UI and navigation prototype. The gallery documents **27 screens and UI states** captured on an Android phone, including the three onboarding pages, both phone verification states and the collapsed and expanded meal states.

## Table of Contents

- [Features](#features)
- [User Navigation](#user-navigation)
- [Project Structure](#project-structure)
- [Main Files and Screens](#main-files-and-screens)
- [Data and Models](#data-and-models)
- [Reusable Widgets](#reusable-widgets)
- [Packages Used](#packages-used)
- [Responsive Design](#responsive-design)
- [Getting Started](#getting-started)
- [Android Screenshots](#android-screenshots)
- [Current Scope](#current-scope)

## Features

- Splash screen and three onboarding pages.
- Login, sign-up and phone verification UI.
- Home screen with categories, offers and search entry points.
- Category browsing and restaurant discovery.
- Restaurant details, menu, search and information/options bottom sheets.
- Meal customization with side items, drink selection and ingredient quantities.
- Utensils catalog and product details.
- Saved-address selection, edit-address sheet and interactive map display.
- Shared bottom navigation for Home and Discover.

## User Navigation

| Flow | Navigation |
| --- | --- |
| Introduction | Splash → Onboarding 1 → 2 → 3 → Authentication |
| Sign-up | Sign Up → Phone Verification → Filled Verification → Main navigation |
| Login | Login → Main navigation → Home |
| Browse | Home → All Categories / Category Page / Search |
| Discover | Home → Discover tab → Discover Search / Restaurant |
| Restaurant | Restaurant → Full Menu / Restaurant Search / More Options / More Info |
| Meal | Restaurant Menu → Meal Collapsed → Expand sections (Meal Full) → Edit Add On |
| Utensils | Home → Utensils → Product Details |
| Delivery | Home → Change Location → Edit Address → Pin Location → Location Map |

## Project Structure

The following tree highlights the main source folders and the files used by the screens documented below.

```text
lib/
├── main.dart
├── onborder_screen.dart
├── login_screen.dart
├── signup_screen.dart
├── phone_verification_screen.dart
├── phone_verification_filled_screen.dart
├── home_screen.dart
├── all_categories.dart
├── category_page.dart
├── search_screen.dart
├── utensils_screen.dart
├── utensils_product.dart
├── all_screens.dart/
│   ├── food_delivery.dart
│   ├── splash_screen.dart
│   ├── bottom_nav_bar_screen.dart
│   ├── discover_screen.dart
│   ├── discover_search_screen.dart
│   ├── restaurant_screen.dart
│   ├── restaurant_search_screen.dart
│   ├── resturant_menu.dart
│   ├── meal_collapsed.dart
│   ├── edit_add_on.dart
│   ├── change_location.dart
│   ├── edit_address.dart
│   └── location.dart
├── data/
│   └── onborder_data.dart
├── model/
├── widgets/
└── custom_widgets/

assets/
screenshots/
└── android/
```

## Main Files and Screens

| File (relative to lib/) | Description |
| --- | --- |
| `main.dart` | Application entry point. |
| `all_screens.dart/food_delivery.dart` | MaterialApp configuration and theme. |
| `all_screens.dart/splash_screen.dart` | Startup screen and timed transition. |
| `onborder_screen.dart` | Onboarding PageView, indicators and navigation. |
| `login_screen.dart` | Login UI. |
| `signup_screen.dart` | Account registration UI. |
| `phone_verification_screen.dart` | Initial phone-code entry UI. |
| `phone_verification_filled_screen.dart` | Filled verification state and continue action. |
| `all_screens.dart/bottom_nav_bar_screen.dart` | Main tab navigation. |
| `home_screen.dart` | Home, category links, search and delivery address. |
| `all_categories.dart` | Category grid and category search. |
| `category_page.dart` | Category-specific food/restaurant listing. |
| `search_screen.dart` | General search and recent items UI. |
| `all_screens.dart/discover_screen.dart` | Restaurant discovery map-style UI. |
| `all_screens.dart/discover_search_screen.dart` | Discovery search and recommended items. |
| `all_screens.dart/restaurant_screen.dart` | Restaurant overview and links to menus and details. |
| `all_screens.dart/restaurant_search_screen.dart` | Restaurant search and popular keywords UI. |
| `all_screens.dart/resturant_menu.dart` | Full restaurant menu and category controls. |
| `all_screens.dart/meal_collapsed.dart` | Collapsed and expanded meal customization states. |
| `all_screens.dart/edit_add_on.dart` | Add-on selection and save UI. |
| `utensils_screen.dart` | Utensils catalog and product grid. |
| `utensils_product.dart` | Product image, brand, warranty and description. |
| `all_screens.dart/change_location.dart` | Saved and recent address selection sheet. |
| `all_screens.dart/edit_address.dart` | Address form and delivery preferences. |
| `all_screens.dart/location.dart` | FlutterMap display with OpenStreetMap tiles. |

## Data and Models

| File (relative to lib/) | Description |
| --- | --- |
| `data/onborder_data.dart` | Onboarding images, titles and descriptions. |
| `model/onbordermodel.dart` | Onboarding data model. |
| `model/product_card.dart` | Reusable product card. |
| `model/category_data.dart` | Restaurant category data. |
| `model/items_data.dart` | Restaurant item data. |
| `model/recommended_items_data.dart` | Recommended items data. |
| `custom_widgets.dart/menu_model.dart` | Menu item data/model. |

## Reusable Widgets

| File (relative to lib/) | Description |
| --- | --- |
| `widgets/onborder.dart` | Onboarding page layout. |
| `widgets/nav_bar.dart` | Login and sign-up toggle. |
| `widgets/fields.dart` | Reusable input field. |
| `widgets/tel_fildes.dart` | Phone number field. |
| `widgets/register_by.dart` | Social sign-in icon UI. |
| `widgets/bottn_nav_bar.dart` | Shared action button with callback. |
| `widgets/category_item_HomeScreen.dart` | Home category item. |
| `widgets/see_all_circle_HomeScreen.dart` | See-all category control. |
| `widgets/trending_card_HomeScreen.dart` | Home promotional card. |
| `widgets/recent_SearchScreen_tile.dart` | Recent search result tile. |
| `custom_widgets.dart/category_container.dart` | Category selection control. |
| `custom_widgets.dart/items_container.dart` | Restaurant item UI. |
| `custom_widgets.dart/discover_container_item.dart` | Discover restaurant card. |
| `custom_widgets.dart/more_info_bottom_sheet.dart` | Restaurant information sheet. |
| `custom_widgets.dart/more_option_bottom_sheet.dart` | Restaurant options sheet. |
| `custom_widgets.dart/menu_costom.dart` | Menu item widget. |
| `custom_widgets.dart/bottom_custom.dart` | Favourite and Add to Bag controls. |
| `custom_widgets.dart/long_container.dart` | Reusable labelled action control. |

## Packages Used

| Package | Usage |
| --- | --- |
| [smooth_page_indicator](https://pub.dev/packages/smooth_page_indicator) | Page indicator for onboarding. |
| [animated_toggle_switch](https://pub.dev/packages/animated_toggle_switch) | Animated login and sign-up toggle. |
| [intl_phone_field](https://pub.dev/packages/intl_phone_field) | International phone number field and country selection. |
| [flutter_map](https://pub.dev/packages/flutter_map) | Map rendering in the address/location flow. |
| [latlong2](https://pub.dev/packages/latlong2) | Geographic coordinates for the map. |
| [google_maps_flutter](https://pub.dev/packages/google_maps_flutter) | Declared map dependency; the documented Location screen uses flutter_map. |
| [cupertino_icons](https://pub.dev/packages/cupertino_icons) | Additional icon package declared in the project. |


The interface uses Flutter layout constraints and reusable widgets instead of relying only on fixed screen widths.

| Technique | Purpose |
| --- | --- |
| MediaQuery | Read the available screen dimensions. |
| LayoutBuilder | Adapt layout based on parent constraints. |
| ConstrainedBox and clamp() | Keep dimensions within useful bounds where used. |
| Flexible and Expanded | Share available space and help prevent horizontal overflow. |
| FittedBox | Scale content within available space. |
| Wrap | Allow suitable groups of items to move onto another line. |
| SingleChildScrollView and ListView | Make longer content scrollable. |
| GridView | Display catalog and menu items in a structured layout. |
| SafeArea | Keep content clear of system UI where applied. |

The screenshots are from Android; responsiveness at other screen sizes still requires testing.

## Getting Started

Install Flutter and the required platform SDK, and use a Java version compatible with the project's Gradle wrapper.

```bash
git clone https://github.com/hend51547-byte/Food_Delivery.git
cd Food_Delivery
flutter pub get
flutter devices
flutter run
```

For the development branch, switch to `m_shamel` after cloning if needed. Avoid changing project-wide Gradle versions solely to fix a local JDK mismatch.

## Android Screenshots

The following 27 screenshots were captured from the running Android application and arranged by feature and user journey. Collapsed/expanded meal and empty/filled verification are intentionally documented as separate UI states.


### Launch & Onboarding


Splash Screen | Onboarding 1
--- | ---
<img src="screenshots/android/splash.webp" width="220" alt="Splash Screen"> | <img src="screenshots/android/onboarding_1.webp" width="220" alt="Onboarding 1">


Onboarding 2 | Onboarding 3
--- | ---
<img src="screenshots/android/onboarding_2.webp" width="220" alt="Onboarding 2"> | <img src="screenshots/android/onboarding_3.webp" width="220" alt="Onboarding 3">


### Authentication


Login | Sign Up
--- | ---
<img src="screenshots/android/login.webp" width="220" alt="Login"> | <img src="screenshots/android/signup.webp" width="220" alt="Sign Up">


Phone Verification | Phone Verification Filled
--- | ---
<img src="screenshots/android/phone_verification.webp" width="220" alt="Phone Verification"> | <img src="screenshots/android/phone_verification_filled.webp" width="220" alt="Phone Verification Filled">


### Home, Categories & Search


Home | All Categories | Category Page
--- | --- | ---
<img src="screenshots/android/home.webp" width="220" alt="Home"> | <img src="screenshots/android/all_categories.webp" width="220" alt="All Categories"> | <img src="screenshots/android/category_page.webp" width="220" alt="Category Page">


Search | Discover | Discover Search
--- | --- | ---
<img src="screenshots/android/search.webp" width="220" alt="Search"> | <img src="screenshots/android/discover.webp" width="220" alt="Discover"> | <img src="screenshots/android/discover_search.webp" width="220" alt="Discover Search">


### Restaurant & Menu


Restaurant | Restaurant Menu | Restaurant Search
--- | --- | ---
<img src="screenshots/android/restaurant.webp" width="220" alt="Restaurant"> | <img src="screenshots/android/restaurant_menu.webp" width="220" alt="Restaurant Menu"> | <img src="screenshots/android/restaurant_search.webp" width="220" alt="Restaurant Search">


Restaurant More Options | Restaurant More Info
--- | ---
<img src="screenshots/android/restaurant_more_options.webp" width="220" alt="Restaurant More Options"> | <img src="screenshots/android/restaurant_more_info.webp" width="220" alt="Restaurant More Info">


### Meal Customization


Meal Collapsed | Meal Full | Edit Add On
--- | --- | ---
<img src="screenshots/android/meal_collapsed.webp" width="220" alt="Meal Collapsed"> | <img src="screenshots/android/meal_full.webp" width="220" alt="Meal Full"> | <img src="screenshots/android/edit_add_on.webp" width="220" alt="Edit Add On">


### Utensils


Utensils | Product Details
--- | ---
<img src="screenshots/android/utensils.webp" width="220" alt="Utensils"> | <img src="screenshots/android/product_details.webp" width="220" alt="Product Details">


### Delivery Address & Location


Change Location | Edit Address | Location Map
--- | --- | ---
<img src="screenshots/android/change_location.webp" width="220" alt="Change Location"> | <img src="screenshots/android/edit_address.webp" width="220" alt="Edit Address"> | <img src="screenshots/android/location.webp" width="220" alt="Location Map">


## Current Scope

- All 27 documented screens and UI states were reached in the Android app.
- This is a UI/navigation prototype, not a completed food-ordering service.
- Real authentication/OTP, backend integration, order processing, cart persistence and saved GPS coordinates are not confirmed by these screenshots.
- Drivethru, Orders and Profile are navigation placeholders in the reviewed implementation; they are not counted in the 27 screenshots.
- Additional testing should cover input validation, navigation edge cases and smaller displays.

## Team Project

Built collaboratively with Flutter and Dart using Git branches and pull requests.
