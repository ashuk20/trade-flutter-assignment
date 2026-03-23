import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:trade_watchlist_assignment/bloc/watchlist_bloc.dart';
import 'package:trade_watchlist_assignment/models/stock.dart';
import 'package:trade_watchlist_assignment/theme/app_theme.dart';

import '../widgets/stock_tile.dart';

class WatchlistScreen extends StatelessWidget {
  const WatchlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: _buildAppBar(),
      body: BlocConsumer<WatchlistBloc, WatchlistState>(
        listenWhen: (prev, curr) =>
            curr is WatchlistReady && curr.lastRemovedStock != null,
        builder: (context, state) {
          return switch (state) {
            WatchlistInitial() || WatchlistLoading() => _buildLoader(),
            WatchlistError(:final message) => _buildError(message),
            WatchlistReady(:final stocks) => _buildList(context, stocks),
          };
        },
        listener: (context, state) {
          if (state is WatchlistReady && state.lastRemovedStock != null) {
            _showUndoSnackbar(context, state.lastRemovedStock!.symbol);
          }
        },
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: AppTheme.background,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'TRADE',
            style: GoogleFonts.spaceGrotesk(
              color: AppTheme.accent,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 3,
            ),
          ),
          Text(
            'My Watchlist',
            style: GoogleFonts.spaceGrotesk(
              color: AppTheme.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.4,
            ),
          ),
        ],
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: AppTheme.accentDim,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppTheme.accent.withOpacity(0.3)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.add_rounded, color: AppTheme.accent, size: 16),
                const SizedBox(width: 4),
                Text(
                  'Add Stock',
                  style: GoogleFonts.spaceGrotesk(
                    color: AppTheme.accent,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLoader() {
    return const Center(
      child: CircularProgressIndicator(color: AppTheme.accent, strokeWidth: 2),
    );
  }

  Widget _buildError(String message) {
    return Center(
      child: Text(
        'Error : $message',
        style: GoogleFonts.spaceGrotesk(color: AppTheme.loss),
      ),
    );
  }

  Widget _buildList(BuildContext context, List stocks) {
    if (stocks.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.bookmarks_outlined,
              color: AppTheme.textMuted,
              size: 48,
            ),
            const SizedBox(height: 12),
            Text(
              'Your wishlist is empty.!',
              style: GoogleFonts.spaceGrotesk(
                color: AppTheme.textSecondary,
                fontSize: 16,
              ),
            ),
          ],
        ),
      );
    }
    return Column(
      children: [
        _buildHeader(),
        Expanded(
          child: ReorderableListView.builder(
            padding: const EdgeInsets.only(bottom: 24),
            itemBuilder: (context, index) {
              final stock = stocks[index];
              return StockTile(
                key: ValueKey(stock.id),
                stock: stock,
                onRemove: () => context.read<WatchlistBloc>().add(
                  WatchlistStockRemoved(stockId: stock.id),
                ),
              );
            },
            itemCount: stocks.length,
            onReorder: (oldIndex, newIndex) {
              ScaffoldMessenger.of(context).clearSnackBars();
              context.read<WatchlistBloc>().add(
                WatchlistStockReordered(oldIndex: oldIndex, newIndex: newIndex),
              );
            },
            proxyDecorator: (child, index, animation) {
              return AnimatedBuilder(
                animation: animation,
                builder: (_, child) {
                  final animValue = Curves.easeInOut.transform(animation.value);
                  final scale = 1.0 + (0.04 * animValue);
                  return Transform.scale(
                    scale: scale,
                    child: Material(child: child, color: Colors.transparent),
                  );
                },
                child: child,
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(76, 8, 12, 4),
      child: Row(
        children: [
          Expanded(flex: 3, child: _headerText('SYMBOL / NAME')),
          Expanded(
            flex: 2,
            child: _headerText('HIGH / LOW', align: TextAlign.right),
          ),
          const SizedBox(width: 10),
          Expanded(
            flex: 3,
            child: _headerText('LTP / CHANGE', align: TextAlign.right),
          ),
          const SizedBox(width: 36),
        ],
      ),
    );
  }

  Widget _headerText(String text, {TextAlign align = TextAlign.left}) {
    return Text(
      text,
      textAlign: align,
      style: GoogleFonts.spaceGrotesk(
        fontWeight: FontWeight.w600,
        fontSize: 10,
        color: AppTheme.textMuted,
        letterSpacing: 0.8,
      ),
    );
  }

  void _showUndoSnackbar(BuildContext context, String symbol) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '$symbol remove from watchlist',
          style: GoogleFonts.spaceGrotesk(color: AppTheme.textPrimary),
        ),
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppTheme.surfaceElevated,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.all(12),
        action: SnackBarAction(
          textColor: Colors.red,
          label: 'UNDO',
          onPressed: () {
            context.read<WatchlistBloc>().add(const WatchlistUndoRemove());
          },
        ),
        duration: const Duration(seconds: 4),
      ),
    );
  }
}
