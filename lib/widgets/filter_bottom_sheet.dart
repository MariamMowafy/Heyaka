import 'package:flutter/material.dart';
import '../config/theme.dart';
import '../utils/constants.dart';
import '../utils/formatters.dart';

class FilterBottomSheet extends StatefulWidget {
  final List<String> productTypes;
  final String? selectedType;
  final Function(String?) onTypeSelected;

  const FilterBottomSheet({
    Key? key,
    required this.productTypes,
    this.selectedType,
    required this.onTypeSelected,
  }) : super(key: key);

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  late String? _selectedType;

  @override
  void initState() {
    super.initState();
    _selectedType = widget.selectedType;
  }

  // Helper method to build the radio/type item UI
  Widget _buildTypeItem(BuildContext context, String? type, String label) {
    final isSelected = _selectedType == type;

    return GestureDetector(
      onTap: () {
        setState(() => _selectedType = type);
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? AppTheme.primaryColor : Colors.grey[300]!,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? AppTheme.primaryColor : Colors.grey[400]!,
                ),
              ),
              child: isSelected
                  ? Container(
                      margin: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: AppTheme.primaryColor,
                        shape: BoxShape.circle,
                      ),
                    )
                  : null,
            ),
            SizedBoxes.w16,
            Text(
              label,
              style: const TextStyle(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Determine a dynamic max height (e.g., 80% of screen height)
    final maxSheetHeight = MediaQuery.of(context).size.height * 0.8;
    
    return Container(
      constraints: BoxConstraints(maxHeight: maxSheetHeight), // Prevents overflow and keyboard issues
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          // Use mainAxisSize.min, but the Expanded widget handles the scrolling content
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- HEADER ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Filter by Type',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(Icons.close),
                ),
              ],
            ),
            SizedBoxes.h16,

            // --- 'ALL PRODUCTS' ITEM ---
            _buildTypeItem(context, null, 'All Products'),
            SizedBoxes.h12,

            // --- SCROLLABLE LIST OF PRODUCT TYPES ---
            // The fix for overflow: Expanded forces the ListView to use only available space.
            Expanded(
              child: ListView.separated(
                // shrinkWrap: true is only strictly necessary if the list itself is small,
                // but setting it to false is usually better for performance unless nesting problems arise.
                // We'll leave it out for better performance.
                padding: EdgeInsets.zero,
                itemCount: widget.productTypes.length,
                itemBuilder: (context, index) {
                  final type = widget.productTypes[index];
                  return _buildTypeItem(
                    context, 
                    type, 
                    Formatters.capitalizeFirstLetter(type)
                  );
                },
                // Replaces the fixed height padding for dynamic list spacing
                separatorBuilder: (context, index) => const SizedBox(height: 12),
              ),
            ),
            
            SizedBoxes.h24,
            
            // --- FOOTER BUTTONS ---
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[300],
                      foregroundColor: AppTheme.textDark,
                    ),
                    child: const Text('Cancel'),
                  ),
                ),
                SizedBoxes.w16,
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      widget.onTypeSelected(_selectedType);
                      Navigator.pop(context);
                    },
                    child: const Text('Apply'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}