enum SubscriptionPlan { free, daily, weekly }

class SubscriptionModel {
  final bool isSubscribed;
  final SubscriptionPlan plan;
  final String? phoneNumber;
  final DateTime? subscribedAt;
  final DateTime? expiresAt;
  final String? transactionId;
  final int scansRemainingFree;

  const SubscriptionModel({
    this.isSubscribed = false,
    this.plan = SubscriptionPlan.free,
    this.phoneNumber,
    this.subscribedAt,
    this.expiresAt,
    this.transactionId,
    this.scansRemainingFree = 3,
  });

  bool get isPremium => isSubscribed && (expiresAt == null || expiresAt!.isAfter(DateTime.now()));

  SubscriptionModel copyWith({
    bool? isSubscribed,
    SubscriptionPlan? plan,
    String? phoneNumber,
    DateTime? subscribedAt,
    DateTime? expiresAt,
    String? transactionId,
    int? scansRemainingFree,
  }) {
    return SubscriptionModel(
      isSubscribed: isSubscribed ?? this.isSubscribed,
      plan: plan ?? this.plan,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      subscribedAt: subscribedAt ?? this.subscribedAt,
      expiresAt: expiresAt ?? this.expiresAt,
      transactionId: transactionId ?? this.transactionId,
      scansRemainingFree: scansRemainingFree ?? this.scansRemainingFree,
    );
  }

  Map<String, dynamic> toJson() => {
    'isSubscribed': isSubscribed,
    'plan': plan.name,
    'phoneNumber': phoneNumber,
    'subscribedAt': subscribedAt?.toIso8601String(),
    'expiresAt': expiresAt?.toIso8601String(),
    'transactionId': transactionId,
    'scansRemainingFree': scansRemainingFree,
  };

  factory SubscriptionModel.fromJson(Map<String, dynamic> json) => SubscriptionModel(
    isSubscribed: json['isSubscribed'] ?? false,
    plan: SubscriptionPlan.values.firstWhere(
      (e) => e.name == json['plan'],
      orElse: () => SubscriptionPlan.free,
    ),
    phoneNumber: json['phoneNumber'],
    subscribedAt: json['subscribedAt'] != null ? DateTime.tryParse(json['subscribedAt']) : null,
    expiresAt: json['expiresAt'] != null ? DateTime.tryParse(json['expiresAt']) : null,
    transactionId: json['transactionId'],
    scansRemainingFree: json['scansRemainingFree'] ?? 3,
  );
}
