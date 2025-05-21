class ContentUploadResponse {
  final String filename;
  final String contentType;

  ContentUploadResponse({
    required this.filename,
    required this.contentType,
  });

  factory ContentUploadResponse.fromJson(Map<String, dynamic> json) {
    return ContentUploadResponse(
      filename: json['filename'] ?? '',
      contentType: json['content_type'] ?? 'Image',
    );
  }
  //Make toJson method

  Map<String, dynamic> toJson() {
    return {
      'filename': extractFilename(filename),
      'content_type': contentType,
    };
  }
}

String extractFilename(String url) {
  Uri uri = Uri.parse(url);
  return uri.pathSegments.last;
}
