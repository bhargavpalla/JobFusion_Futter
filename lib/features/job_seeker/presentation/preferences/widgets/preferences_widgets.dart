import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../../core/theme/preferences_theme.dart';

class PreferenceInputCard extends StatefulWidget {
  const PreferenceInputCard({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    required this.icon,
    this.keyboardType = TextInputType.text,
    this.inputFormatters,
    this.prefixText,
  });

  final String label;
  final String value;
  final ValueChanged<String> onChanged;
  final IconData icon;
  final TextInputType keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final String? prefixText;

  @override
  State<PreferenceInputCard> createState() => _PreferenceInputCardState();
}

class _PreferenceInputCardState extends State<PreferenceInputCard> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.value);
  }

  @override
  void didUpdateWidget(covariant PreferenceInputCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value && _controller.text != widget.value) {
      _controller.text = widget.value;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: PreferencesTheme.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.label,
            style: const TextStyle(
              color: PreferencesTheme.labelMuted,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _controller,
            onChanged: widget.onChanged,
            keyboardType: widget.keyboardType,
            inputFormatters: widget.inputFormatters,
            decoration: InputDecoration(
              prefixIcon:
                  Icon(widget.icon, color: PreferencesTheme.labelMuted),
              prefixText: widget.prefixText,
              prefixStyle: const TextStyle(
                color: PreferencesTheme.textPrimary,
                fontWeight: FontWeight.w600,
              ),
              isDense: true,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide:
                    const BorderSide(color: PreferencesTheme.cardBorder),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide:
                    const BorderSide(color: PreferencesTheme.cardBorder),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: PreferencesTheme.brand),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PreferenceWeightSlider extends StatelessWidget {
  const PreferenceWeightSlider({
    super.key,
    required this.label,
    required this.percent,
    required this.onChanged,
  });

  final String label;
  final int percent;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: const TextStyle(
                color: PreferencesTheme.textPrimary,
                fontSize: 16,
              ),
            ),
            Text(
              '$percent%',
              style: const TextStyle(
                color: PreferencesTheme.brand,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ],
        ),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: PreferencesTheme.brand,
            inactiveTrackColor: PreferencesTheme.sliderInactive,
            thumbColor: Colors.white,
            overlayColor: PreferencesTheme.brand.withValues(alpha: 0.12),
          ),
          child: Slider(
            value: percent.toDouble(),
            min: 0,
            max: 100,
            divisions: 100,
            label: '$percent%',
            onChanged: (value) => onChanged(value.round()),
          ),
        ),
      ],
    );
  }
}
