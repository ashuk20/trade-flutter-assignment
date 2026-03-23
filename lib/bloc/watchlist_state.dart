part of 'watchlist_bloc.dart';

@immutable
sealed class WatchlistState extends Equatable {
  const WatchlistState();

  @override
  List<Object?> get props => [];
}

final class WatchlistInitial extends WatchlistState {
  const WatchlistInitial();
}

final class WatchlistLoading extends WatchlistState {
  const WatchlistLoading();
}

final class WatchlistReady extends WatchlistState {
  final List<Stock> stocks;


  final Stock? lastRemovedStock;
  final int? lastRemovedIndex;

  const WatchlistReady({
    required this.stocks,
    this.lastRemovedStock,
    this.lastRemovedIndex,
  });

  WatchlistReady copyWith({
    List<Stock>? stocks,
    Stock? lastRemovedStock,
    int? lastRemovedIndex,
    bool clearUndo = false,
  }) {
    return WatchlistReady(
      stocks: stocks ?? this.stocks,
      lastRemovedStock: clearUndo
          ? null
          : lastRemovedStock ?? this.lastRemovedStock,
      lastRemovedIndex: clearUndo
          ? null
          : lastRemovedIndex ?? this.lastRemovedIndex,
    );
  }

  @override
  List<Object?> get props => [stocks, lastRemovedStock, lastRemovedIndex];
}

final class WatchlistError extends WatchlistState {
  final String message;

  const WatchlistError({required this.message});

  @override
  List<Object?> get props => [message];
}
