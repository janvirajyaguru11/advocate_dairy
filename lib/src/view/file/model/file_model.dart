class FileModel {
  final String fileName;
  final String base64Data;

  FileModel({required this.fileName, required this.base64Data});

  factory FileModel.fromHttpBinResponse(Map<String, dynamic> data) {
    final base64Image = (data['files']['file'] as String?)?.split(',').last ?? '';
    final fileName = data['form']['name'] ?? 'unknown';
    return FileModel(fileName: fileName, base64Data: base64Image);
  }
}
