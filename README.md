# Trade - Watchlist Assignment

A flutter application demonstrating a reorderable stock watchlist built with the BLoC architecture pattern.
# Demo
  
  **Feature**                          |        **Description**

1. Drag & Drop           |      Long press the drag handle to
                             reorder stocks

2. Remove & Undo     |      Tap on X to remove a stock,Undo via snackbar

3. Loading state          |      async fetch with loading indicator


# Architecture BloC Pattern

1. Events: 
    WatchlistLoaded : App strartup-fetches stock data
    WatchlistStockReordered : User finishes drag and drop
    WatchlistStockRemoved : User taps the X icon
    WatchlistUndoRemove : User taps UNDO in the snackbar

2. States:
   WatchlistInitial : Before any event is dispatched
   WatchlistLoading : Data fetch in progress
   WatchlistReady : Stocks available , carries list.
   WatchlistError : something went wrong during load

# Dependencies

**Package         |  Version  | Purpose**
  
  flutter_bloc     |  ^8.1.5      |  BLoC state management

equatable       | ^2.0.3       | Value equality for models and states

google_fonts  |    ^6.2.1    |  Font styling


# Getting Started

# 1. Clone the Repository
git clone  https://github.com/ashuk20/trade-flutter-assignment.git
cd trade-flutter-assignment

# 2. Install dependencies
flutter pub get

# 3 Run the app
flutter run

