import 'package:flutter/material.dart';
import '../services/firestore_service.dart';
import '../models/product.dart';

class HomeScreen extends StatelessWidget {
  final FirestoreService service = FirestoreService();

  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Products")),
      body: StreamBuilder<List<Product>>(
        stream: service.getProducts(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return CircularProgressIndicator();

          var products = snapshot.data!;

          return ListView.builder(
            itemCount: products.length,
            itemBuilder: (_, index) {
              var p = products[index];
              return ListTile(
                leading: Image.network(p.image),
                title: Text(p.name),
                subtitle: Text("\$${p.price}"),
              );
            },
          );
        },
      ),
    );
  }
}
