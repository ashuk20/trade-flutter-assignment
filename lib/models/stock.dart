import 'package:equatable/equatable.dart';

class Stock extends Equatable {
  final String id;
  final String symbol;
  final String companyName;
  final double ltp; //last trade price
  final double change;
  final double volume;

  const Stock({
    required this.id,
    required this.symbol,
    required this.companyName,
    required this.ltp,
    required this.change,
    required this.volume,
  });

  bool get isPositive => change >= 0;

  Stock copyWith({
    String? id,
    String? symbol,
    String? companyName,
    double? ltp,
    double? change,
    double? volume,
  }) {
    return Stock(
      id: id ?? this.id,
      symbol: symbol ?? this.symbol,
      companyName: companyName ?? this.companyName,
      ltp: ltp ?? this.ltp,
      change: change ?? this.change,
      volume: volume ?? this.volume,
    );
  }

  @override
  List<Object?> get props => [
    id,
    symbol,
    companyName,
    ltp,
    change,
    volume,
  ];
}
