
import 'package:flutter/material.dart';
import 'package:aula_01_flutter/features/chat/domain/entities/product.dart';

class ProductDetailPage extends StatelessWidget {
  final Product produto;

  const ProductDetailPage({
    super.key,
    required this.produto,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Detalhes do produto',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.deepPurpleAccent,
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Imagem do produto
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                produto.urLimagem,
                width: double.infinity,
                height: 250,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 20),

            // Nome
            Text(
              produto.nome,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            // Categoria
            Text(
              produto.categoria,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 20),

            // Preço
            Text(
              'R\$ ${produto.preco}',
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),

            const SizedBox(height: 15),

            // Avaliação
            Row(
              children: [
                const Icon(
                  Icons.star,
                  color: Colors.amber,
                  size: 28,
                ),
                const SizedBox(width: 8),
                Text(
                  produto.avaliacao.toString(),
                  style: const TextStyle(fontSize: 18),
                ),
              ],
            ),

          ],
        ),
      ),
    );
  }
}
