import 'package:flutter/material.dart';

class CompletedDeliveriesWidget extends StatelessWidget {
  const CompletedDeliveriesWidget({Key? key}) : super(key: key);

  final List<Map<String, String>> completed = const [
    {
      'store': 'Store X',
      'address': '1 Victory Road, Old Town',
      'contact': '+1 234 567 8950',
      'status': 'Delivered',
    },
    {
      'store': 'Store Y',
      'address': '5 Market St, Crossroads',
      'contact': '+1 234 567 8951',
      'status': 'Delivered',
    },
    {
      'store': 'Store Z',
      'address': '9 Ocean Ave, Seaside',
      'contact': '+1 234 567 8952',
      'status': 'Delivered',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      itemCount: completed.length,
      itemBuilder: (context, index) {
        final d = completed[index];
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
                      color: Colors.green.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text(
                      'Delivered',
                      style: TextStyle(fontSize: 12, color: Colors.green, fontWeight: FontWeight.w600),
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
