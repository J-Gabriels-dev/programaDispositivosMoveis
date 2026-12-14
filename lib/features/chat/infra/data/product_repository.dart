import 'dart:convert';

import 'package:aula_01_flutter/features/chat/domain/entities/product.dart';
import 'package:http/http.dart' as http ;
class ProductRepository {

    final List<Product> products = []; 

     Future<List<Product>> all() async{
        final Uri url = Uri.parse('https://dummyjson.com/products');
        final http.Response response = await http.get(url);

        final List<Product> produtos = []; 

        try{
          if(response.statusCode == 200){
            final Map productsAsMap = jsonDecode(response.body);
            for (Map pdt in productsAsMap["products"]){
                Product p = Product(
                  id: pdt["id"],
                  nome: pdt["title"],
                  categoria: pdt["category"],
                  preco: pdt["price"],
                  avaliacao: pdt["rating"],
                    urLimagem: pdt["thumbnail"]
                    );
              produtos.add(p);
            }

          }
        return produtos;
        }
        catch(e){
          throw Exception("Erro!");
        }
     }

     // Product getByName() async{
      //final Uri url = Uri.parse('https://dummyjson.com/products');
      // final http.Response response = await http.get(url);


    // }
}