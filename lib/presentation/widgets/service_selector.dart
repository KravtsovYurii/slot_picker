import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/service.dart';
import '../bloc/booking_bloc.dart';
import '../bloc/booking_event.dart';

class ServiceSelector extends StatelessWidget {
  final List<Service> services;
  final Service? selectedService;

  const ServiceSelector({
    super.key,
    required this.services,
    this.selectedService,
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
                  Icons.spa_outlined,
                  color: theme.colorScheme.primary,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  'Послуга',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<Service>(
              initialValue: selectedService,
              hint: const Text('Оберіть послугу'),
              isExpanded: true,
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: theme.colorScheme.outline),
                ),
              ),
              items: services
                  .map(
                    (s) => DropdownMenuItem<Service>(
                      value: s,
                      child: Text('${s.name}  •  ${s.durationMin} хв'),
                    ),
                  )
                  .toList(),
              onChanged: (service) {
                if (service != null) {
                  context.read<BookingBloc>().add(ServiceSelected(service));
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
