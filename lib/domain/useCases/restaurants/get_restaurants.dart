import 'package:equatable/equatable.dart';
import '../../entities/restaurant.dart';
import '../../repositories/restaurant_repository.dart';
import '../../../core/error/failures.dart';
import '../../../core/usecase/usecase.dart';

class GetRestaurants
    implements UseCase<List<Restaurant>, GetRestaurantsParams> {
  final RestaurantRepository repository;

  GetRestaurants(this.repository);

  @override
  Future<Result<List<Restaurant>>> call(GetRestaurantsParams params) async {
    return await repository.getRestaurants(
      limit: params.limit,
      lastDocumentId: params.lastDocumentId,
    );
  }
}

class GetRestaurantsParams extends Equatable {
  final int? limit;
  final String? lastDocumentId;

  const GetRestaurantsParams({this.limit, this.lastDocumentId});

  @override
  List<Object?> get props => [limit, lastDocumentId];
}
