import 'package:aula_01_flutter/features/chat/domain/entities/product.dart';

sealed class ProductDetailEvent {}

class ProductDetailInitializer extends ProductDetailEvent {
  final Product produto;

  ProductDetailInitializer({required this.produto});
}

