import 'dart:io';

import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';
import 'package:pellipandiri/views/sidemenu/package/packagesnewscreen.dart';
//AppLocalizations.of(context).yes,

class UploadAttchmentWidget extends StatefulWidget {
  final String labelText;
  final bool capturePhoto;
  final Function(File? pickedFile) onClick;

  const UploadAttchmentWidget({
    super.key,
    required this.labelText,
    this.capturePhoto = false,
    required this.onClick,
  });

  @override
  State<UploadAttchmentWidget> createState() => _UploadAttchmentWidgetState();
}

class _UploadAttchmentWidgetState extends State<UploadAttchmentWidget> {
  XFile? _pickedFile;

  final ImagePicker picker = ImagePicker();

  void pickImageFromGallery() async {
    debugPrint('pick Image from gallery');
    // Pick an image.
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    debugPrint(
      'Selected Image name ${image?.name} Path ${image?.path}',
    );
    _pickedFile = image;
    _cropImage();
  }

  void takePhotoFromCamera() async {
    debugPrint('Take photo from camera');
    // Capture a photo.
    final XFile? image = await picker.pickImage(source: ImageSource.camera);
    debugPrint(
      'Selected Image name ${image?.name} Path ${image?.path}',
    );
    _pickedFile = image;
    _cropImage();
  }

  CroppedFile? _croppedFile;

  Future<void> _cropImage() async {
    if (_pickedFile != null) {
      final croppedFile = await ImageCropper().cropImage(
        sourcePath: _pickedFile!.path,
        compressFormat: ImageCompressFormat.jpg,
        compressQuality: 100,
        uiSettings: [
          AndroidUiSettings(
              toolbarTitle: 'Cropper',
              toolbarColor: Colors.deepOrange,
              toolbarWidgetColor: Colors.white,
              initAspectRatio: CropAspectRatioPreset.original,
              lockAspectRatio: false),
          IOSUiSettings(
            title: 'Cropper',
          ),
          WebUiSettings(
            context: context,
            presentStyle: WebPresentStyle.dialog,
            size: const CropperSize(
              width: 520,
              height: 520,
            ),
            zoomable: true,
          ),
        ],
      );
      if (croppedFile != null) {
        setState(() {
          _croppedFile = croppedFile;
          widget.onClick(File(_croppedFile!.path));
        });
      }
    }
  }

  // Widget _menu() {
  //   return Row(
  //     mainAxisSize: MainAxisSize.min,
  //     children: [
  //       FloatingActionButton(
  //         onPressed: () {
  //           _clear();
  //         },
  //         backgroundColor: Colors.redAccent,
  //         tooltip: 'Delete',
  //         child: const Icon(Icons.delete),
  //       ),
  //       if (_croppedFile == null)
  //         Padding(
  //           padding: const EdgeInsets.only(left: 32.0),
  //           child: FloatingActionButton(
  //             onPressed: () {
  //               _cropImage();
  //             },
  //             backgroundColor: const Color(0xFFBC764A),
  //             tooltip: 'Crop',
  //             child: const Icon(Icons.crop),
  //           ),
  //         )
  //     ],
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Expanded(
              child: Text(
                widget.labelText,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.black,
                      fontWeight: FontWeight.normal,
                    ),
              ),
            ),
            PPCTextButton(
              titleText: AppLocalizations.of(context).choosefile,
              onClick: () {
                debugPrint('Choose file tapped');
                widget.capturePhoto
                    ? takePhotoFromCamera()
                    : pickImageFromGallery();
              },
              titleColor: Colors.white,
              borderColor: HexColor('FFC71D'),
              bgColor: HexColor('FFC71D'),
            ),
          ],
        ),
        (_pickedFile != null)
            ? Text(
                _pickedFile?.name ?? '',
                // overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.black,
                      fontWeight: FontWeight.normal,
                    ),
              )
            : const SizedBox(),
      ],
    );
  }
}

class DosAndDontsTextButton extends StatelessWidget {
  final String title;
  final VoidCallback? onClick;

  const DosAndDontsTextButton({
    super.key,
    required this.title,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 24.0,
        horizontal: 8.0,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            title,
            maxLines: 2,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
          ),
          PPCTextButton(
            titleText: AppLocalizations.of(context).clickhere,
            onClick: onClick,
            titleColor: Colors.white,
            borderColor: HexColor('FF6156'),
            bgColor: HexColor('FF6156'),
          )
        ],
      ),
    );
  }
}

class AddPhotoPlaceHolder extends StatefulWidget {
  final Function(File? pickedFile) onClick;
  final bool isPaiduser;
  const AddPhotoPlaceHolder({
    super.key,
    required this.onClick,
    this.isPaiduser = true,
  });

  @override
  State<AddPhotoPlaceHolder> createState() => _AddPhotoPlaceHolderState();
}

class _AddPhotoPlaceHolderState extends State<AddPhotoPlaceHolder> {
  XFile? _pickedFile;

  final ImagePicker picker = ImagePicker();
// int.parse(PPSingletonClass.instance.loggedInUser?.memberStatus ?? '0') >
//                                           0
  void pickImageFromGallery() async {
    debugPrint(
      'Check the member status ${PPSingletonClass.instance.loggedInUser?.memberStatus} converted to Int  ${int.parse(PPSingletonClass.instance.loggedInUser?.memberStatus ?? '0')} redirect value ${widget.isPaiduser}',
    );
    if (widget.isPaiduser) {
      debugPrint('Paid User');
      debugPrint('AddPhotoPlaceHolderState pick Image from gallery');
      // Pick an image.
      final XFile? image = await picker.pickImage(source: ImageSource.gallery);
      debugPrint(
        'Selected Image name ${image?.name} Path ${image?.path}',
      );
      _pickedFile = image;
      _cropImage();
    } else {
      debugPrint('Free User');
      debugPrint('He is free user lets redirect to packages');
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (BuildContext context) => const PackagesScreen(),
        ),
      );
    }
  }

  void takePhotoFromCamera() async {
    debugPrint('Take photo from camera');
    // Capture a photo.
    final XFile? image = await picker.pickImage(source: ImageSource.camera);
    debugPrint(
      'Selected Image name ${image?.name} Path ${image?.path}',
    );
    setState(() {
      _pickedFile = image;
      widget.onClick(File(_pickedFile!.path));
    });
  }

  CroppedFile? _croppedFile;

  Future<void> _cropImage() async {
    if (_pickedFile != null) {
      final croppedFile = await ImageCropper().cropImage(
        sourcePath: _pickedFile!.path,
        compressFormat: ImageCompressFormat.jpg,
        compressQuality: 100,
        uiSettings: [
          AndroidUiSettings(
              toolbarTitle: 'Cropper',
              toolbarColor: Colors.deepOrange,
              toolbarWidgetColor: Colors.white,
              initAspectRatio: CropAspectRatioPreset.original,
              lockAspectRatio: false),
          IOSUiSettings(
            title: 'Cropper',
          ),
          WebUiSettings(
            context: context,
            presentStyle: WebPresentStyle.dialog,
            size: const CropperSize(
              width: 520,
              height: 520,
            ),
            zoomable: true,
          ),
        ],
      );
      if (croppedFile != null) {
        setState(() {
          _croppedFile = croppedFile;
          widget.onClick(File(_croppedFile!.path));
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: pickImageFromGallery,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Center(
            child: Container(
              width: MediaQuery.of(context).size.width * 0.35,
              height: MediaQuery.of(context).size.width * 0.35,
              padding: const EdgeInsets.all(8),
              color: appThemeMerunColor,
              child: Image.asset(
                'assets/plus1.png',
                height: 40,
                width: 40,
              ),
            ),
          ),
          Text(
            AppLocalizations.of(context).addphoto,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.normal,
                  color: Colors.black,
                ),
          ),
        ],
      ),
    );
  }
}
