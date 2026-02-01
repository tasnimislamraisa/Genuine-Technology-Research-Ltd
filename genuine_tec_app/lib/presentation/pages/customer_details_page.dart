import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../data/models/customer.dart';

class CustomerDetailsPage extends StatelessWidget {
  final Customer customer;

  const CustomerDetailsPage({super.key, required this.customer});

  Widget _infoRow(BuildContext context, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 90,
            child: Text(label, style: Theme.of(context).textTheme.bodyMedium),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              value.isEmpty ? "N/A" : value,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final imageUrl = customer.imageUrl;

    return Scaffold(
      appBar: AppBar(title: const Text("Customer Details")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Center(
              child: CircleAvatar(
                radius: 48,
                backgroundColor: Colors.grey.shade200,
                child: ClipOval(
                  child: imageUrl.isEmpty
                      ? const Icon(Icons.person, size: 46)
                      : CachedNetworkImage(
                          imageUrl: imageUrl,
                          width: 96,
                          height: 96,
                          fit: BoxFit.cover,
                          errorWidget: (_, __, ___) =>
                              const Icon(Icons.person, size: 46),
                          placeholder: (_, __) => const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        ),
                ),
              ),
            ),
            const SizedBox(height: 18),
            Card(
              elevation: 0,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _infoRow(context, "ID", customer.id.toString()),
                    _infoRow(context, "Name", customer.name),
                    _infoRow(context, "Phone", customer.phone),
                    _infoRow(context, "Email", customer.email),
                    _infoRow(context, "Address", customer.address),
                    _infoRow(context, "Balance",
                        customer.balance.toStringAsFixed(2)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
