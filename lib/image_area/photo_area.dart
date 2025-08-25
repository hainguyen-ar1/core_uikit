import 'package:com_uikit/image_area/grid_photo_gallery.dart';
import 'package:com_uikit/image_picker/image_picker.dart';
import 'package:com_uikit/uikit.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:photo_manager/photo_manager.dart';

class PhotoArea extends StatelessWidget {
  final List<String> images;
  final VoidCallback? onHidePhotoArea;
  final bool isMultipleSelection;

  final Function(List<String>) onSelectImages;
  const PhotoArea(
      {super.key,
      this.onHidePhotoArea,
      required this.isMultipleSelection,
      required this.onSelectImages,
      required this.images});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        DottedBorder(
          color: darkGrey,
          strokeWidth: 1,
          child: GestureDetector(
            onTap: () => _checkPermissionAndOpenImagePicker(context),
            child: AbsorbPointer(
              child: Container(
                  alignment: Alignment.center,
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      images.isNotEmpty
                          ? GridPhotoGallery(
                              images: images,
                            )
                          : Column(
                              children: [
                                Icon(
                                  isMultipleSelection
                                      ? Icons.filter_rounded
                                      : Icons.image_outlined,
                                  size: 100.h,
                                  color: ThemeProvider.instance.primaryColor,
                                ),
                                const Padding(
                                  padding: EdgeInsets.symmetric(vertical: 8),
                                  child: Text(
                                    'Empty',
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ],
                            ),
                      const SizedBox(
                        height: 10,
                      ),
                      Text(
                        'Add Image',
                        style: ThemeProvider.instance.textStyleMed16
                            .copyWith(decoration: TextDecoration.underline),
                      )
                    ],
                  )),
            ),
          ),
        ),
        Positioned(
            top: 0,
            right: 0,
            child: TextButton(
                onPressed: onHidePhotoArea, child: const Text('Hide')))
      ],
    );
  }

  Future<void> _checkPermissionAndOpenImagePicker(BuildContext context) async {
    var permission = await PhotoManager.requestPermissionExtend();

    if (permission.isAuth == true) {
      if (context.mounted) {
        pickAssets(
          context: context,
          maxCount: isMultipleSelection ? 10 : 1,
          requestType: RequestType.image,
          callBack: (list) {
            onSelectImages(list);
          },
        );
      }
    } else {
      PhotoManager.openSetting();
    }
  }
}
