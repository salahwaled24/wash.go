class SupportRequest {
  final String subject;
  final String content;

  SupportRequest({required this.subject, required this.content});

  Map<String, dynamic> toJson() => {'subject': subject, 'content': content};
}
