import 'package:fincash/core/api/api_response.dart';
import 'package:fincash/modules/transaction/dto/transaction_response.dto.dart';

import '../../../core/api/dio_client.dart';
import '../dto/create_transaction.dto.dart';
import '../dto/update_transaction.dto.dart';

class TransactionService {
  final _dio = DioClient.dio;

  Future<ApiResponse<TransactionResponseDto>> getTransactions() async {
    final response = await _dio.get('/transactions');

    return ApiResponse<TransactionResponseDto>.fromJson(
      response.data,
      (json) => TransactionResponseDto.fromJson(json),
    );
  }

  Future<void> createTransaction(CreateTransactionDto dto) async {
    await _dio.post('/transactions', data: dto.toJson());
  }

  Future<void> updateTransaction(UpdateTransactionDto dto) async {
    await _dio.put('/transactions/${dto.id}', data: dto.toJson());
  }

  Future<void> deleteTransaction(String id) async {
    await _dio.delete('/transactions/$id');
  }
}
