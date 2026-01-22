import 'dart:convert';

class NotificationModel {
  final String id;
  final String title;
  final String body;
  final String sentAt;
  final Payload payload;

  NotificationModel({
    required this.id,
    required this.title,
    required this.body,
    required this.sentAt,
    required this.payload,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    final rawPayload = json['payload'];
    late final Payload payload;

    if (rawPayload is String) {
      payload = Payload.fromJson(jsonDecode(rawPayload));
    } else if (rawPayload is Map<String, dynamic>) {
      payload = Payload.fromJson(rawPayload);
    } else {
      throw Exception("Invalid payload format: $rawPayload");
    }

    return NotificationModel(
      id: json['id'],
      title: json['title'],
      body: json['body'],
      sentAt: json['sent_at'],
      payload: payload,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'body': body,
      'sent_at': sentAt,
      'payload': payload.toJson(),
    };
  }
}

class Payload {
  final String rentalId;

  Payload({required this.rentalId});

  factory Payload.fromJson(Map<String, dynamic> json) {
    return Payload(rentalId: json['rentalId']);
  }

  Map<String, dynamic> toJson() {
    return {'rentalId': rentalId};
  }
}
