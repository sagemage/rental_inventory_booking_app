import 'package:dartz/dartz.dart';
import '../core/failure.dart';
import '../entities/inventory_item.dart';

abstract class InventoryRepository {
  Future<Either<Failure, List<InventoryItem>>> getAllItems({String? query, String? category});
  Future<Either<Failure, InventoryItem>> getItemById(String id);
  Future<Either<Failure, InventoryItem>> addItem(InventoryItem item);
  Future<Either<Failure, InventoryItem>> updateItem(InventoryItem item);
  Future<Either<Failure, void>> deleteItem(String id);
  Future<Either<Failure, int>> checkAvailability({
    required String itemId,
    required DateTime startDate,
    required DateTime endDate,
  });
}
