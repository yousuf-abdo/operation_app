import 'package:flutter/material.dart';
import 'package:operation_app/core/functaions/extensions.dart';
import 'package:operation_app/features/flight_landing/model/flight_landing_response_model.dart';

class FlightInfoCard extends StatelessWidget {
  final FlightLandingResponseModel towerData;   // نوع الموديل الفعلي
  const FlightInfoCard({super.key, required this.towerData});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.flight_land_rounded,
                    color: theme.colorScheme.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    towerData.flightNoName ?? '-',
                    style: theme.textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const Divider(height: 20),
            Row(
              children: [
                Expanded(child: _InfoItem(label: 'From', value: towerData.airportFromNameEn??towerData.airportFromNameAr)),
                Expanded(child: _InfoItem(label: 'To', value: towerData.airportToNameEn??towerData.airportToNameAr)),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(child: _InfoItem(label: 'Landing Date', value: formatDate(towerData.landingDate))),
                Expanded(child: _InfoItem(label: 'ETD', value: formatTime(towerData.atd))),
                Expanded(child: _InfoItem(label: 'Registration', value: towerData.registration)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  final String label;
  final String? value;
  const _InfoItem({required this.label, this.value});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Text('$label: ', style: theme.textTheme.bodySmall),
        Expanded(
          child: Text(
            value ?? '-',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium
                ?.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}