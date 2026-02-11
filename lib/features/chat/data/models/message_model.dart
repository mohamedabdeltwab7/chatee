class MessageModel {
  final String senderId;
  final String receiverId;
  final String text;
  final DateTime dateTime;

  MessageModel({
    required this.text,
    required this.senderId,
    required this.receiverId,
    required this.dateTime,
  });

  Map<String, dynamic> toMap() {
    return {
      "senderId": senderId,
      "receiverId": receiverId,
      "text": text,
      "dateTime": dateTime.toIso8601String(),
    };
  }

  factory MessageModel.formMap(Map<String, dynamic> map) {
    return MessageModel(
      text: map["text"],
      senderId: map["senderId"],
      receiverId: map["receiverId"],
      dateTime: DateTime.parse(map['dateTime']),
    );
  }
}
