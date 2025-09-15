import 'package:equatable/equatable.dart';
import '../../entities/restaurant.dart';
import '../../repositories/restaurant_repository.dart';
import '../../../core/error/failures.dart';
import '../../../core/usecase/usecase.dart';

class SearchRestaurants
    implements UseCase<List<Restaurant>, SearchRestaurantsParams> {
  final RestaurantRepository repository;

  SearchRestaurants(this.repository);

  @override
  Future<Result<List<Restaurant>>> call(SearchRestaurantsParams params) async {
    return await repository.searchRestaurants(
      query: params.query,
      cuisine: params.cuisine,
      priceRange: params.priceRange,
      latitude: params.latitude,
      longitude: params.longitude,
      radiusKm: params.radiusKm,
      limit: params.limit,
    );
  }
}

class SearchRestaurantsParams extends Equatable {
  final String query;
  final String? cuisine;
  final String? priceRange;
  final double? latitude;
  final double? longitude;
  final double? radiusKm;
  final int? limit;

  const SearchRestaurantsParams({
    required this.query,
    this.cuisine,
    this.priceRange,
    this.latitude,
    this.longitude,
    this.radiusKm,
    this.limit,
  });

  @override
  List<Object?> get props => [
    query,
    cuisine,
    priceRange,
    latitude,
    longitude,
    radiusKm,
    limit,
  ];
}
