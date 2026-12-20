import 'package:aula_01_flutter/features/chat/domain/entities/product.dart';

sealed class ProductDetailState {}

class ProductDetailInitial extends ProductDetailState {}

class ProductDetailLoading extends ProductDetailState {}

class ProductDetailSuccess extends ProductDetailState {
  final Product produto;

  ProductDetailSuccess({required this.produto});
}

class ProductDetailFailure extends ProductDetailState {
  final String msg;

  ProductDetailFailure({required this.msg});
}
