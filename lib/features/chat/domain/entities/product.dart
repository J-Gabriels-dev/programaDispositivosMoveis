

import 'package:aula_01_flutter/features/chat/domain/entities/avaliacao.dart';

class Product  {
   int? id;
   String nome;
   String categoria;
   double preco;
   List <Avaliacao> avaliacao = [];
   String urLimagem;

   Product({this.id, required this.nome,required this.categoria,required this.preco,required this.avaliacao,required this.urLimagem});


   
}