import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../domain/entities/time_slot.dart';
import '../bloc/booking_bloc.dart';
import '../bloc/booking_event.dart';

class SlotsGrid extends StatelessWidget {
  final List<TimeSlot> slots;
  final TimeSlot? selectedSlot;
  final bool hasServiceSelected;

  const SlotsGrid({
    super.key,
    required this.slots,
    this.selectedSlot,
    required this.hasServiceSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: theme.colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.access_time_outlined,
                  color: theme.colorScheme.primary,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  'Доступний час',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildBody(context),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    if (!hasServiceSelected) {
      return _EmptyHint(
        icon: Icons.touch_app_outlined,
        message: 'Спочатку оберіть послугу',
      );
    }

    if (slots.isEmpty) {
      return _EmptyHint(
        icon: Icons.event_busy_outlined,
        message: 'Немає доступних слотів на цей день',
      );
    }

    final hasAvailable = slots.any((s) => s.isAvailable);
    if (!hasAvailable) {
      return _EmptyHint(
        icon: Icons.event_busy_outlined,
        message: 'На цей день усі слоти зайняті',
      );
    }

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: slots
          .map(
            (slot) => _SlotChip(slot: slot, isSelected: slot == selectedSlot),
          )
          .toList(),
    );
  }
}

class _SlotChip extends StatelessWidget {
  final TimeSlot slot;
  final bool isSelected;

  const _SlotChip({required this.slot, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final timeLabel = DateFormat('HH:mm').format(slot.start);

    final isAvailable = slot.isAvailable;

    Color bgColor;
    Color textColor;
    Color borderColor;

    if (isSelected) {
      bgColor = colorScheme.primary;
      textColor = colorScheme.onPrimary;
      borderColor = colorScheme.primary;
    } else if (isAvailable) {
      bgColor = colorScheme.primaryContainer;
      textColor = colorScheme.onPrimaryContainer;
      borderColor = colorScheme.primary.withValues(alpha: 0.4);
    } else {
      bgColor = colorScheme.surfaceContainerHighest;
      textColor = colorScheme.onSurface.withValues(alpha: 0.38);
      borderColor = colorScheme.outlineVariant;
    }

    final chip = AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: borderColor),
        boxShadow: isSelected
            ? [
                BoxShadow(
                  color: colorScheme.primary.withValues(alpha: 0.3),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: InkWell(
        onTap: isAvailable
            ? () => context.read<BookingBloc>().add(SlotTapped(slot))
            : null,
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Text(
            timeLabel,
            style: TextStyle(
              color: textColor,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );

    if (!isAvailable && slot.reason != null) {
      return Tooltip(
        message: _tooltipMessage(slot),
        preferBelow: false,
        child: chip,
      );
    }

    return chip;
  }

  String _tooltipMessage(TimeSlot slot) {
    switch (slot.status) {
      case SlotStatus.past:
        return slot.reason ?? 'Час вже минув';
      case SlotStatus.breakTime:
        return 'Перерва: ${slot.reason}';
      case SlotStatus.occupied:
        return 'Зайнято: ${slot.reason}';
      case SlotStatus.outOfHours:
        return 'Поза робочим часом';
      default:
        return slot.reason ?? '';
    }
  }
}

class _EmptyHint extends StatelessWidget {
  final IconData icon;
  final String message;

  const _EmptyHint({required this.icon, required this.message});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 40,
              color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.5),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
