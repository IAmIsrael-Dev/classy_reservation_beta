import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_theme.dart';
import '../providers/data_mode_provider.dart';

class DataModeToggle extends ConsumerWidget {
  final bool isCompact;

  const DataModeToggle({super.key, this.isCompact = false});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dataMode = ref.watch(dataModeProvider);
    final dataModeNotifier = ref.read(dataModeProvider.notifier);

    if (isCompact) {
      return _buildCompactToggle(context, dataMode, dataModeNotifier);
    }

    return _buildFullToggle(context, dataMode, dataModeNotifier);
  }

  Widget _buildCompactToggle(
    BuildContext context,
    DataMode dataMode,
    DataModeNotifier notifier,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTheme.dividerColor, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            dataMode == DataMode.mock ? Icons.memory : Icons.cloud,
            size: 16,
            color: dataMode == DataMode.mock
                ? Colors.orange
                : AppTheme.primaryColor,
          ),
          const SizedBox(width: 6),
          Text(
            notifier.currentModeText,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppTheme.onSurfaceColor,
            ),
          ),
          const SizedBox(width: 4),
          GestureDetector(
            onTap: () => _showDataModeDialog(context, dataMode, notifier),
            child: Icon(
              Icons.keyboard_arrow_down,
              size: 16,
              color: AppTheme.mutedColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFullToggle(
    BuildContext context,
    DataMode dataMode,
    DataModeNotifier notifier,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            dataMode == DataMode.mock
                ? Colors.orange.withOpacity(0.1)
                : AppTheme.primaryColor.withOpacity(0.1),
            dataMode == DataMode.mock
                ? Colors.orange.withOpacity(0.05)
                : AppTheme.primaryColor.withOpacity(0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: dataMode == DataMode.mock
              ? Colors.orange.withOpacity(0.3)
              : AppTheme.primaryColor.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: dataMode == DataMode.mock
                  ? Colors.orange.withOpacity(0.2)
                  : AppTheme.primaryColor.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              dataMode == DataMode.mock ? Icons.memory : Icons.cloud,
              color: dataMode == DataMode.mock
                  ? Colors.orange
                  : AppTheme.primaryColor,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Data Source: ${notifier.currentModeText}',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.onBackgroundColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  dataMode == DataMode.mock
                      ? 'Using offline mock data for testing'
                      : 'Connected to Firebase Firestore',
                  style: TextStyle(fontSize: 14, color: AppTheme.mutedColor),
                ),
              ],
            ),
          ),
          Switch(
            value: dataMode == DataMode.firebase,
            onChanged: (value) {
              notifier.setDataMode(value ? DataMode.firebase : DataMode.mock);
            },
            activeColor: AppTheme.primaryColor,
            inactiveThumbColor: Colors.orange,
            inactiveTrackColor: Colors.orange.withOpacity(0.3),
          ),
        ],
      ),
    );
  }

  void _showDataModeDialog(
    BuildContext context,
    DataMode currentMode,
    DataModeNotifier notifier,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.cardColor,
        title: Text(
          'Select Data Source',
          style: TextStyle(
            color: AppTheme.onBackgroundColor,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildDataModeOption(
              context,
              DataMode.mock,
              currentMode,
              notifier,
              'Mock Data',
              'Use offline test data',
              Icons.memory,
              Colors.orange,
            ),
            const SizedBox(height: 8),
            _buildDataModeOption(
              context,
              DataMode.firebase,
              currentMode,
              notifier,
              'Live Data',
              'Connect to Firebase Firestore',
              Icons.cloud,
              AppTheme.primaryColor,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDataModeOption(
    BuildContext context,
    DataMode mode,
    DataMode currentMode,
    DataModeNotifier notifier,
    String title,
    String subtitle,
    IconData icon,
    Color color,
  ) {
    final isSelected = mode == currentMode;

    return GestureDetector(
      onTap: () {
        notifier.setDataMode(mode);
        Navigator.of(context).pop();
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.1) : AppTheme.surfaceColor,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? color : AppTheme.dividerColor,
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppTheme.onSurfaceColor,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 12, color: AppTheme.mutedColor),
                  ),
                ],
              ),
            ),
            if (isSelected) Icon(Icons.check_circle, color: color, size: 20),
          ],
        ),
      ),
    );
  }
}
