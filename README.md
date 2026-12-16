
# Food Delivery App

Flutter UI implementation for the onboarding, registration, and utensils screens.

## Project Structure

```text
lib/
├── main.dart
├── all_screens.dart/
│   └── food_delivery.dart
├── onborder_screen.dart
├── login_screen.dart
├── signup_screen.dart
├── utensils_screen.dart
├── utensils_product.dart
├── data/
│   └── onborder_data.dart
├── model/
│   ├── onbordermodel.dart
│   └── product_card.dart
└── widgets/
    ├── onborder.dart
    ├── nav_bar.dart
    ├── fields.dart
    ├── register_by.dart
    └── bottn_nav_bar.dart
```

### Main Files and Screens

| File | Description |
| --- | --- |
| `main.dart` | Application entry point. |
| `all_screens.dart/food_delivery.dart` | MaterialApp configuration. |
| `onborder_screen.dart` | Onboarding pages, PageView, and navigation. |
| `login_screen.dart` | Login screen UI. |
| `signup_screen.dart` | Sign-up screen UI and phone number field. |
| `utensils_screen.dart` | Utensils product grid and search field UI. |
| `utensils_product.dart` | Product image, warranty, brand, and description UI. |

### Data and Models

| File | Description |
| --- | --- |
| `data/onborder_data.dart` | Onboarding images, titles, and descriptions. |
| `model/onbordermodel.dart` | Onboarding data model. |
| `model/product_card.dart` | Product model, product list, and product card widget. |

### Reusable Widgets

| File | Description |
| --- | --- |
| `widgets/onborder.dart` | Onboarding page layout and page indicator. |
| `widgets/nav_bar.dart` | Login and sign-up toggle switch. |
| `widgets/fields.dart` | Reusable text input field. |
| `widgets/register_by.dart` | Social registration icon UI. |
| `widgets/bottn_nav_bar.dart` | Reusable action button with text and icon. |

## Packages Used

| Package | Usage |
| --- | --- |
| [smooth_page_indicator](https://pub.dev/packages/smooth_page_indicator) | Onboarding page indicator. |
| [animated_toggle_switch](https://pub.dev/packages/animated_toggle_switch) | Login and sign-up toggle. |
| [intl_phone_field](https://pub.dev/packages/intl_phone_field) | Phone number input with country code selection. |

## Responsive Design

The UI uses LayoutBuilder, ConstrainedBox, clamp(), Flexible, Expanded, Wrap, and SingleChildScrollView to adapt to different screen sizes.

## Screenshots

### Android Screenshots

Onboarding 1 | Onboarding 2 | Onboarding 3
--- | --- | ---
<img src="screenshots/android/onboarding_1.webp" width="220" alt="Onboarding 1"> | <img src="screenshots/android/onboarding_2.webp" width="220" alt="Onboarding 2"> | <img src="screenshots/android/onboarding_3.webp" width="220" alt="Onboarding 3">

Login | Sign Up
--- | ---
<img src="screenshots/android/login.webp" width="220" alt="Login"> | <img src="screenshots/android/signup.webp" width="220" alt="Sign Up">

Utensils | Product Details
--- | ---
<img src="screenshots/android/utensils.webp" width="220" alt="Utensils"> | <img src="screenshots/android/product_details.webp" width="220" alt="Product Details">

### Web Screenshots (Chrome)

#### Onboarding 1

![Onboarding 1 on Chrome](screenshots/web/onboarding_1.webp)

#### Onboarding 2

![Onboarding 2 on Chrome](screenshots/web/onboarding_2.webp)

#### Onboarding 3

![Onboarding 3 on Chrome](screenshots/web/onboarding_3.webp)

#### Login

![Login on Chrome](screenshots/web/login.webp)

#### Sign Up

![Sign Up on Chrome](screenshots/web/signup.webp)

#### Utensils

![Utensils on Chrome](screenshots/web/utensils.webp)

#### Product Details

![Product Details on Chrome](screenshots/web/product_details.webp)
