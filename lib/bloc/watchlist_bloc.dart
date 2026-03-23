import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import 'package:trade_watchlist_assignment/models/stock.dart';

import '../data/watchlist_data.dart';

part 'watchlist_event.dart';

part 'watchlist_state.dart';


class WatchlistBloc extends Bloc<WatchlistEvent, WatchlistState> {
  WatchlistBloc() : super(const WatchlistInitial()) {
    on<WatchlistLoaded>(_onLoaded);
    on<WatchlistStockReordered>(_onReordered);
    on<WatchlistStockRemoved>(_onRemoved);
    on<WatchlistUndoRemove>(_onUndoRemove);
  }


  void _onLoaded(WatchlistLoaded event, Emitter<WatchlistState> emit) async {
    emit(const WatchlistLoading());
    await Future<void>.delayed(const Duration(milliseconds: 600));

    try {
      final stocks = WatchlistData.sampleStocks;
      emit(WatchlistReady(stocks: stocks));
    } catch (e) {
      emit(WatchlistError(message: e.toString()));
    }
  }

  void _onReordered(
    WatchlistStockReordered event,
    Emitter<WatchlistState> emit,
  ) {
    final currentState = state;
    if (currentState is! WatchlistReady) return;

    final stocks = List<Stock>.from(currentState.stocks);
    int newIndex = event.newIndex;
    if (event.oldIndex < newIndex) {
      newIndex -= 1;
    }

    final stock = stocks.removeAt(event.oldIndex);
    stocks.insert(newIndex, stock);

    emit(currentState.copyWith(stocks: stocks, clearUndo: true));
  }

  void _onRemoved(WatchlistStockRemoved event, Emitter<WatchlistState> emit) {
    final currentState = state;
    if (currentState is! WatchlistReady) return;
    final stocks = List<Stock>.from(currentState.stocks);

    final index = stocks.indexWhere((s) => s.id == event.stockId);
    if (index == -1) return;

    final removed = stocks.removeAt(index);

    emit(
      currentState.copyWith(
        stocks: stocks,
        lastRemovedStock: removed,
        lastRemovedIndex: index,
      ),
    );
  }

  void _onUndoRemove(WatchlistUndoRemove event, Emitter<WatchlistState> emit) {
    final currentState = state;
    if (currentState is! WatchlistReady) return;
    if (currentState.lastRemovedStock == null) return;

    final stocks = List<Stock>.from(currentState.stocks);
    final insertAt = (currentState.lastRemovedIndex ?? stocks.length).clamp(
      0,
      stocks.length,
    );
    stocks.insert(insertAt, currentState.lastRemovedStock!);
    emit(currentState.copyWith(stocks: stocks, clearUndo: true));
  }
}
