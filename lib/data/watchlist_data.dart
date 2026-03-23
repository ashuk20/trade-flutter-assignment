import '../models/stock.dart';

class WatchlistData {
  WatchlistData._();

  static List<Stock> get sampleStocks => [
    const Stock(
      id: '1',
      symbol: 'RELIANCE',
      companyName: 'Reliance Industries Ltd',
      ltp: 2847.55,
      change: 38.20,
      volume: 142.5,
    ),
    const Stock(
      id: '2',
      symbol: 'TCS',
      companyName: 'Tata Consultancy Services',
      ltp: 2847.55,
      change: -8.20,
      volume: 142.5,
    ),
    const Stock(
      id: '3',
      symbol: 'HDFC',
      companyName: 'HDFC Bank Ltd',
      ltp: 2847.55,
      change: 38.20,

      volume: 142.5,
    ),
    const Stock(
      id: '4',
      symbol: 'INFY',
      companyName: 'Infosys Ltd',
      ltp: 2847.55,
      change: -18.20,

      volume: 142.5,
    ),
    const Stock(
      id: '5',
      symbol: 'ICICIBANK',
      companyName: 'ICICI Bank Ltd',
      ltp: 2847.55,
      change: 38.20,

      volume: 142.5,
    ),
    const Stock(
      id: '6',
      symbol: 'HINDUNILVR',
      companyName: 'Hndustan Unilever Ltd',
      ltp: 2847.55,
      change: -01.20,

      volume: 142.5,
    ),
    const Stock(
      id: '7',
      symbol: 'SBIN',
      companyName: 'State Bank of India',
      ltp: 2847.55,
      change: 38.20,

      volume: 142.5,
    ),
    const Stock(
      id: '8',
      symbol: 'WIPRO',
      companyName: 'Wipro Ltd',
      ltp: 2847.55,
      change: 38.20,
      volume: 142.5,
    ),
    const Stock(
      id: '9',
      symbol: 'TATAMOTORS',
      companyName: 'Tata Motors Ltd',
      ltp: 2847.55,
      change: 38.20,
      volume: 142.5,
    ),
    const Stock(
      id: '10',
      symbol: 'AXISBANK',
      companyName: 'Axis Bank Ltd',
      ltp: 2847.55,
      change: 38.20,
      volume: 142.5,
    ),
    const Stock(
      id: '11',
      symbol: 'PQRS',
      companyName: 'Axis Bank ',
      ltp: 2847.55,
      change: 38.20,
      volume: 142.5,
    ),
    const Stock(
      id: '12',
      symbol: 'XYZ',
      companyName: 'Axis  Ltd',
      ltp: 2847.55,
      change: -398.20,
      volume: 142.5,
    ),
    const Stock(
      id: '13',
      symbol: 'ABC',
      companyName: 'Axis ',
      ltp: 2847.55,
      change: -38.20,
      volume: 142.5,
    ),
  ];
}
