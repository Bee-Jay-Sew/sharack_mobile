import 'package:flutter/material.dart';

class DueDeliveriesWidget extends StatelessWidget {
  const DueDeliveriesWidget({Key? key}) : super(key: key);

  final List<Map<String, String>> dueDeliveries = const [
    {
      'store': 'Store F',
      'address': '10 First Ave, Central',
      'contact': '+1 234 567 8910',
      'status': 'Ready for Pickup',
    },
    {
      'store': 'Store G',
      'address': '22 Second St, Riverside',
      'contact': '+1 234 567 8911',
      'status': 'Scheduled',
    },
    {
      'store': 'Store H',
      'address': '33 Third Blvd, Market',
      'contact': '+1 234 567 8912',
      'status': 'Assigned',
    },
  ];

  Color _statusColor(String s) {
    switch (s) {
      case 'Ready for Pickup':
        return Colors.green;
      case 'Scheduled':
        return Colors.blue;
      case 'Assigned':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      itemCount: dueDeliveries.length,
      itemBuilder: (context, index) {
        final d = dueDeliveries[index];
        final color = _statusColor(d['status']!);
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    d['store']!,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      d['status']!,
                      style: TextStyle(fontSize: 12, color: color, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Icon(Icons.location_on, size: 16, color: Colors.grey[600]),
                  const SizedBox(width: 8),
                  Expanded(child: Text(d['address']!, style: TextStyle(color: Colors.grey[700])))
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(Icons.phone, size: 16, color: Colors.grey[600]),
                  const SizedBox(width: 8),
                  Text(d['contact']!, style: TextStyle(color: Colors.grey[700])),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
