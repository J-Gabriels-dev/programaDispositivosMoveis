import 'package:aula_01_flutter/features/chat/domain/entities/product.dart';
import 'package:aula_01_flutter/features/chat/infra/data/product_repository.dart';
import 'package:aula_01_flutter/features/store/presentation/bloc/store_list_event.dart';
import 'package:aula_01_flutter/features/store/presentation/bloc/store_list_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StoreListBloc extends Bloc<StoreListEvent, StoreListState> {
  final ProductRepository storeRepository = ProductRepository();
  bool ordemCrescente = false;
  List<Product> dados = [];
  StoreListBloc() : super(StoreListLoading()) {
    on<StoreInitializer>((event, emit) async {
      try {
        dados = await storeRepository.all();

        dados.sort(
          (a, b) => a.preco.compareTo(b.preco) * (ordemCrescente ? 1 : -1),
        );
        emit(StoreListSucess(List.from(dados)));
      } catch (e) {
        emit(StoreFailure("Houve um erro inesperado! "));
      }
    });

    on<StoreListChangeSort>((event, emit) {
      try {
        ordemCrescente = !ordemCrescente;
        dados.sort(
          (a, b) => a.preco.compareTo(b.preco) * (ordemCrescente ? 1 : -1),
        );
        emit(StoreListSucess(dados));
      } catch (e) {
        emit(StoreFailure("Falha"));
      }
    });

    on<StoreListSearch>((event, emit) async {
      emit(StoreListLoading());
      if (event.conteudo.length < 3) {
        return;
      }
      if (event.conteudo.isEmpty) {
        emit(StoreListSucess(dados));
      }
      try {
        dados = await storeRepository.findByName(event.conteudo);

        emit(StoreListSucess(dados));
      } catch (e) {
        emit(StoreFailure("Houve um erro inesperado! "));
      }
    });
  }
}
