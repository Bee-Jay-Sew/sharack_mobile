import 'package:flutter/material.dart';
import '10.1_DueDeliveries.dart';
import '10.2_completedDeliveries.dart';

class DeliveriesPage extends StatefulWidget {
  const DeliveriesPage({Key? key}) : super(key: key);

  @override
  State<DeliveriesPage> createState() => _DeliveriesPageState();
}

class _DeliveriesPageState extends State<DeliveriesPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Sample data for late deliveries
  final List<Map<String, String>> lateDeliveries = [
    {
      'store': 'Store A',
      'address': '123 Main Street, City Center',
      'contact': '+1 234 567 8900',
      'status': 'Out for Delivery',
    },
    {
      'store': 'Store B',
      'address': '456 Oak Avenue, Downtown',
      'contact': '+1 234 567 8901',
      'status': 'Pending',
    },
    {
      'store': 'Store C',
      'address': '789 Pine Road, Suburb',
      'contact': '+1 234 567 8902',
      'status': 'In Transit',
    },
    {
      'store': 'Store D',
      'address': '321 Elm Lane, Midtown',
      'contact': '+1 234 567 8903',
      'status': 'Delayed',
    },
    {
      'store': 'Store E',
      'address': '654 Maple Drive, Uptown',
      'contact': '+1 234 567 8904',
      'status': 'Out for Delivery',
    },
  ];

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Out for Delivery':
        return Colors.blue;
      case 'Pending':
        return Colors.orange;
      case 'In Transit':
        return Colors.purple;
      case 'Delayed':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Deliveries',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        centerTitle: false,
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.blue,
          unselectedLabelColor: Colors.grey,
          indicatorColor: Colors.blue,
          tabs: const [
            Tab(text: 'Due Today'),
            Tab(text: 'Late'),
            Tab(text: 'History'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Due Today Tab
          _buildDueTodayTab(),
          // Late Tab
          _buildLateTab(),
          // History Tab
          _buildHistoryTab(),
        ],
      ),
    );
  }

  Widget _buildDueTodayTab() {
    return const DueDeliveriesWidget();
  }

  Widget _buildLateTab() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      itemCount: lateDeliveries.length,
      itemBuilder: (context, index) {
        final delivery = lateDeliveries[index];
        final statusColor = _getStatusColor(delivery['status']!);

        return Container(
          margin: const EdgeInsets.only(bottom: 12.0),
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Store Name and Status
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    delivery['store']!,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      delivery['status']!,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: statusColor,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Address
              Row(
                children: [
                  Icon(
                    Icons.location_on,
                    size: 16,
                    color: Colors.grey[500],
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      delivery['address']!,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              // Contact
              Row(
                children: [
                  Icon(
                    Icons.phone,
                    size: 16,
                    color: Colors.grey[500],
                  ),
                  const SizedBox(width: 8),
                  Text(
                    delivery['contact']!,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHistoryTab() {
    return const CompletedDeliveriesWidget();
  }
}
