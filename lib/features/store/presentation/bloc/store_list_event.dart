import 'package:aula_01_flutter/features/chat/domain/entities/product.dart';

sealed class StoreListEvent {}

// bool _esta_buscando = false;


class StoreInitializer extends StoreListEvent{}

class StoreListChangeSort extends StoreListEvent{}

class StoreListSearch extends StoreListEvent{
  
  String conteudo;

  StoreListSearch({required this.conteudo});  
}
class StoreLoading extends StoreListEvent {
  final List<Product> produtos ;

  StoreLoading(this.produtos);
}