import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/providers/repository_providers.dart';
import '../../../presentation/providers/data_mode_provider.dart';

class FirebaseDebugScreen extends ConsumerStatefulWidget {
  const FirebaseDebugScreen({super.key});

  @override
  ConsumerState<FirebaseDebugScreen> createState() =>
      _FirebaseDebugScreenState();
}

class _FirebaseDebugScreenState extends ConsumerState<FirebaseDebugScreen> {
  Map<String, dynamic> debugInfo = {};
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    _runDiagnostics();
  }

  Future<void> _runDiagnostics() async {
    setState(() {
      isLoading = true;
      debugInfo.clear();
    });

    try {
      // Firebase Core Status
      debugInfo['firebase_initialized'] = Firebase.apps.isNotEmpty;
      debugInfo['firebase_app_name'] = Firebase.apps.isNotEmpty
          ? Firebase.app().name
          : 'Not initialized';

      // Firestore Status
      try {
        final firestore = FirebaseFirestore.instance;
        debugInfo['firestore_instance'] = 'Available';

        // Test Firestore connection
        final testDoc = firestore.collection('_test').doc('_connection');
        await testDoc.set({'timestamp': FieldValue.serverTimestamp()});
        await testDoc.delete();
        debugInfo['firestore_connection'] = 'Connected ✅';
      } catch (e) {
        debugInfo['firestore_connection'] = 'Failed: $e';
      }

      // Data Mode
      final dataMode = ref.read(dataModeProvider);
      debugInfo['data_mode'] = dataMode.toString();

      // Test Restaurant Service
      try {
        final restaurantRepository = ref.read(restaurantRepositoryProvider);
        final result = await restaurantRepository.getRestaurants(limit: 1);

        if (result.data != null) {
          debugInfo['restaurant_service'] =
              'Working ✅ (${result.data!.length} restaurants)';
        } else if (result.error != null) {
          debugInfo['restaurant_service'] = 'Error: ${result.error!.message}';
        } else {
          debugInfo['restaurant_service'] = 'Unknown response';
        }
      } catch (e) {
        debugInfo['restaurant_service'] = 'Exception: $e';
      }

      // Direct Firestore Test (if in Firebase mode)
      if (dataMode == DataMode.firebase) {
        try {
          final snapshot = await FirebaseFirestore.instance
              .collection('restaurants')
              .limit(1)
              .get();
          debugInfo['direct_firestore_test'] =
              'Success ✅ (${snapshot.docs.length} docs)';
        } catch (e) {
          debugInfo['direct_firestore_test'] = 'Failed: $e';
        }
      } else {
        debugInfo['direct_firestore_test'] = 'Skipped (Mock mode)';
      }
    } catch (e) {
      debugInfo['diagnostic_error'] = e.toString();
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text(
          'Firebase Debug Screen',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF121212),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: _runDiagnostics,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            const Text(
              'Firebase Diagnostics',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'This screen tests Firebase connectivity and service functionality',
              style: TextStyle(color: Colors.white70, fontSize: 14),
            ),
            const SizedBox(height: 24),

            // Loading indicator
            if (isLoading)
              const Center(
                child: Column(
                  children: [
                    CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Color(0xFF5B86FC),
                      ),
                    ),
                    SizedBox(height: 16),
                    Text(
                      'Running diagnostics...',
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),

            // Debug info
            if (!isLoading && debugInfo.isNotEmpty)
              Expanded(
                child: ListView(
                  children: debugInfo.entries.map((entry) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1f1f1f),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: const Color(0xFF333333)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            entry.key.replaceAll('_', ' ').toUpperCase(),
                            style: const TextStyle(
                              color: Color(0xFF5B86FC),
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            entry.value.toString(),
                            style: TextStyle(
                              color: entry.value.toString().contains('✅')
                                  ? const Color(0xFF03DAC5)
                                  : entry.value
                                            .toString()
                                            .toLowerCase()
                                            .contains('error') ||
                                        entry.value
                                            .toString()
                                            .toLowerCase()
                                            .contains('failed')
                                  ? const Color(0xFFCF6679)
                                  : Colors.white,
                              fontSize: 14,
                              fontFamily: 'monospace',
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),

            // Action buttons
            if (!isLoading)
              Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _runDiagnostics,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF5B86FC),
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Text('Re-run Diagnostics'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF333333),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Text('Back'),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
