part of 'watchlist_bloc.dart';

@immutable
sealed class WatchlistEvent extends Equatable {
  const WatchlistEvent();

  @override
  List<Object?> get props => [];
}

///Fired once on app startup to load initial stock data.
final class WatchlistLoaded extends WatchlistEvent {
  const WatchlistLoaded();
}

///fired when the user finishes dragging a stock to a new position.

final class WatchlistStockReordered extends WatchlistEvent {
  final int oldIndex;
  final int newIndex;

  const WatchlistStockReordered({
    required this.oldIndex,
    required this.newIndex,
  });

  @override
  List<Object?> get props => [oldIndex, newIndex];
}


final class WatchlistStockRemoved extends WatchlistEvent {
  final String stockId;

  const WatchlistStockRemoved({required this.stockId});

  @override
  List<Object?> get props => [stockId];
}

final class WatchlistUndoRemove extends WatchlistEvent {
  const WatchlistUndoRemove();
}
