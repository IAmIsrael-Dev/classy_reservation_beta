import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers/repository_providers.dart';
import '../../../domain/entities/restaurant.dart';
import '../../widgets/data_mode_toggle.dart';
import 'firebase_debug_screen.dart';

class RestaurantDemoScreen extends ConsumerStatefulWidget {
  const RestaurantDemoScreen({super.key});

  @override
  ConsumerState<RestaurantDemoScreen> createState() =>
      _RestaurantDemoScreenState();
}

class _RestaurantDemoScreenState extends ConsumerState<RestaurantDemoScreen> {
  List<Restaurant>? restaurants;
  bool isLoading = false;
  String? error;

  @override
  void initState() {
    super.initState();
    _fetchRestaurants();
  }

  Future<void> _fetchRestaurants() async {
    setState(() {
      isLoading = true;
      error = null;
    });

    try {
      final restaurantRepository = ref.read(restaurantRepositoryProvider);
      final result = await restaurantRepository.getRestaurants(limit: 10);

      if (result.data != null) {
        setState(() {
          restaurants = result.data;
          isLoading = false;
        });
        print('✅ Successfully fetched ${result.data!.length} restaurants');
      } else if (result.error != null) {
        setState(() {
          error = result.error!.message;
          isLoading = false;
        });
        print('❌ Error fetching restaurants: ${result.error!.message}');
      }
    } catch (e) {
      setState(() {
        error = 'Unexpected error: $e';
        isLoading = false;
      });
      print('💥 Exception caught: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212), // Dark background
      appBar: AppBar(
        title: const Text(
          'Restaurant Demo - Firebase Test',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF121212),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.bug_report, color: Colors.white),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const FirebaseDebugScreen(),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: _fetchRestaurants,
          ),
        ],
      ),
      body: Column(
        children: [
          // Data Mode Toggle
          Container(
            padding: const EdgeInsets.all(16),
            child: const DataModeToggle(),
          ),

          // Status Info
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF1f1f1f),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFF333333)),
            ),
            child: Row(
              children: [
                Icon(
                  isLoading
                      ? Icons.sync
                      : (error != null ? Icons.error : Icons.check_circle),
                  color: isLoading
                      ? const Color(0xFF5B86FC)
                      : (error != null
                            ? const Color(0xFFCF6679)
                            : const Color(0xFF03DAC5)),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    isLoading
                        ? 'Loading restaurants...'
                        : error != null
                        ? 'Error: $error'
                        : 'Loaded ${restaurants?.length ?? 0} restaurants',
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Restaurant List
          Expanded(child: _buildContent()),
        ],
      ),
    );
  }

  Widget _buildContent() {
    if (isLoading) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF5B86FC)),
            ),
            SizedBox(height: 16),
            Text(
              'Fetching restaurants from Firebase...',
              style: TextStyle(color: Colors.white70),
            ),
          ],
        ),
      );
    }

    if (error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, color: Color(0xFFCF6679), size: 64),
            const SizedBox(height: 16),
            Text(
              'Failed to load restaurants',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Text(
                error!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70, fontSize: 14),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _fetchRestaurants,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF5B86FC),
                foregroundColor: Colors.black,
              ),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (restaurants == null || restaurants!.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.restaurant, color: Colors.white38, size: 64),
            SizedBox(height: 16),
            Text(
              'No restaurants found',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Try switching data modes or check your Firebase connection',
              style: TextStyle(color: Colors.white70, fontSize: 14),
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: restaurants!.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final restaurant = restaurants![index];
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF1f1f1f),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xFF333333)),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFF5B86FC),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Text(
                    restaurant.name.isNotEmpty
                        ? restaurant.name[0].toUpperCase()
                        : 'R',
                    style: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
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
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    if (restaurant.cuisine.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        restaurant.cuisine,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF03DAC5).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(
                    color: const Color(0xFF03DAC5).withOpacity(0.3),
                  ),
                ),
                child: Text(
                  'ID: ${restaurant.id}',
                  style: const TextStyle(
                    color: Color(0xFF03DAC5),
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
