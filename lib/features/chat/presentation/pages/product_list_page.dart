import 'package:aula_01_flutter/features/chat/domain/entities/product.dart';
import 'package:aula_01_flutter/features/chat/presentation/pages/product_list_detail_page.dart';
import 'package:aula_01_flutter/features/store/presentation/bloc/store_list_bloc.dart';
import 'package:aula_01_flutter/features/store/presentation/bloc/store_list_event.dart';
import 'package:aula_01_flutter/features/store/presentation/bloc/store_list_state.dart';
// import 'package:aula_01_flutter/features/store/presentation/pages/tela_detalhes_produto.dart'; // <-- importe sua tela aqui
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductListPage extends StatefulWidget {
  const ProductListPage({super.key});

  @override
  State<ProductListPage> createState() => ProductListPageState();
}

class ProductListPageState extends State<ProductListPage> {
  final TextEditingController txt = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => StoreListBloc()..add(StoreInitializer()),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.deepPurpleAccent,
          title: Text("Produtos", style: TextStyle(color: Colors.white)),
          iconTheme: IconThemeData(color: Colors.white),
          actions: [
            BlocBuilder<StoreListBloc, StoreListState>(
              builder: (context, state) {
                if (state is StoreListSucess) {
                  return IconButton(
                    icon: Icon(Icons.sort),
                    onPressed: () {
                      context.read<StoreListBloc>().add(StoreListChangeSort());
                    },
                  );
                }

                return const SizedBox.shrink();
              },
            ),
          ],
        ),

        body: BlocBuilder<StoreListBloc, StoreListState>(
          builder: (context, state) {
            if (state is StoreListSucess) {
              return Column(
                children: [
                  Padding(
                    padding: EdgeInsets.all(8.0),
                    child: SearchBar(
                      controller: txt,
                      hintText: "Buscar produto...",
                      trailing: [
                        IconButton(
                          onPressed: () {
                            if (txt.text.isEmpty) return;
                            txt.clear();
                            context.read<StoreListBloc>().add(
                              StoreListSearch(conteudo: ''),
                            );
                          },
                          icon: const Icon(Icons.cancel),
                        ),
                      ],
                      onSubmitted: (conteudo) {
                        context.read<StoreListBloc>().add(
                          StoreListSearch(conteudo: conteudo),
                        );
                      },
                      shape: WidgetStatePropertyAll(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),

                  Expanded(
                    child: state.produtos.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.search_off,
                                  size: 60,
                                  color: Colors.grey,
                                ),
                                SizedBox(height: 12),
                                Text(
                                  "Produto não encontrado",
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          )
                        : ListView.builder(
                            itemCount: state.produtos.length,
                            itemBuilder: (context, index) {
                              final Product produto = state.produtos[index];

                              return Card(
                                child: ListTile(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            ProductListDetailPage(
                                              produto: produto,
                                            ),
                                      ),
                                    );
                                  },
                                  minLeadingWidth: 0,
                                  leading: Image.network(
                                    produto.urLimagem,
                                    width: 80,
                                    height: 80,
                                    fit: BoxFit.cover,
                                  ),
                                  title: Text(
                                    produto.nome,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  subtitle: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        produto.categoria,
                                        style: TextStyle(color: Colors.grey),
                                      ),
                                      Row(
                                        children: [
                                          Text(
                                            produto.preco.toString(),
                                            style: TextStyle(
                                              color: Colors.deepPurple,
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          SizedBox(width: 20),
                                          Icon(
                                            Icons.star,
                                            color: Colors.amberAccent,
                                          ),
                                          SizedBox(width: 10),
                                          Text(
                                            produto.avaliacao.toString(),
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
                                  trailing: Icon(
                                    Icons.arrow_forward_ios_outlined,
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ],
              );
            }

            if (state is StoreFailure) {
              return Center(child: Text(state.msg));
            }

            return Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}
