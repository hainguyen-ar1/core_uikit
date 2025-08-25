import 'package:equatable/equatable.dart';

class UIKITImageResource extends Equatable {
  final int? id;
  final String? localPath;
  final String? networkUrl;
  final bool isNetworkImage;

  const UIKITImageResource({
    this.id,
    this.localPath,
    this.networkUrl,
    required this.isNetworkImage,
  });

  String get tag => isNetworkImage
      ? '${id ?? 0}_${isNetworkImage.toString()}_${networkUrl ?? ''}'
      : '${id ?? 0}_${isNetworkImage.toString()}_${localPath ?? ''}';

  @override
  List<Object?> get props => [id, localPath, networkUrl, isNetworkImage];
}
