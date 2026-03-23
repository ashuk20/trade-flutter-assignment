import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:trade_watchlist_assignment/models/stock.dart';

import '../theme/app_theme.dart';

class StockTile extends StatelessWidget {
  final Stock stock;
  final VoidCallback onRemove;

  const StockTile({super.key, required this.stock, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    final isPositve = stock.isPositive;
    final changeColor = isPositve ? AppTheme.gain : AppTheme.loss;
    final changeBg = isPositve ? AppTheme.gainbg : AppTheme.lossbg;
    final changeSign = isPositve ? '+' : '';
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.divider, width: 1),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            ReorderableDragStartListener(
              child: Container(
                width: 40,
                alignment: Alignment.center,
                child: const Icon(
                  Icons.drag_handle_rounded,
                  color: AppTheme.textMuted,
                  size: 20,
                ),
              ),
              index: 0,
            ),
            Expanded(
              flex: 3,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      stock.symbol,
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.textPrimary,
                        letterSpacing: -0.2,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      stock.companyName,
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 11,
                        color: AppTheme.textSecondary,
                        fontWeight: FontWeight.w400,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              flex: 3,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '₹${stock.ltp.toStringAsFixed(2)}',
                    style: GoogleFonts.ibmPlexMono(
                      fontSize: 14,
                      color: AppTheme.textPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: changeBg,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      '$changeSign${stock.change.toStringAsFixed(2)}',
                      style: GoogleFonts.ibmPlexMono(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: changeColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: onRemove,
              child: Container(
                width: 36,
                alignment: Alignment.center,
                child: const Icon(
                  Icons.close_rounded,
                  color: AppTheme.textMuted,
                  size: 18,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SmallLabel extends StatelessWidget {
  final String label;
  final double value;
  final Color color;

  const _SmallLabel({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '$label ',
          style: GoogleFonts.ibmPlexMono(
            fontWeight: FontWeight.w700,
            fontSize: 9,
            color: color,
          ),
        ),

        Text(
          value.toStringAsFixed(2),
          style: GoogleFonts.ibmPlexMono(
            fontSize: 10,
            color: AppTheme.textSecondary,
          ),
        ),
      ],
    );
  }
}
