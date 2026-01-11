class AppUser {
  final String uid;
  final String email;
  final String name;

  final double balance;

  // ✅ NEW
  final String phone;
  final String address;

  // Card fields
  final String cardNumber;
  final String validThru;
  final String cvv;

  AppUser({
    required this.uid,
    required this.email,
    required this.name,
    required this.balance,

    // ✅ NEW
    required this.phone,
    required this.address,

    required this.cardNumber,
    required this.validThru,
    required this.cvv,
  });

  factory AppUser.fromMap(Map<String, dynamic> data, String documentId) {
    return AppUser(
      uid: documentId,
      email: (data['email'] ?? '').toString(),
      name: (data['name'] ?? 'Guest User').toString(),
      balance: (data['balance'] as num?)?.toDouble() ?? 0.0,

      // ✅ NEW (backwards compatible)
      phone: (data['phone'] ?? '').toString(),
      address: (data['address'] ?? '').toString(),

      cardNumber: (data['cardNumber'] ?? '**** **** **** 0000').toString(),
      validThru: (data['validThru'] ?? '01/30').toString(),
      cvv: (data['cvv'] ?? '***').toString(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'name': name,
      'balance': balance,

      // ✅ NEW
      'phone': phone,
      'address': address,

      'cardNumber': cardNumber,
      'validThru': validThru,
      'cvv': cvv,
    };
  }

  AppUser copyWith({
    String? email,
    String? name,
    double? balance,

    // ✅ NEW
    String? phone,
    String? address,

    String? cardNumber,
    String? validThru,
    String? cvv,
  }) {
    return AppUser(
      uid: uid,
      email: email ?? this.email,
      name: name ?? this.name,
      balance: balance ?? this.balance,

      // ✅ NEW
      phone: phone ?? this.phone,
      address: address ?? this.address,

      cardNumber: cardNumber ?? this.cardNumber,
      validThru: validThru ?? this.validThru,
      cvv: cvv ?? this.cvv,
    );
  }
}
