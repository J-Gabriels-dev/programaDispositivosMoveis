import 'dart:convert';

import 'package:aula_01_flutter/features/chat/domain/entities/avaliacao.dart';
import 'package:aula_01_flutter/features/chat/domain/entities/product.dart';
import 'package:http/http.dart' as http ;
class ProductRepository {

    final List<Product> products = []; 

     Future<List<Product>> all() async{
        final Uri url = Uri.parse('https://dummyjson.com/products');
        final http.Response response = await http.get(url);

        final List<Product> produtos = []; 
          if(response.statusCode == 200){
            final Map productsAsMap = jsonDecode(response.body);
            for (Map pdt in productsAsMap["products"]){
                Product p = Product(
                  id: pdt["id"],
                  nome: pdt["title"],
                  categoria: pdt["category"],
                  preco: pdt["price"],
                  avaliacao: pdt["reviews"],
                    urLimagem: pdt["thumbnail"]
                    );
              produtos.add(p);
            }

          }else{
            throw Exception();
          }
        return produtos;
        }
      
    Future<List<Product>> findByName(String conteudo) async{
            final Uri url = Uri.parse('https://dummyjson.com/products/search?q=${conteudo}');
            final http.Response response = await http.get(url);
            
            final List<Avaliacao> avaliations = [];
            final List<Product> produtos = []; 
          
              if(response.statusCode == 200){
                final Map productsAsMap = jsonDecode(response.body);

                for (Map pdt in productsAsMap["products"]){
                  for (Avaliacao avl in avaliations){
                    Avaliacao(avaliacao: pdt["rating"],
                    comentario: pdt["comment"],
                     data: pdt["date"],
                     nome_avaliador: pdt["reviewerName"],
                     email_avaliador: pdt["reviewerEmail"]
                     );
                    avaliations.add(avl);
                    Product p = Product(
                      id: pdt["id"],
                      nome: pdt["title"],
                      categoria: pdt["category"],
                      preco: pdt["price"],
                      avaliacao: avaliations,
                        urLimagem: pdt["thumbnail"]
                        );
                  produtos.add(p);
                  }
                    
                }

              }else{
                throw Exception();
              }
            return produtos;
      }
     }

     // Product getByName() async{
      //final Uri url = Uri.parse('https://dummyjson.com/products');
      // final http.Response response = await http.get(url);


    // }