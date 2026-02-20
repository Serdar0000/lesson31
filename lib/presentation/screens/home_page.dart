import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hw31/data/model/product_dto.dart';
import 'package:hw31/data/service/auth_service.dart';
import 'package:intl/intl.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _currentLocale = 'ru';

  String formatPrice(double price, String locale) {
    try {
      final format = NumberFormat.simpleCurrency(
        locale: locale == 'en' ? 'en_US' : 'ru_RU',
        name: locale == 'en' ? 'USD' : '',
      );
      return format.format(price);
    } catch (e) {
      return '\$${price.toStringAsFixed(2)}';
    }
  }

  String formatDate(DateTime date, String locale) {
    try {
      final DateFormat formatter = DateFormat(
        locale == 'en' ? 'MMM dd, yyyy' : 'dd MMMM yyyy',
        locale,
      );
      return formatter.format(date);
    } catch (e) {
      return date.toString().split(' ')[0];
    }
  }

  Future<void> _handleLogout() async {
    await AuthService.logout();
    if (mounted) {
      context.go('/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    final products = List.generate(
      10,
      (index) => Product_Dto(
        id: '$index',
        name: 'Product $index',
        price: 19.99 + index,
        imageUrl: 'https://via.placeholder.com/150',
        createdAt: DateTime.now().subtract(Duration(days: index)),
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              children: [
                DropdownButton<String>(
                  value: _currentLocale,
                  items: const [
                    DropdownMenuItem(value: 'en', child: Text('EN')),
                    DropdownMenuItem(value: 'ru', child: Text('RU')),
                  ],
                  onChanged: (value) {
                    setState(() => _currentLocale = value ?? 'ru');
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.logout),
                  onPressed: _handleLogout,
                ),
              ],
            ),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: ListTile(
              leading: CachedNetworkImage(
                imageUrl: product.imageUrl ?? '',
                width: 60,
                height: 60,
                fit: BoxFit.cover,
                placeholder: (context, url) =>
                    const CircularProgressIndicator(),
                errorWidget: (context, url, error) =>
                    const Icon(Icons.image_not_supported),
              ),
              title: Text(product.name),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Price: ${formatPrice(product.price, _currentLocale)}',
                  ),
                  if (product.createdAt != null)
                    Text(
                      'Created: ${formatDate(product.createdAt!, _currentLocale)}',
                      style: const TextStyle(fontSize: 12),
                    ),
                ],
              ),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () => context.go('/product/${product.id}'),
              isThreeLine: true,
            ),
          );
        },
      ),
    );
  }
}