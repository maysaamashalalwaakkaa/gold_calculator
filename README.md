# Gold Calculator

A Flutter mobile application for tracking gold prices and estimating gold value based on weight and purity, using market data retrieved from the LiraScope REST API.

Built with Flutter and Dart, the application integrates external API data with BLoC state management to provide a straightforward experience for monitoring gold prices and performing calculations.

## Overview

Gold Calculator enables users to compare gold prices across different karats and estimate the value of a specific quantity of gold without performing manual calculations.

The application combines market data retrieval, asynchronous state management, and calculation logic within a single mobile interface.

## Key Features

- **Gold Price Tracking** — Retrieve the latest available gold prices through a REST API.
- **Multiple Gold Karats** — Support for 14K, 18K, 21K, and 22K gold.
- **Gold Value Calculator** — Calculate the estimated gold value based on weight and selected karat.
- **Price Change Indicators** — Display price fluctuations over the previous 24 hours.
- **Last Updated Timestamp** — Show when market data was last updated.
- **State Management** — Handle loading, success, and error states throughout the data retrieval process.

## Technology Stack

| Technology | Purpose |
|------------|---------|
| Flutter | Mobile application development |
| Dart | Application logic |
| Flutter BLoC | State management |
| REST API | External market data integration |
| HTTP | Network requests |
| JSON | Data parsing and serialization |
| ScreenUtil | Responsive UI sizing |
| Intl | Date and time formatting |

## Implementation Highlights

### API Integration

The application retrieves gold market data from the LiraScope API using asynchronous HTTP requests.

JSON responses are converted into structured Dart models, allowing the application to access pricing information, gold purity, and market changes.

### State Management

The application uses the BLoC pattern to manage asynchronous operations and separate state management from the user interface.

The data retrieval process includes:

- Dispatching events to request gold prices.
- Emitting loading states while awaiting API responses.
- Updating the interface when data is available.
- Handling errors when requests fail.

### Calculation Logic

The calculator determines the estimated value of gold using the price per gram for the selected karat.

**Formula**

```text
Estimated Value = Weight (grams) × Price per Gram
```

For example, if the price of 21K gold is $80 per gram:

| Parameter | Value |
|-----------|-------|
| Gold Karat | 21K |
| Weight | 10 grams |
| Price per Gram | $80 |
| Estimated Value | $800 |

The prices in this example are illustrative.

## Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio or Visual Studio Code
- A connected device or emulator
- Internet connection for retrieving market data

### Installation

1. Clone this repository.
2. Navigate to the project directory.

```bash
cd gold_calculator
```

3. Install the required dependencies.

```bash
flutter pub get
```

4. Run the application.

```bash
flutter run
```

## Data Source

Gold market data is provided by the LiraScope API.

The calculated values are estimates based on the latest available API data and do not include manufacturing fees, taxes, or additional seller charges.

## Author

**Maysaa**  
Flutter Developer | Informatics Engineering Graduate
