import 'package:equatable/equatable.dart';
import '../../entities/restaurant.dart';
import '../../repositories/restaurant_repository.dart';
import '../../../core/error/failures.dart';
import '../../../core/usecase/usecase.dart';

class GetTrendingRestaurants
    implements UseCase<List<Restaurant>, GetTrendingRestaurantsParams> {
  final RestaurantRepository repository;

  GetTrendingRestaurants(this.repository);

  @override
  Future<Result<List<Restaurant>>> call(
    GetTrendingRestaurantsParams params,
  ) async {
    return await repository.getTrendingRestaurants(limit: params.limit);
  }
}

class GetTrendingRestaurantsParams extends Equatable {
  final int? limit;

  const GetTrendingRestaurantsParams({this.limit});

  @override
  List<Object?> get props => [limit];
}
