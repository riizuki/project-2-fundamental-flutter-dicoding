import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:provider/provider.dart';

import 'package:restaurant_submission/data/model/restaurant.dart';
import 'package:restaurant_submission/provider/restaurant_provider.dart';
import 'package:restaurant_submission/provider/theme_provider.dart';
import 'package:restaurant_submission/provider/result_state.dart';
import 'package:restaurant_submission/ui/restaurant_detail_page.dart';
import 'package:restaurant_submission/ui/search_page.dart';

class RestaurantListPage extends StatefulWidget {
  static const routeName = '/restaurants';

  const RestaurantListPage({super.key});

  @override
  State<RestaurantListPage> createState() => _RestaurantListPageState();
}

class _RestaurantListPageState extends State<RestaurantListPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<RestaurantProvider>().fetchRestaurants();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        key: const Key('restaurant_list_app_bar'),
        title: const Text('Restaurant App'),
        actions: [
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () {
              Navigator.pushNamed(context, SearchPage.routeName);
            },
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  /// 🔑 BODY DI-BUILD ULANG SAAT DATA ATAU THEME BERUBAH
  Widget _buildBody() {
    return Consumer2<RestaurantProvider, ThemeProvider>(
      builder: (context, provider, theme, _) {
        switch (provider.listState) {
          case ResultState.loading:
            return const Center(child: CircularProgressIndicator());

          case ResultState.hasData:
            return ListView.builder(
              itemCount: provider.restaurantListResult.restaurants.length,
              itemBuilder: (context, index) {
                final restaurant =
                    provider.restaurantListResult.restaurants[index];
                return _RestaurantItem(restaurant: restaurant);
              },
            );

          case ResultState.noData:
          case ResultState.error:
            return Center(
              child: Text(
                provider.listMessage,
                style: Theme.of(context).textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
            );
        }
      },
    );
  }
}

/// 🔑 ITEM DIPISAH AGAR REBUILD BERSIH & CEPAT
class _RestaurantItem extends StatelessWidget {
  final Restaurant restaurant;

  const _RestaurantItem({required this.restaurant});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          Navigator.pushNamed(
            context,
            RestaurantDetailPage.routeName,
            arguments: restaurant.id,
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Hero(
                tag: restaurant.pictureId,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    'https://restaurant-api.dicoding.dev/images/small/${restaurant.pictureId}',
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) {
                      return Container(
                        width: 100,
                        height: 100,
                        color: Colors.grey.shade300,
                        child: const Icon(Icons.broken_image),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      restaurant.name,
                      style: textTheme.titleLarge,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(
                          Icons.location_on,
                          size: 16,
                          color: Theme.of(context).colorScheme.onSurface
                              .withAlpha((255 * 0.6).round()),
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            restaurant.city,
                            style: textTheme.bodyMedium,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    RatingBarIndicator(
                      rating: restaurant.rating,
                      itemCount: 5,
                      itemSize: 20,
                      itemBuilder: (_, _) =>
                          Icon(Icons.star, color: colorScheme.secondary),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
