import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:provider/provider.dart';
import 'package:restaurant_submission/data/model/restaurant_detail.dart';
import 'package:restaurant_submission/provider/restaurant_provider.dart';
import 'package:restaurant_submission/provider/result_state.dart';
import 'package:restaurant_submission/data/model/menu_item.dart';
import 'package:restaurant_submission/data/model/customer_review.dart';
import 'package:restaurant_submission/provider/favorite_provider.dart';

class RestaurantDetailPage extends StatefulWidget {
  static const routeName = '/restaurant_detail';
  final String restaurantId;

  const RestaurantDetailPage({super.key, required this.restaurantId});

  @override
  RestaurantDetailPageState createState() => RestaurantDetailPageState();
}

class RestaurantDetailPageState extends State<RestaurantDetailPage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _reviewController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<RestaurantProvider>(
        context,
        listen: false,
      ).fetchRestaurantDetail(widget.restaurantId);
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _reviewController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Restaurant'),
        actions: [
          Consumer<FavoriteProvider>(
            builder: (context, favoriteProvider, _) {
              final isFavorite = favoriteProvider.isFavorited;
              return IconButton(
                icon: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: isFavorite ? Colors.red : null,
                ),
                onPressed: () async {
                  final restaurantId = widget.restaurantId;
                  final provider = context.read<RestaurantProvider>();

                  if (isFavorite) {
                    await context.read<FavoriteProvider>().removeFavorite(
                      restaurantId,
                    );
                  } else {
                    // Get the current restaurant detail and save it
                    if (provider
                        .restaurantDetailResult
                        .restaurant
                        .id
                        .isNotEmpty) {
                      final detail = provider.restaurantDetailResult.restaurant;
                      await context.read<FavoriteProvider>().addFavorite(
                        detail,
                      );
                    }
                  }
                },
              );
            },
          ),
        ],
      ),
      body: _buildDetail(),
    );
  }

  Widget _buildDetail() {
    return Consumer<RestaurantProvider>(
      builder: (context, state, _) {
        if (state.detailState == ResultState.loading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state.detailState == ResultState.hasData) {
          // Update favorite status when detail is loaded
          WidgetsBinding.instance.addPostFrameCallback((_) {
            context.read<FavoriteProvider>().setCurrentDetail(
              state.restaurantDetailResult.restaurant.id,
            );
          });
          return _buildContent(
            context,
            state.restaurantDetailResult.restaurant,
          );
        } else if (state.detailState == ResultState.error) {
          return Center(child: Material(child: Text(state.detailMessage)));
        } else {
          return const Center(child: Material(child: Text('')));
        }
      },
    );
  }

  Widget _buildContent(BuildContext context, RestaurantDetail restaurant) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: restaurant.pictureId,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15.0),
                child: Image.network(
                  'https://restaurant-api.dicoding.dev/images/large/${restaurant.pictureId}',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              restaurant.name,
              style: Theme.of(
                context,
              ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(
                  Icons.location_on,
                  size: 18,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 4),
                Text(
                  restaurant.city,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(width: 16),
                Icon(
                  Icons.business,
                  size: 18,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    restaurant.address,
                    style: Theme.of(context).textTheme.bodyLarge,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            RatingBarIndicator(
              rating: restaurant.rating,
              itemBuilder: (context, index) =>
                  const Icon(Icons.star, color: Colors.amber),
              itemCount: 5,
              itemSize: 24.0,
            ),
            const SizedBox(height: 16),
            Text(
              'Description',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.grey[800]
                    : Colors.grey[200],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                restaurant.description,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Foods',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            _buildMenuList(context, restaurant.menus.foods),
            const SizedBox(height: 16),
            Text(
              'Drinks',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            _buildMenuList(context, restaurant.menus.drinks),
            const SizedBox(height: 16),
            Text(
              'Customer Reviews',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            _buildReviewList(restaurant.customerReviews),
            const SizedBox(height: 16),
            _buildReviewForm(context, restaurant.id),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuList(BuildContext context, List<MenuItem> menuItems) {
    return SizedBox(
      height: 150,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: menuItems.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.0),
            ),
            elevation: 2.0,
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.restaurant_menu,
                    size: 40,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    menuItems[index].name,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildReviewList(List<CustomerReview> reviews) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: reviews.length,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          elevation: 2.0,
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  reviews[index].name,
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  reviews[index].review,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.bottomRight,
                  child: Text(
                    reviews[index].date,
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildReviewForm(BuildContext context, String restaurantId) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Add Your Review',
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _nameController,
          decoration: InputDecoration(
            labelText: 'Your Name',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            floatingLabelBehavior: FloatingLabelBehavior.always,
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _reviewController,
          decoration: InputDecoration(
            labelText: 'Your Review',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            floatingLabelBehavior: FloatingLabelBehavior.always,
          ),
          maxLines: 3,
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () async {
              final name = _nameController.text;
              final review = _reviewController.text;
              if (name.isNotEmpty && review.isNotEmpty) {
                final scaffoldMessenger = ScaffoldMessenger.of(context);
                final success = await Provider.of<RestaurantProvider>(
                  context,
                  listen: false,
                ).postReview(id: restaurantId, name: name, review: review);
                if (!mounted) return;
                if (success) {
                  _nameController.clear();
                  _reviewController.clear();
                  scaffoldMessenger.showSnackBar(
                    const SnackBar(
                      content: Text('Review submitted successfully!'),
                    ),
                  );
                } else {
                  scaffoldMessenger.showSnackBar(
                    const SnackBar(content: Text('Failed to submit review.')),
                  );
                }
              } else {
                if (!mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Please fill in all fields.')),
                );
              }
            },
            child: const Text('Submit Review'),
          ),
        ),
      ],
    );
  }
}
