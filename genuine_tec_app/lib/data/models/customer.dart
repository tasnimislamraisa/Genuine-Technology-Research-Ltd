import '../../core/constants/api_constants.dart';

class Customer {
  final int id;
  final String name;
  final String phone;
  final String email;
  final String address;
  final double balance;
  final String imagePath;

  Customer({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.address,
    required this.balance,
    required this.imagePath,
  });

  factory Customer.fromJson(Map<String, dynamic> json) {
    String pickString(List<String> keys) {
      for (final k in keys) {
        final v = json[k];
        if (v != null && v.toString().trim().isNotEmpty) return v.toString();
      }
      return "";
    }

    int pickInt(List<String> keys) {
      for (final k in keys) {
        final v = json[k];
        if (v is int) return v;
        if (v != null) {
          final parsed = int.tryParse(v.toString());
          if (parsed != null) return parsed;
        }
      }
      return 0;
    }

    double pickDouble(List<String> keys) {
      for (final k in keys) {
        final v = json[k];
        if (v is double) return v;
        if (v is int) return v.toDouble();
        if (v != null) {
          final parsed = double.tryParse(v.toString());
          if (parsed != null) return parsed;
        }
      }
      return 0.0;
    }

    final rawImage = pickString([
      "ImagePath",
      "CustomerImagePath",
      "CustomerImage",
      "imagePath",
    ]);

    return Customer(
      id: pickInt(["Id", "CustomerId", "CustomerID", "id"]),
      name: pickString(["Name", "CustomerName", "Customer", "name"]),
      phone: pickString(["Phone", "Mobile", "ContactNo", "phone"]),
      email: pickString(["Email", "email"]),
      address: pickString(["Address", "CustomerAddress", "address"]),
      balance: pickDouble(["Balance", "balance"]),
      imagePath: rawImage,
    );
  }

  /// Full image URL
  String get imageUrl {
    if (imagePath.isEmpty) return "";
    // If already absolute, return as-is
    if (imagePath.startsWith("http")) return imagePath;
    return "${ApiConstants.imageBaseLink}${imagePath.startsWith("/") ? imagePath.substring(1) : imagePath}";
  }
}
