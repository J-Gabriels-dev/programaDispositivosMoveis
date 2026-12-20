import 'package:aula_01_flutter/features/store/presentation/bloc/product_detail_event.dart';
import 'package:aula_01_flutter/features/store/presentation/bloc/product_detail_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductDetailBloc extends Bloc<ProductDetailEvent, ProductDetailState> {
  ProductDetailBloc() : super(ProductDetailInitial()) {
    on<ProductDetailInitializer>(onInitializer);
  }

  void onInitializer(
    ProductDetailInitializer event,
    Emitter<ProductDetailState> emit,
  ) {
    emit(ProductDetailSuccess(produto: event.produto));
  }

}
