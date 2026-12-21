import 'package:aula_01_flutter/features/chat/domain/entities/product.dart';
import 'package:aula_01_flutter/features/store/presentation/bloc/product_detail_bloc.dart';
import 'package:aula_01_flutter/features/store/presentation/bloc/product_detail_event.dart';
import 'package:aula_01_flutter/features/store/presentation/bloc/product_detail_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductListDetailPage extends StatefulWidget {
  final Product produto;

  const ProductListDetailPage({super.key, required this.produto});

  @override
  State<ProductListDetailPage> createState() => ProductListDetailPageState();
}

class ProductListDetailPageState extends State<ProductListDetailPage> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ProductDetailBloc()
            ..add(ProductDetailInitializer(produto: widget.produto)),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.deepPurpleAccent,
          iconTheme: IconThemeData(color: Colors.white),
          title: Text(
            "Detalhes do produto",
            style: TextStyle(color: Colors.white),
          ),
        ),
        body: BlocBuilder<ProductDetailBloc, ProductDetailState>(
          builder: (context, state) {
            if (state is ProductDetailSuccess) {
              final Product produto = state.produto;

              return SingleChildScrollView(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        produto.urLimagem,
                        width: double.infinity,
                        height: 250,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(height: 16),
                    Row(
                      children: [
                        Text(
                          produto.categoria,
                          style: TextStyle(color: Colors.grey, fontSize: 16),
                        ),
                        Spacer(),
                        if (produto.id != null)
                          Text(
                            "Cód: #${produto.id}",
                            style: TextStyle(color: Colors.grey, fontSize: 14),
                          ),
                      ],
                    ),
                    SizedBox(height: 6),
                    Text(
                      produto.nome,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black
                      ),
                    ),
                    SizedBox(height: 16),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          "R\$ ${produto.preco.toStringAsFixed(2)}",
                          style: TextStyle(
                            color: Colors.deepPurple,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        
                    
                      ],
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                      
                        Text(
                        
                          produto.avaliacao.toString(),
                          style: TextStyle(
                            color: Colors.blueGrey,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 6),
                       Icon(Icons.star, color: Colors.amberAccent, size: 26),
                    ],)                  
                    ],
                ),
              );
            }

            if (state is ProductDetailFailure) {
              return Center(child: Text(state.msg));
            }

            return Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}
