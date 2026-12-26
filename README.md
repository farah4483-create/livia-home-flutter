

\# LIVIA HOME



\## Project Overview



LIVIA HOME is a mobile shopping application developed

using Flutter and Dart for browsing furniture, kitchen

accessories, and home decorations.



The application provides a modern, user-friendly

interface with secure authentication, dynamic product

data, bilingual support, and light and dark themes.



This project was developed as a final project for the

Mobile Application Development course at the

Libyan International University (LIU).



\## Application Features



\- Splash Screen

\- Onboarding Screens

\- User Registration

\- Email and Password Authentication

\- Google Sign-In

\- Firebase Authentication

\- Dynamic Product Catalog

\- REST API Integration

\- Product Search

\- Category Filtering

\- Product Details by ID

\- Product Ratings and Stock Availability

\- Loading Indicators

\- Error Handling and Retry

\- Pull-to-Refresh

\- Arabic and English Language Support

\- Light and Dark Mode

\- User Account Information

\- Secure Logout

\- Responsive User Interface



\## Technologies Used



| Technology | Purpose |

|---|---|

| Flutter | Mobile application development |

| Dart | Programming language |

| Firebase Authentication | User authentication |

| Google Sign-In | Google account authentication |

| Provider | State management |

| HTTP | REST API communication |

| DummyJSON | Dynamic product data |

| Easy Localization | Arabic and English support |

| Android Studio | Development environment |

| Git and GitHub | Version control |



\## API Integration



The application uses the DummyJSON REST API to

retrieve product information dynamically.



Base URL:



https://dummyjson.com



API Endpoints:



\- GET /products

\- GET /products/{id}



Product information includes:



\- Product ID

\- Product title

\- Description

\- Price

\- Category

\- Thumbnail and images

\- Rating

\- Stock availability



Product details are retrieved using the unique

product ID.



Product data and prices are demonstration data

provided by DummyJSON.



\## State Management



The application uses Provider and ChangeNotifier

to manage application state.



\### ProductProvider



\- Fetches products from the API.

\- Retrieves product details by ID.

\- Manages loading and error states.

\- Handles product search and category filtering.



\### AuthProvider



\- Manages user authentication.

\- Handles account registration.

\- Supports email and password login.

\- Supports Google Sign-In.

\- Handles logout and authentication loading states.



\### SettingsProvider



\- Manages light and dark themes.

\- Handles language switching.



\### PasswordVisibilityProvider



\- Manages password visibility independently

&#x20; for each password field.



State updates are handled using notifyListeners().

No setState calls are used in the lib directory.



\## Project Structure



&#x20;   lib/

&#x20;   ├── models/

&#x20;   │   └── product\_model.dart

&#x20;   ├── services/

&#x20;   │   └── api\_service.dart

&#x20;   ├── providers/

&#x20;   │   ├── auth\_provider.dart

&#x20;   │   ├── product\_provider.dart

&#x20;   │   └── settings\_provider.dart

&#x20;   ├── pages/

&#x20;   │   ├── splash\_page.dart

&#x20;   │   ├── onboarding\_page.dart

&#x20;   │   ├── login\_page.dart

&#x20;   │   ├── signup\_page.dart

&#x20;   │   ├── home\_page.dart

&#x20;   │   ├── product\_details\_page.dart

&#x20;   │   └── settings\_page.dart

&#x20;   ├── widgets/

&#x20;   │   ├── app\_button.dart

&#x20;   │   ├── app\_text\_field.dart

&#x20;   │   └── product\_card.dart

&#x20;   ├── firebase\_options.dart

&#x20;   └── main.dart



\## User Interface



The application uses an olive green and warm beige

color palette inspired by modern home decor.



The interface supports:



\- Light and dark themes.

\- Arabic right-to-left layout.

\- English left-to-right layout.

\- Reusable UI components.

\- Responsive product grids.



\## Authentication



Firebase Authentication provides:



\- Email and password registration.

\- Email and password login.

\- Google account authentication.

\- User session management.

\- Logout functionality.



\## Installation and Running



1\. Install the Flutter SDK and Android Studio.



2\. Clone the repository:



&#x20;      git clone https://github.com/farah4483-create/livia-home-flutter.git



3\. Open the project directory:



&#x20;      cd livia-home-flutter



4\. Install dependencies:



&#x20;      flutter pub get



5\. Ensure Firebase is configured correctly for

&#x20;  the target platform.



6\. Connect an Android device or start an emulator.



7\. Run the application:



&#x20;      flutter run



An internet connection is required for authentication

and retrieving product data.



\## Code Quality



The project follows a structured architecture with

separate models, services, providers, pages,

and reusable widgets.



Code quality was checked using:



&#x20;   flutter analyze



Result:



&#x20;   No issues found!



\## Application Testing



The final application was tested on an Android

emulator.



Verified functionality includes:



\- Google Sign-In

\- Dynamic product loading

\- Network product images

\- Product details by ID

\- Logout



\## Future Improvements



\- Shopping cart

\- Favorites

\- Order management

\- Online payment integration

\- Custom product API

\- Persistent theme preferences



\## Developer Information



Name: Farah Aref



Student ID: 4483



University: Libyan International University (LIU)



Course: Mobile Application Development



Project: Final Project



\## Version



1.0.0



