import 'package:aula_01_flutter/features/chat/domain/entities/product.dart';
import 'package:aula_01_flutter/features/store/presentation/bloc/store_list_bloc.dart';
import 'package:aula_01_flutter/features/store/presentation/bloc/store_list_event.dart';
import 'package:aula_01_flutter/features/store/presentation/bloc/store_list_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

<<<<<<< HEAD
class ProductListPage extends StatelessWidget {
=======
class ProductListPage extends StatefulWidget {
>>>>>>> parent of ba234c6 (iniciando a implementação do detail)
  const ProductListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => StoreListBloc()..add(StoreInitializer()),
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(50),
          child: AppBar(
            backgroundColor: Colors.deepPurpleAccent,
            title: Text("Produtos ", style: TextStyle(color: Colors.white)),
            iconTheme: IconThemeData(color: Colors.white),
            actions: [
              IconButton(
                icon: Icon(Icons.search),
                onPressed: () {
                  // Ação da lupa
                },
              ),
              BlocBuilder<StoreListBloc, StoreListState>(
                builder: (context, state) {
                  if (state is StoreListSucess) {
                    return IconButton(
                      icon: Icon(Icons.sort), // Ícone de ordenar
                      onPressed: () => context.read<StoreListBloc>().add(
                        StoreListChangeSort(),
                      ),
                    );
                  }
                  // Se for erro (StoreFailure) ou carregando, exibe o ícone do carrinho
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.0),
                    child: Icon(Icons.shopping_bag_outlined),
                  );
                },
              ),
            ],
          ),
        ),
        body: BlocBuilder<StoreListBloc, StoreListState>(
          builder: (context, state) {
            if (state is StoreListSucess) {
              return ListView.builder(
                itemCount: state.produtos.length,
                itemBuilder: (context, index) {
                  final Product produtos = state.produtos[index];
                  return Card(
                    child: ListTile(
                      minLeadingWidth: 0,
                      leading: Image.network(
                        produtos.urLimagem,
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                      ),
                      title: Text(
                        produtos.nome,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            produtos.categoria,
                            style: TextStyle(color: Colors.grey),
                          ),
                          Row(
                            children: <Widget>[
                              Text(
                                produtos.preco.toString(),
                                style: TextStyle(
                                  color: Colors.deepPurple,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(width: 20),
                              Icon(Icons.star, color: Colors.amberAccent),
                              SizedBox(width: 10),
                              Text(
                                produtos.avaliacao.toString(),
                                style: TextStyle(
                                  color: Colors.blueGrey,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      trailing: Icon(Icons.arrow_forward_ios_outlined),
                    ),
                  );
                },
              );
            }
            if (state is StoreFailure) {
              return Center(child: Text(state.msg));
            }
            return const Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}
