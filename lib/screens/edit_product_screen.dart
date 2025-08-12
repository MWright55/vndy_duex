import 'dart:io';
import 'dart:typed_data';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart' as syspaths;
import 'package:provider/provider.dart';
import 'package:vndy_duex/providers/product.dart';
import 'package:vndy_duex/providers/products_provider.dart';
import 'package:vndy_duex/shared/loading.dart';
import 'package:vndy_duex/providers/resources.dart' as RESOURCES;
import 'crop_image_screen.dart';
import 'package:uuid/uuid.dart';
import 'package:carousel_slider/carousel_slider.dart';

class EditProductScreen extends StatefulWidget {
  static const routeName = '/edit-product';

  @override
  _EditProductScreenState createState() => _EditProductScreenState();
}

class _EditProductScreenState extends State<EditProductScreen> {
  final _priceFocusNode = FocusNode();
  final _descriptionFocusNode = FocusNode();
  final _imageUrlController = TextEditingController();
  final _imageUrlFocusNode = FocusNode();
  final _skuFocusNode = FocusNode();
  final _form = GlobalKey<FormState>();

  //final List<String> _statusList = ['New', 'Like-New', 'Used', 'Other'];
  final List<String> _statusList = RESOURCES.STATUS_LIST;

  //final List<String> _typeList = ['Apparel', 'Accessories', 'Footwear', 'Other'];
  final List<String> _typeList = RESOURCES.TYPE_LIST;

  final List<String> _sizeList = RESOURCES.SIZE_LIST;
  List<File?> _pickedImages = List.generate(10, (_) => null);

  var _editedProduct = Product(
    id: 'empty',
    title: '',
    price: 0,
    description: '',
    imageUrls: [],
    sku: '',
    size: 'X-Small',
    shippingAddress: '',
    shippingEmail: '',
    status: 'New',
    poster: '',
    buyer: '',
    type: 'Apparel',
    shippingState: '',
    shippingName: '',
    postertimeStamp: '',
    buyertimeStamp: '',
    shippingPhone: '',
    shippingZip: '',
    shippingCity: '',
    piToken: '',
  );
  var _initValues = {
    'title': '',
    'description': '',
    'price': '',
    'imageUrls': <String>[],
    'sku': '',
    'status': '',
    'type': '',
    'size': '',
    'timeStamp': DateTime.now().toIso8601String(),
    'poster': '',
  };

  var _isInit = true;
  bool _isLoading = false;
  late User? _user;

  @override
  void initState() {
    _getCurrentUser();
    _imageUrlFocusNode.addListener(_updateImageUrl);
    super.initState();
  }

  _getCurrentUser() async {
    _user = FirebaseAuth.instance.currentUser!;
    //print("currentUser::::!!!> ${_user?.uid}");
    //print("currentUser::::!!!> ${_user?.email}");
    if (_user != null) {
      setState(() {
        this._user = _user;
      });
    } else {
      //do something
    }
    //return _user;
  }

  late File? _pickedImage = null;
  late File? _pickedImage0 = File('/fake/file/path');
  late File? _pickedImage1 = File('/fake/file/path');
  late File? _pickedImage2 = File('/fake/file/path');
  late String? _oldImage0 = null;
  late String? _oldImage1 = null;
  late String? _oldImage2 = null;
  late File? _storedImage = null;
  late File? _storedImage0 = null;
  late File? _storedImage1 = null;
  late File? _storedImage2 = null;
  late String? _urlLocation = null;

  /// all _pickedImages and _storedImages
  /// were set to : late File _name = File('')

  // void _selectImage(File pickedImage) {
  //   _pickedImage = pickedImage;
  // }

  // Future<void> _takePicture(String urlLocation) async {
  //   final picker = ImagePicker();
  //   final pickedXFile = await picker.pickImage(source: ImageSource.gallery, maxWidth: 600);
  //
  //   if (pickedXFile == null) {
  //     print('User canceled image selection.');
  //     return;
  //   }
  //
  //   final File imageFile = File(pickedXFile.path);
  //
  //   // Proceed to your crop logic or image update logic
  //   await cropImage(imageFile, context);
  //
  //   print('**after cropImage call**');
  //
  //   // Save cropped image with a unique name
  //   final appDir = await syspaths.getApplicationDocumentsDirectory();
  //   final uniqueFileName = '${const Uuid().v4()}.png';
  //   final savedImage = await _storedImage!.copy('${appDir.path}/$uniqueFileName');
  //
  //   // Assign to _pickedImage
  //   _pickedImage = savedImage;
  //
  //   switch (urlLocation) {
  //     case 'imageUrl0':
  //       {
  //         print("imageUrl0 is selected");
  //         setState(() {
  //           _editedProduct = Product(
  //             title: _editedProduct.title,
  //             price: _editedProduct.price,
  //             description: _editedProduct.description,
  //             imageUrl0: _pickedImage.toString(),
  //             imageUrl1: _editedProduct.imageUrl1,
  //             imageUrl2: _editedProduct.imageUrl2,
  //             id: _editedProduct.id,
  //             isFavorite: _editedProduct.isFavorite,
  //             sku: _editedProduct.sku,
  //             status: _editedProduct.status,
  //             type: _editedProduct.type,
  //             size: _editedProduct.size,
  //             shippingAddress: '',
  //             shippingEmail: '',
  //             poster: this._user!.email.toString() + ' ::> ' + this._user!.uid.toString(),
  //             shippingState: '',
  //             buyer: '',
  //             shippingName: '',
  //             shippingPhone: '',
  //             shippingZip: '',
  //             shippingCity: '',
  //             postertimeStamp: DateTime.now().toIso8601String(),
  //             buyertimeStamp: '',
  //             piToken: '',
  //           );
  //         });
  //         _storedImage0 = _storedImage;
  //         _pickedImage0 = _pickedImage!;
  //         print("_storedImage: $_storedImage");
  //         print("_storedImage0: $_storedImage0");
  //         print("_storedImage1: $_storedImage1");
  //         print("_storedImage2: $_storedImage2");
  //       }
  //       break;
  //     case 'imageUrl1':
  //       {
  //         print("imageUrl1 is selected");
  //         setState(() {
  //           _editedProduct = Product(
  //             title: _editedProduct.title,
  //             price: _editedProduct.price,
  //             description: _editedProduct.description,
  //             imageUrl0: _editedProduct.imageUrl0,
  //             imageUrl1: _pickedImage.toString(),
  //             imageUrl2: _editedProduct.imageUrl2,
  //             id: _editedProduct.id,
  //             isFavorite: _editedProduct.isFavorite,
  //             sku: _editedProduct.sku,
  //             status: _editedProduct.status,
  //             type: _editedProduct.type,
  //             size: _editedProduct.size,
  //             shippingAddress: '',
  //             shippingEmail: '',
  //             poster: this._user!.email.toString() + ' ::> ' + this._user!.uid.toString(),
  //             shippingState: '',
  //             buyer: '',
  //             shippingName: '',
  //             shippingPhone: '',
  //             shippingZip: '',
  //             shippingCity: '',
  //             postertimeStamp: DateTime.now().toIso8601String(),
  //             buyertimeStamp: '',
  //             piToken: '',
  //           );
  //         });
  //         _storedImage1 = _storedImage;
  //         _pickedImage1 = _pickedImage!;
  //         print("_storedImage: $_storedImage");
  //         print("_storedImage0: $_storedImage0");
  //         print("_storedImage1: $_storedImage1");
  //         print("_storedImage2: $_storedImage2");
  //       }
  //       break;
  //     case 'imageUrl2':
  //       {
  //         print("imageUrl2 is selected");
  //         setState(() {
  //           _editedProduct = Product(
  //             title: _editedProduct.title,
  //             price: _editedProduct.price,
  //             description: _editedProduct.description,
  //             imageUrl0: _editedProduct.imageUrl0,
  //             imageUrl1: _editedProduct.imageUrl1,
  //             imageUrl2: _pickedImage.toString(),
  //             id: _editedProduct.id,
  //             isFavorite: _editedProduct.isFavorite,
  //             sku: _editedProduct.sku,
  //             status: _editedProduct.status,
  //             type: _editedProduct.type,
  //             size: _editedProduct.size,
  //             shippingAddress: '',
  //             shippingEmail: '',
  //             poster: this._user!.email.toString() + ' ::> ' + this._user!.uid.toString(),
  //             shippingState: '',
  //             buyer: '',
  //             shippingName: '',
  //             shippingPhone: '',
  //             shippingZip: '',
  //             shippingCity: '',
  //             postertimeStamp: DateTime.now().toIso8601String(),
  //             buyertimeStamp: '',
  //             piToken: '',
  //           );
  //         });
  //         _storedImage2 = _storedImage;
  //         _pickedImage2 = _pickedImage!;
  //         print("_storedImage: $_storedImage");
  //         print("_storedImage0: $_storedImage0");
  //         print("_storedImage1: $_storedImage1");
  //         print("_storedImage2: $_storedImage2");
  //       }
  //   }
  //
  //   Navigator.pop(context);
  //   setNewUrl(_pickedImage);
  //   //widget.onSelectImage(savedImage);
  // }

  Future<void> _takePicture(int index) async {
    final picker = ImagePicker();
    final pickedXFile = await picker.pickImage(source: ImageSource.gallery, maxWidth: 600);

    if (pickedXFile == null) {
      print('User canceled image selection.');
      return;
    }

    final File imageFile = File(pickedXFile.path);

    // 🪄 Optionally crop image
    await cropImage(imageFile, context);
    print('**after cropImage call**');

    // 💾 Save with unique name
    final appDir = await syspaths.getApplicationDocumentsDirectory();
    final uniqueFileName = '${const Uuid().v4()}.png';
    final savedImage = await _storedImage!.copy('${appDir.path}/$uniqueFileName');

    // ✅ Update local picked image state
    _pickedImage = savedImage;

    // 🔁 Update imageUrls list
    List<String> updatedUrls = List.from(_editedProduct.imageUrls);

    // Ensure there's enough room for the given index
    while (updatedUrls.length <= index) {
      updatedUrls.add('');
    }

    updatedUrls[index] = _pickedImage!.path;
    List<File?> _pickedImages = List.generate(10, (_) => null); // Supports up to 10 images

    // 🛠 Rebuild the Product
    setState(() {
      _editedProduct = Product(
        id: _editedProduct.id,
        title: _editedProduct.title,
        price: _editedProduct.price,
        description: _editedProduct.description,
        imageUrls: updatedUrls,
        isFavorite: _editedProduct.isFavorite,
        sku: _editedProduct.sku,
        status: _editedProduct.status,
        type: _editedProduct.type,
        size: _editedProduct.size,
        shippingAddress: '',
        shippingEmail: '',
        poster: '${_user!.email} ::> ${_user!.uid}',
        shippingState: '',
        buyer: '',
        shippingName: '',
        shippingPhone: '',
        shippingZip: '',
        shippingCity: '',
        postertimeStamp: DateTime.now().toIso8601String(),
        buyertimeStamp: '',
        piToken: '',
        videoUrl: null,
      );
    });

    print("📸 Updated image at index $index: ${_pickedImage!.path}");
    print("📸 Full imageUrls: $updatedUrls");

    Navigator.pop(context);
    setNewUrl(_pickedImage);
  }

  // Future<void> _selectPicture(String urlLocation) async {
  //   print('** Now in _selectPicture **');
  //   _urlLocation = urlLocation;
  //   final picker = ImagePicker();
  //
  //   final pickedXFile = await picker.pickImage(source: ImageSource.gallery, maxWidth: 600);
  //
  //   if (pickedXFile == null) {
  //     print('User canceled image selection.');
  //     return;
  //   }
  //
  //   final File imageFile = File(pickedXFile.path);
  //
  //   // Crop the image
  //   await cropImage(imageFile, context);
  //   print('**after cropImage call**');
  //
  //   // ✅ Null check for cropped image
  //   if (_storedImage == null) {
  //     print('❌ Error: _storedImage is null after cropping');
  //     return;
  //   }
  //
  //   // Save cropped image with a unique name
  //   final appDir = await syspaths.getApplicationDocumentsDirectory();
  //   final uniqueFileName = '${const Uuid().v4()}.png';
  //   final savedImage = await _storedImage!.copy('${appDir.path}/$uniqueFileName');
  //
  //   // Assign to _pickedImage
  //   _pickedImage = savedImage;
  //
  //   //FirebaseUser user = await FirebaseAuth.instance.currentUser();
  //   //print("!!!${user.uid}");
  //
  //   switch (urlLocation) {
  //     case 'imageUrl0':
  //       {
  //         print("imageUrl0 is selected");
  //
  //         // 👉 Optional: Clear cache to prevent stale image display
  //         imageCache.clear();
  //         imageCache.clearLiveImages();
  //
  //         setState(() {
  //           _editedProduct = Product(
  //             title: _editedProduct.title,
  //             price: _editedProduct.price,
  //             description: _editedProduct.description,
  //             imageUrl0: _storedImage!.path,
  //             // 👉 use real file path here
  //             imageUrl1: _editedProduct.imageUrl1,
  //             imageUrl2: _editedProduct.imageUrl2,
  //             id: _editedProduct.id,
  //             isFavorite: _editedProduct.isFavorite,
  //             sku: _editedProduct.sku,
  //             status: _editedProduct.status,
  //             type: _editedProduct.type,
  //             size: _editedProduct.size,
  //             shippingAddress: '',
  //             shippingEmail: '',
  //             poster: '${_user!.email} ::> ${_user!.uid}',
  //             // optional cleanup
  //             shippingState: '',
  //             buyer: '',
  //             shippingName: '',
  //             shippingPhone: '',
  //             shippingZip: '',
  //             shippingCity: '',
  //             postertimeStamp: DateTime.now().toIso8601String(),
  //             buyertimeStamp: '',
  //             piToken: '',
  //           );
  //
  //           _storedImage0 = _storedImage;
  //           _pickedImage0 = _pickedImage!;
  //         });
  //
  //         print("_storedImage: $_storedImage");
  //         print("_storedImage0: $_storedImage0");
  //         print("_storedImage1: $_storedImage1");
  //         print("_storedImage2: $_storedImage2");
  //       }
  //       break;
  //     case 'imageUrl1':
  //       {
  //         // 🛡️ Defensive null check
  //         if (_storedImage == null) return;
  //
  //         // 👉 Optional: Clear cache to prevent stale image display
  //         imageCache.clear();
  //         imageCache.clearLiveImages();
  //
  //         // 👉 Handle when user selects to update imageUrl1
  //         //print("imageUrl1 is selected");
  //         setState(() {
  //           _editedProduct = Product(
  //             title: _editedProduct.title,
  //             price: _editedProduct.price,
  //             description: _editedProduct.description,
  //             imageUrl0: _editedProduct.imageUrl0,
  //             imageUrl1: _storedImage!.path,
  //             // ✅ Use actual file path
  //             imageUrl2: _editedProduct.imageUrl2,
  //             id: _editedProduct.id,
  //             isFavorite: _editedProduct.isFavorite,
  //             sku: _editedProduct.sku,
  //             status: _editedProduct.status,
  //             type: _editedProduct.type,
  //             size: _editedProduct.size,
  //             shippingAddress: '',
  //             shippingEmail: '',
  //             poster: '${_user!.email} ::> ${_user!.uid}',
  //             shippingState: '',
  //             buyer: '',
  //             shippingName: '',
  //             shippingPhone: '',
  //             shippingZip: '',
  //             shippingCity: '',
  //             postertimeStamp: DateTime.now().toIso8601String(),
  //             buyertimeStamp: '',
  //             piToken: '',
  //           );
  //
  //           _storedImage1 = _storedImage;
  //           _pickedImage1 = _pickedImage!;
  //         });
  //
  //         //print("_storedImage: $_storedImage");
  //         //print("_storedImage0: $_storedImage0");
  //         //print("_storedImage1: $_storedImage1");
  //         //print("_storedImage2: $_storedImage2");
  //       }
  //       break;
  //     case 'imageUrl2':
  //       {
  //         // 🛡️ Defensive null check
  //         if (_storedImage == null) return;
  //
  //         // 👉 Optional: Clear cache to prevent stale image display
  //         imageCache.clear();
  //         imageCache.clearLiveImages();
  //
  //         // 👉 Handle when user selects to update imageUrl2
  //         //print("imageUrl2 is selected");
  //         setState(() {
  //           _editedProduct = Product(
  //             title: _editedProduct.title,
  //             price: _editedProduct.price,
  //             description: _editedProduct.description,
  //             imageUrl0: _editedProduct.imageUrl0,
  //             imageUrl1: _editedProduct.imageUrl1,
  //             imageUrl2: _storedImage!.path,
  //             // ✅ Use actual file path
  //             id: _editedProduct.id,
  //             isFavorite: _editedProduct.isFavorite,
  //             sku: _editedProduct.sku,
  //             status: _editedProduct.status,
  //             type: _editedProduct.type,
  //             size: _editedProduct.size,
  //             shippingAddress: '',
  //             shippingEmail: '',
  //             poster: '${_user!.email} ::> ${_user!.uid}',
  //             shippingState: '',
  //             buyer: '',
  //             shippingName: '',
  //             shippingPhone: '',
  //             shippingZip: '',
  //             shippingCity: '',
  //             postertimeStamp: DateTime.now().toIso8601String(),
  //             buyertimeStamp: '',
  //             piToken: '',
  //           );
  //
  //           _storedImage2 = _storedImage;
  //           _pickedImage2 = _pickedImage!;
  //         });
  //
  //         //print("_storedImage: $_storedImage");
  //         //print("_storedImage0: $_storedImage0");
  //         //print("_storedImage1: $_storedImage1");
  //         //print("_storedImage2: $_storedImage2");
  //       }
  //   }
  //
  //   Navigator.pop(context);
  //   setNewUrl(_pickedImage);
  //   //widget.onSelectImage(savedImage);
  // }

  Future<void> _selectPicture(int index) async {
    print('** Now in _selectPicture for index $index **');
    final picker = ImagePicker();

    final pickedXFile = await picker.pickImage(source: ImageSource.gallery, maxWidth: 600);

    if (pickedXFile == null) {
      print('User canceled image selection.');
      return;
    }

    final File imageFile = File(pickedXFile.path);

    // Crop image
    await cropImage(imageFile, context);
    print('** after cropImage call **');

    if (_storedImage == null) {
      print('❌ Error: _storedImage is null after cropping');
      return;
    }

    // Save with unique name
    final appDir = await syspaths.getApplicationDocumentsDirectory();
    final uniqueFileName = '${const Uuid().v4()}.png';
    final savedImage = await _storedImage!.copy('${appDir.path}/$uniqueFileName');

    _pickedImage = savedImage;

    // Optional: clear Flutter image cache to show new image immediately
    imageCache.clear();
    imageCache.clearLiveImages();

    // Copy current list and replace at index
    List<String> updatedImageUrls = List.from(_editedProduct.imageUrls);
    while (updatedImageUrls.length <= index) {
      updatedImageUrls.add('');
    }
    updatedImageUrls[index] = savedImage.path;

    setState(() {
      /// 🛠️ Fix applied here — store the image in _pickedImages so it gets uploaded
      _pickedImages[index] = savedImage;

      _editedProduct = Product(
        id: _editedProduct.id,
        title: _editedProduct.title,
        price: _editedProduct.price,
        description: _editedProduct.description,
        imageUrls: updatedImageUrls,
        isFavorite: _editedProduct.isFavorite,
        sku: _editedProduct.sku,
        status: _editedProduct.status,
        type: _editedProduct.type,
        size: _editedProduct.size,
        shippingAddress: '',
        shippingEmail: '',
        poster: '${_user!.email} ::> ${_user!.uid}',
        shippingState: '',
        buyer: '',
        shippingName: '',
        shippingPhone: '',
        shippingZip: '',
        shippingCity: '',
        postertimeStamp: DateTime.now().toIso8601String(),
        buyertimeStamp: '',
        piToken: '',
        videoUrl: null,
      );
    });

    print("📸 _storedImage: $_storedImage");
    print("✅ Updated imageUrls: $updatedImageUrls");

    Navigator.pop(context);
    setNewUrl(_pickedImage);
  }

  // cropImage(imageFile) async {
  //   print('** Now in cropImage **');
  //   final croppedImage = await ImageCropper().cropImage(
  //     sourcePath: imageFile.path,
  //     compressQuality: 100,
  //     // aspectRatioPresets: Platform.isAndroid
  //     //     ? [CropAspectRatioPreset.square, CropAspectRatioPreset.ratio3x2, CropAspectRatioPreset.original, CropAspectRatioPreset.ratio4x3, CropAspectRatioPreset.ratio16x9]
  //     //     : [
  //     //         CropAspectRatioPreset.original,
  //     //         CropAspectRatioPreset.square,
  //     //         CropAspectRatioPreset.ratio3x2,
  //     //         CropAspectRatioPreset.ratio4x3,
  //     //         CropAspectRatioPreset.ratio5x3,
  //     //         CropAspectRatioPreset.ratio5x4,
  //     //         CropAspectRatioPreset.ratio7x5,
  //     //         CropAspectRatioPreset.ratio16x9
  //     //       ],
  //     uiSettings: [
  //       AndroidUiSettings(
  //         toolbarTitle: 'Crop Image',
  //         toolbarColor: Colors.black,
  //         toolbarWidgetColor: Colors.white,
  //         initAspectRatio: CropAspectRatioPreset.original,
  //         lockAspectRatio: false,
  //         // aspectRatioPresets: [
  //         //   CropAspectRatioPreset.original,
  //         //   CropAspectRatioPreset.square,
  //         //   CropAspectRatioPreset.ratio4x3,
  //         // ],
  //       ),
  //       IOSUiSettings(
  //         title: 'Crop Image',
  //         // aspectRatioPresets: [
  //         //   CropAspectRatioPreset.original,
  //         //   CropAspectRatioPreset.square,
  //         //   CropAspectRatioPreset.ratio4x3,
  //         // ],
  //       ),
  //     ], //uiSettings
  //   );
  //   if (croppedImage != null) {
  //     print('**returned croppedImage: ${croppedImage.toString()}');
  //     //File imageFile = croppedImage as File;
  //     CroppedFile imageFile = croppedImage;
  //     print('**imageFile ::> ${imageFile.path}');
  //     //return imageFile;
  //     setState(() {
  //       _storedImage = File(imageFile.path);
  //       print('_storedImage:$_storedImage');
  //     });
  //     //  croppedImage.copy(newPath);
  //   }
  // }

  Future<void> cropImage(File imageFile, BuildContext context) async {
    // Read image as bytes
    final Uint8List imageBytes = await imageFile.readAsBytes();

    // Navigate to crop screen and get result
    final Uint8List croppedBytes = await Navigator.push(context, MaterialPageRoute(builder: (ctx) => CropImageScreen(imageData: imageBytes)));

    if (croppedBytes != null) {
      // Save cropped bytes to a temporary file
      final Directory tempDir = await syspaths.getTemporaryDirectory();
      final String filePath = '${tempDir.path}/cropped_image.png';
      final File croppedFile = await File(filePath).writeAsBytes(croppedBytes);

      print('Cropped image saved to: ${croppedFile.path}');

      // Use your _storedImage variable if you're saving in state
      // Be sure you're in a StatefulWidget to call setState
      // ignore: use_build_context_synchronously
      (context as Element).markNeedsBuild(); // ensures widget rebuild if needed
      // ignore: use_build_context_synchronously
      final state = context.findAncestorStateOfType<State<StatefulWidget>>();
      state?.setState(() {
        _storedImage = croppedFile;
      });
    }
  }

  void setNewUrl(value) {
    print('***Now in setNewUrl***');
    // print('***imageUrl0:${_editedProduct.imageUrl0}');
    // print('***imageUrl1:${_editedProduct.imageUrl1}');
    // print('***imageUrl2:${_editedProduct.imageUrl2}');
    print('***inside setNewUrl and new imageUrl = $value***');
    print('***showing new _pickedImage:$_pickedImage');
    print('***showing new _pickedImage:${_pickedImage.toString()}');
  }

  // @override
  // void didChangeDependencies() {
  //   if (_isInit) {
  //     final productId = ModalRoute.of(context)!.settings.arguments;
  //     if (productId != null) {
  //       _editedProduct = Provider.of<Products>(context, listen: false).findById(productId.toString())!;
  //       _initValues = {
  //         'title': _editedProduct.title,
  //         'description': _editedProduct.description,
  //         'price': _editedProduct.price.toString(),
  //         'imageUrl0': _editedProduct.imageUrl0,
  //         'imageUrl1': _editedProduct.imageUrl1,
  //         'imageUrl2': _editedProduct.imageUrl2,
  //         'sku': _editedProduct.sku.toString(),
  //         'status': _editedProduct.status,
  //         'type': _editedProduct.type,
  //         'size': _editedProduct.size,
  //         'timeStamp': _editedProduct.postertimeStamp,
  //       };
  //       print('***title:${_editedProduct.title}');
  //       print('***desc:${_editedProduct.description}');
  //       print('***price:${_editedProduct.price}');
  //       print('***imageUrl0:${_editedProduct.imageUrl0}');
  //       print('***imageUrl1:${_editedProduct.imageUrl1}');
  //       print('***imageUrl2:${_editedProduct.imageUrl2}');
  //       print('***status:${_editedProduct.status}');
  //       print('***postertimeStamp:${_editedProduct.postertimeStamp}');
  //       _imageUrlController.text = _editedProduct.imageUrl0;
  //     }
  //   }
  //   _isInit = false;
  //   super.didChangeDependencies();
  // }

  void _updateEditedProduct({String? title, double? price, String? description, String? sku, String? status, String? type, String? size, List<String>? imageUrls}) {
    _editedProduct = Product(
      title: title ?? _editedProduct.title,
      price: price ?? _editedProduct.price,
      description: description ?? _editedProduct.description,
      sku: sku ?? _editedProduct.sku,
      status: status ?? _editedProduct.status,
      type: type ?? _editedProduct.type,
      size: size ?? _editedProduct.size,
      imageUrls: imageUrls ?? List.from(_editedProduct.imageUrls),
      id: _editedProduct.id,
      isFavorite: _editedProduct.isFavorite,
      shippingAddress: '',
      shippingEmail: '',
      poster: '${_user!.email} ::> ${_user!.uid}',
      shippingState: '',
      buyer: '',
      shippingName: '',
      shippingPhone: '',
      shippingZip: '',
      shippingCity: '',
      postertimeStamp: DateTime.now().toIso8601String(),
      buyertimeStamp: '',
      piToken: '',
    );
  }

  @override
  void didChangeDependencies() {
    if (_isInit) {
      final productId = ModalRoute.of(context)!.settings.arguments;
      if (productId != null) {
        _editedProduct = Provider.of<Products>(context, listen: false).findById(productId.toString())!;

        _initValues = {
          'title': _editedProduct.title,
          'description': _editedProduct.description,
          'price': _editedProduct.price.toString(),
          'sku': _editedProduct.sku.toString(),
          'status': _editedProduct.status,
          'type': _editedProduct.type,
          'size': _editedProduct.size,
          'timeStamp': _editedProduct.postertimeStamp,
          // Optional: Add image count if needed
          'imageCount': _editedProduct.imageUrls.length.toString(),
        };

        // Set preview for first image (if any)
        if (_editedProduct.imageUrls.isNotEmpty) {
          _imageUrlController.text = _editedProduct.imageUrls[0];
        }

        print('*** title: ${_editedProduct.title}');
        print('*** desc: ${_editedProduct.description}');
        print('*** price: ${_editedProduct.price}');
        print('*** imageUrls: ${_editedProduct.imageUrls}');
        print('*** status: ${_editedProduct.status}');
        print('*** timestamp: ${_editedProduct.postertimeStamp}');
      }
    }
    _isInit = false;
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    _imageUrlFocusNode.removeListener(_updateImageUrl);
    _priceFocusNode.dispose();
    _descriptionFocusNode.dispose();
    _imageUrlController.dispose();
    _imageUrlFocusNode.dispose();
    _skuFocusNode.dispose();
    super.dispose();
  }

  // void _updateImageUrl() {
  //   setState(() {
  //     _editedProduct = Product(
  //       title: _editedProduct.title,
  //       price: _editedProduct.price,
  //       description: _editedProduct.description,
  //       imageUrl0: _editedProduct.imageUrl0,
  //       imageUrl1: _editedProduct.imageUrl1,
  //       imageUrl2: _editedProduct.imageUrl2,
  //       id: _editedProduct.id,
  //       isFavorite: _editedProduct.isFavorite,
  //       sku: _editedProduct.sku,
  //       status: _editedProduct.status,
  //       type: _editedProduct.type,
  //       size: _editedProduct.size,
  //       shippingAddress: '',
  //       shippingEmail: '',
  //       poster: this._user!.email.toString() + ' ::> ' + this._user!.uid.toString(),
  //       shippingState: '',
  //       buyer: '',
  //       shippingName: '',
  //       shippingPhone: '',
  //       shippingZip: '',
  //       shippingCity: '',
  //       postertimeStamp: DateTime.now().toIso8601String(),
  //       buyertimeStamp: '',
  //       piToken: '',
  //     );
  //   });
  // }

  void _updateImageUrl() {
    setState(() {
      _editedProduct = Product(
        id: _editedProduct.id,
        title: _editedProduct.title,
        price: _editedProduct.price,
        description: _editedProduct.description,
        imageUrls: _editedProduct.imageUrls,
        // ✅ use the full list
        isFavorite: _editedProduct.isFavorite,
        sku: _editedProduct.sku,
        status: _editedProduct.status,
        type: _editedProduct.type,
        size: _editedProduct.size,
        shippingAddress: '',
        shippingEmail: '',
        poster: '${_user!.email} ::> ${_user!.uid}',
        shippingState: '',
        buyer: '',
        shippingName: '',
        shippingPhone: '',
        shippingZip: '',
        shippingCity: '',
        postertimeStamp: DateTime.now().toIso8601String(),
        buyertimeStamp: '',
        piToken: '',
        videoUrl: null,
      );
    });
  }

  // void _saveForm() {
  //   print('*** Now In _saveForm ***');
  //   setState(() {
  //     setState(() => _isLoading = true);
  //     _editedProduct = Product(
  //       title: _editedProduct.title,
  //       price: _editedProduct.price,
  //       description: _editedProduct.description,
  //       imageUrl0: _editedProduct.imageUrl0,
  //       imageUrl1: _editedProduct.imageUrl1,
  //       imageUrl2: _editedProduct.imageUrl2,
  //       id: _editedProduct.id,
  //       isFavorite: _editedProduct.isFavorite,
  //       sku: _editedProduct.sku,
  //       status: _editedProduct.status,
  //       type: _editedProduct.type,
  //       size: _editedProduct.size,
  //       postertimeStamp: DateTime.now().toIso8601String(),
  //       shippingAddress: '',
  //       shippingEmail: '',
  //       poster: this._user!.email.toString() + ' ::> ' + this._user!.uid.toString(),
  //       shippingState: '',
  //       buyer: '',
  //       shippingName: '',
  //       shippingPhone: '',
  //       shippingZip: '',
  //       shippingCity: '',
  //       buyertimeStamp: '',
  //       piToken: '',
  //     );
  //   });
  //
  //   final isValid = _form.currentState!.validate();
  //   if (!isValid) {
  //     print('!!Form IS NOT valid!!');
  //     print('Edited Product id value:${_editedProduct.id}');
  //     setState(() => _isLoading = false);
  //     return;
  //   } else {
  //     print('!!Form IS valid!!');
  //     _form.currentState!.save();
  //   }
  //
  //   // print('Edited Product id value 2:${_editedProduct.id}');
  //   // print('!!!current value of _editProduct.id: ${_editedProduct.id}');
  //   String checker = _editedProduct.id;
  //
  //   if (checker != 'empty') {
  //     print('***Now in _editedProduct.id != null');
  //     Provider.of<Products>(context, listen: false).updateProduct(_editedProduct.id, _editedProduct);
  //
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         content: Text('Product Update Complete', textAlign: TextAlign.center),
  //         backgroundColor: Colors.green,
  //       ),
  //     );
  //   } else {
  //     print('***Now in addProduct***');
  //
  //     final postedData = Provider.of<Products>(context, listen: false);
  //     if (postedData.items.length > RESOURCES.DB_LIMIT) {
  //       print("*** DB Total : ${postedData.items.length} !!!");
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(
  //           content: Text('Storage Limit Has Been Exceeded (${RESOURCES.DB_LIMIT}). Unable to upload product', textAlign: TextAlign.center),
  //           backgroundColor: Colors.red,
  //         ),
  //       );
  //     } // end if limit check
  //     else {
  //       Provider.of<Products>(context, listen: false).addProduct(_editedProduct);
  //
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(
  //           content: Text('New Product Added', textAlign: TextAlign.center),
  //           backgroundColor: Colors.green,
  //         ),
  //       );
  //     } // end else limit check
  //   }
  //   setState(() => _isLoading = false);
  // }

  void _saveForm() async {
    print('*** Now In _saveForm ***');

    setState(() => _isLoading = true);

    final isValid = _form.currentState!.validate();
    if (!isValid) {
      print('!!Form IS NOT valid!!');
      setState(() => _isLoading = false);
      return;
    }

    _form.currentState!.save();

    // Update poster and timestamp
    _editedProduct = Product(
      id: _editedProduct.id,
      title: _editedProduct.title,
      price: _editedProduct.price,
      description: _editedProduct.description,
      imageUrls: _editedProduct.imageUrls,
      isFavorite: _editedProduct.isFavorite,
      sku: _editedProduct.sku,
      status: _editedProduct.status,
      type: _editedProduct.type,
      size: _editedProduct.size,
      postertimeStamp: DateTime.now().toIso8601String(),
      shippingAddress: '',
      shippingEmail: '',
      poster: '${_user!.email} ::> ${_user!.uid}',
      shippingState: '',
      buyer: '',
      shippingName: '',
      shippingPhone: '',
      shippingZip: '',
      shippingCity: '',
      buyertimeStamp: '',
      piToken: '',
      videoUrl: null,
    );

    try {
      final productsProvider = Provider.of<Products>(context, listen: false);

      if (_editedProduct.id != 'empty') {
        print('*** Updating existing product ***');
        await productsProvider.updateProduct(_editedProduct.id, _editedProduct);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Product Update Complete', textAlign: TextAlign.center),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        print('*** Adding new product ***');

        if (productsProvider.items.length > RESOURCES.DB_LIMIT) {
          print("*** DB Total : ${productsProvider.items.length} !!!");

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Storage Limit Has Been Exceeded (${RESOURCES.DB_LIMIT}). Unable to upload product', textAlign: TextAlign.center),
              backgroundColor: Colors.red,
            ),
          );
        } else {
          await productsProvider.addProduct(_editedProduct);

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('New Product Added', textAlign: TextAlign.center),
              backgroundColor: Colors.green,
            ),
          );
        }
      }
    } catch (error) {
      print('❌ Error while saving product: $error');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Something went wrong. Please try again.', textAlign: TextAlign.center),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return _isLoading
        ? Loading()
        : GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),
            child: Scaffold(
              backgroundColor: Colors.white,
              appBar: AppBar(backgroundColor: Colors.white, elevation: 0, centerTitle: true, title: Text('Edit Product'), actions: <Widget>[]),
              body: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Form(
                  key: _form,
                  child: ListView(
                    children: <Widget>[
                      // TextFormField(
                      //   initialValue: _initValues['title'],
                      //   cursorColor: Colors.black,
                      //   decoration: InputDecoration(
                      //     labelText: 'Title',
                      //     focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.black)),
                      //   ),
                      //   textInputAction: TextInputAction.next,
                      //   onFieldSubmitted: (_) {
                      //     FocusScope.of(context).requestFocus(_priceFocusNode);
                      //   },
                      //   validator: (value) {
                      //     if (value!.isEmpty) {
                      //       return 'Title cannot be empty, please provide a value.';
                      //     }
                      //     if (value.length >= 41) {
                      //       return 'Text length limited to 40 characters.';
                      //     }
                      //     return null;
                      //   },
                      //   onSaved: (value) {
                      //     if (value != null) {
                      //       _editedProduct = Product(
                      //         title: value,
                      //         price: _editedProduct.price,
                      //         description: _editedProduct.description,
                      //         imageUrl0: _editedProduct.imageUrl0,
                      //         imageUrl1: _editedProduct.imageUrl1,
                      //         imageUrl2: _editedProduct.imageUrl2,
                      //         id: _editedProduct.id,
                      //         isFavorite: _editedProduct.isFavorite,
                      //         sku: _editedProduct.sku,
                      //         status: _editedProduct.status,
                      //         type: _editedProduct.type,
                      //         size: _editedProduct.size,
                      //         shippingAddress: '',
                      //         shippingEmail: '',
                      //         poster: this._user!.email.toString() + ' ::> ' + this._user!.uid.toString(),
                      //         shippingState: '',
                      //         buyer: '',
                      //         shippingName: '',
                      //         shippingPhone: '',
                      //         shippingZip: '',
                      //         shippingCity: '',
                      //         postertimeStamp: DateTime.now().toIso8601String(),
                      //         buyertimeStamp: '',
                      //         piToken: '',
                      //       );
                      //     }
                      //   },
                      // ),
                      TextFormField(
                        initialValue: _initValues['title']?.toString(),
                        cursorColor: Colors.black,
                        decoration: InputDecoration(
                          labelText: 'Title',
                          focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.black)),
                        ),
                        textInputAction: TextInputAction.next,
                        onFieldSubmitted: (_) => FocusScope.of(context).requestFocus(_priceFocusNode),
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'Title cannot be empty.';
                          if (value.length > 40) return 'Text length limited to 40 characters.';
                          return null;
                        },
                        onSaved: (value) {
                          if (value != null) {
                            _updateEditedProduct(title: value);
                          }
                        },
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          // DropdownButton<String>(
                          //   hint: Text("Condition"),
                          //   value: _editedProduct.status,
                          //   items: _statusList.map<DropdownMenuItem<String>>((value) {
                          //     return DropdownMenuItem(child: Text(value), value: value);
                          //   }).toList(),
                          //   onChanged: (value) {
                          //     setState(() {
                          //       if (value != null) {
                          //         _editedProduct = Product(
                          //           title: _editedProduct.title,
                          //           price: _editedProduct.price,
                          //           description: _editedProduct.description,
                          //           imageUrl0: _editedProduct.imageUrl0,
                          //           imageUrl1: _editedProduct.imageUrl1,
                          //           imageUrl2: _editedProduct.imageUrl2,
                          //           id: _editedProduct.id,
                          //           isFavorite: _editedProduct.isFavorite,
                          //           sku: _editedProduct.sku,
                          //           status: value,
                          //           type: _editedProduct.type,
                          //           size: _editedProduct.size,
                          //           shippingAddress: '',
                          //           shippingEmail: '',
                          //           poster: this._user!.email.toString() + ' ::> ' + this._user!.uid.toString(),
                          //           shippingState: '',
                          //           buyer: '',
                          //           shippingName: '',
                          //           shippingPhone: '',
                          //           shippingZip: '',
                          //           shippingCity: '',
                          //           postertimeStamp: DateTime.now().toIso8601String(),
                          //           buyertimeStamp: '',
                          //           piToken: '',
                          //         );
                          //       }
                          //     });
                          //   },
                          // ),
                          DropdownButton<String>(
                            hint: const Text("Condition"),
                            value: _editedProduct.status,
                            items: _statusList.map((value) {
                              return DropdownMenuItem<String>(value: value, child: Text(value));
                            }).toList(),
                            onChanged: (value) {
                              if (value != null) {
                                setState(() {
                                  _updateEditedProduct(status: value);
                                });
                              }
                            },
                          ),

                          // DropdownButton<String>(
                          //   //value: _selectedType,
                          //   hint: Text("Category"),
                          //   value: _editedProduct.type,
                          //   items: _typeList.map<DropdownMenuItem<String>>((value) {
                          //     return DropdownMenuItem(child: Text(value), value: value);
                          //   }).toList(),
                          //   onChanged: (value) {
                          //     setState(() {
                          //       _editedProduct = Product(
                          //         title: _editedProduct.title,
                          //         price: _editedProduct.price,
                          //         description: _editedProduct.description,
                          //         imageUrl0: _editedProduct.imageUrl0,
                          //         imageUrl1: _editedProduct.imageUrl1,
                          //         imageUrl2: _editedProduct.imageUrl2,
                          //         id: _editedProduct.id,
                          //         isFavorite: _editedProduct.isFavorite,
                          //         sku: _editedProduct.sku,
                          //         status: _editedProduct.status,
                          //         type: value!,
                          //         size: _editedProduct.size,
                          //         shippingAddress: '',
                          //         shippingEmail: '',
                          //         poster: this._user!.email.toString() + ' ::> ' + this._user!.uid.toString(),
                          //         shippingState: '',
                          //         buyer: '',
                          //         shippingName: '',
                          //         shippingPhone: '',
                          //         shippingZip: '',
                          //         shippingCity: '',
                          //         postertimeStamp: DateTime.now().toIso8601String(),
                          //         buyertimeStamp: '',
                          //         piToken: '',
                          //       );
                          //     });
                          //   },
                          // ),
                          DropdownButton<String>(
                            hint: const Text("Category"),
                            value: _editedProduct.type,
                            items: _typeList.map((value) {
                              return DropdownMenuItem<String>(value: value, child: Text(value));
                            }).toList(),
                            onChanged: (value) {
                              if (value != null) {
                                setState(() {
                                  _updateEditedProduct(type: value);
                                });
                              }
                            },
                          ),

                          // DropdownButton<String>(
                          //   //value: _selectedType,
                          //   hint: Text("Size"),
                          //   value: _editedProduct.size,
                          //   items: _sizeList.map<DropdownMenuItem<String>>((value) {
                          //     return DropdownMenuItem(child: Text(value), value: value);
                          //   }).toList(),
                          //   onChanged: (value) {
                          //     setState(() {
                          //       _editedProduct = Product(
                          //         title: _editedProduct.title,
                          //         price: _editedProduct.price,
                          //         description: _editedProduct.description,
                          //         imageUrl0: _editedProduct.imageUrl0,
                          //         imageUrl1: _editedProduct.imageUrl1,
                          //         imageUrl2: _editedProduct.imageUrl2,
                          //         id: _editedProduct.id,
                          //         isFavorite: _editedProduct.isFavorite,
                          //         sku: _editedProduct.sku,
                          //         status: _editedProduct.status,
                          //         type: _editedProduct.type,
                          //         size: value!,
                          //         shippingAddress: '',
                          //         shippingEmail: '',
                          //         poster: this._user!.email.toString() + ' ::> ' + this._user!.uid.toString(),
                          //         shippingState: '',
                          //         buyer: '',
                          //         shippingName: '',
                          //         shippingPhone: '',
                          //         shippingZip: '',
                          //         shippingCity: '',
                          //         postertimeStamp: DateTime.now().toIso8601String(),
                          //         buyertimeStamp: '',
                          //         piToken: '',
                          //       );
                          //     });
                          //   },
                          // ),
                          DropdownButton<String>(
                            hint: const Text("Size"),
                            value: _editedProduct.size,
                            items: _sizeList.map((value) {
                              return DropdownMenuItem<String>(value: value, child: Text(value));
                            }).toList(),
                            onChanged: (value) {
                              if (value != null) {
                                setState(() {
                                  _updateEditedProduct(size: value);
                                });
                              }
                            },
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: <Widget>[
                          Flexible(
                            // child: TextFormField(
                            //   initialValue: _initValues['price'],
                            //   decoration: InputDecoration(labelText: 'Price'),
                            //   textInputAction: TextInputAction.next,
                            //   keyboardType: TextInputType.numberWithOptions(decimal: true),
                            //   focusNode: _priceFocusNode,
                            //   onFieldSubmitted: (_) {
                            //     FocusScope.of(context).requestFocus(_descriptionFocusNode);
                            //   },
                            //   validator: (value) {
                            //     if (value!.isEmpty) {
                            //       return 'Please enter a price.';
                            //     }
                            //     if (double.tryParse(value) == null) {
                            //       return 'Please enter a valid number.';
                            //     }
                            //     if (double.parse(value) <= 0) {
                            //       return 'Please enter a number greater than 0.';
                            //     }
                            //     return null;
                            //   },
                            //   onSaved: (value) {
                            //     if (value != null) {
                            //       _editedProduct = Product(
                            //         title: _editedProduct.title,
                            //         price: double.parse(value),
                            //         description: _editedProduct.description,
                            //         imageUrl0: _editedProduct.imageUrl0,
                            //         imageUrl1: _editedProduct.imageUrl1,
                            //         imageUrl2: _editedProduct.imageUrl2,
                            //         id: _editedProduct.id,
                            //         isFavorite: _editedProduct.isFavorite,
                            //         sku: _editedProduct.sku,
                            //         status: _editedProduct.status,
                            //         type: _editedProduct.type,
                            //         size: _editedProduct.size,
                            //         shippingAddress: '',
                            //         shippingEmail: '',
                            //         poster: this._user!.email.toString() + ' ::> ' + this._user!.uid.toString(),
                            //         shippingState: '',
                            //         buyer: '',
                            //         shippingName: '',
                            //         shippingPhone: '',
                            //         shippingZip: '',
                            //         shippingCity: '',
                            //         postertimeStamp: DateTime.now().toIso8601String(),
                            //         buyertimeStamp: '',
                            //         piToken: '',
                            //       );
                            //     }
                            //   },
                            // ),
                            child: TextFormField(
                              initialValue: _initValues['price']?.toString(),
                              decoration: const InputDecoration(labelText: 'Price'),
                              textInputAction: TextInputAction.next,
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              focusNode: _priceFocusNode,
                              onFieldSubmitted: (_) {
                                FocusScope.of(context).requestFocus(_descriptionFocusNode);
                              },
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter a price.';
                                }
                                final parsed = double.tryParse(value);
                                if (parsed == null) {
                                  return 'Please enter a valid number.';
                                }
                                if (parsed <= 0) {
                                  return 'Please enter a number greater than 0.';
                                }
                                return null;
                              },
                              onSaved: (value) {
                                if (value != null) {
                                  _updateEditedProduct(price: double.parse(value));
                                }
                              },
                            ),
                          ),
                          Flexible(
                            // child: TextFormField(
                            //   initialValue: _initValues['sku'],
                            //   decoration: InputDecoration(labelText: 'Sku'),
                            //   textInputAction: TextInputAction.next,
                            //   keyboardType: TextInputType.text,
                            //   onFieldSubmitted: (_) {
                            //     FocusScope.of(context).requestFocus(_descriptionFocusNode);
                            //   },
                            //   validator: (value) {
                            //     if (value!.isEmpty) {
                            //       return 'Please enter a product SKU.';
                            //     }
                            //     return null;
                            //   },
                            //   onSaved: (value) {
                            //     if (value != null) {
                            //       _editedProduct = Product(
                            //         title: _editedProduct.title,
                            //         price: _editedProduct.price,
                            //         description: _editedProduct.description,
                            //         imageUrl0: _editedProduct.imageUrl0,
                            //         imageUrl1: _editedProduct.imageUrl1,
                            //         imageUrl2: _editedProduct.imageUrl2,
                            //         id: _editedProduct.id,
                            //         isFavorite: _editedProduct.isFavorite,
                            //         sku: value,
                            //         status: _editedProduct.status,
                            //         type: _editedProduct.type,
                            //         size: _editedProduct.size,
                            //         shippingAddress: '',
                            //         shippingEmail: '',
                            //         poster: this._user!.email.toString() + ' ::> ' + this._user!.uid.toString(),
                            //         shippingState: '',
                            //         buyer: '',
                            //         shippingName: '',
                            //         shippingPhone: '',
                            //         shippingZip: '',
                            //         shippingCity: '',
                            //         postertimeStamp: DateTime.now().toIso8601String(),
                            //         buyertimeStamp: '',
                            //         piToken: '',
                            //       );
                            //     }
                            //   },
                            // ),
                            child: TextFormField(
                              initialValue: _initValues['sku']?.toString(),
                              decoration: const InputDecoration(labelText: 'SKU'),
                              textInputAction: TextInputAction.next,
                              keyboardType: TextInputType.text,
                              onFieldSubmitted: (_) {
                                FocusScope.of(context).requestFocus(_descriptionFocusNode);
                              },
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter a product SKU.';
                                }
                                return null;
                              },
                              onSaved: (value) {
                                if (value != null) {
                                  _updateEditedProduct(sku: value);
                                }
                              },
                            ),
                          ),
                        ],
                      ),

                      // TextFormField(
                      //   initialValue: _initValues['description'],
                      //   decoration: InputDecoration(labelText: 'Description'),
                      //   maxLines: 3,
                      //   keyboardType: TextInputType.multiline,
                      //   focusNode: _descriptionFocusNode,
                      //   textInputAction: TextInputAction.done,
                      //   validator: (value) {
                      //     if (value!.isEmpty) {
                      //       return 'Please enter a description.';
                      //     }
                      //     if (value.length < 10) {
                      //       return 'Should be at least 10 characters long.';
                      //     }
                      //     return null;
                      //   },
                      //   onSaved: (value) {
                      //     if (value != null) {
                      //       _editedProduct = Product(
                      //         title: _editedProduct.title,
                      //         price: _editedProduct.price,
                      //         description: value,
                      //         imageUrl0: _editedProduct.imageUrl0,
                      //         imageUrl1: _editedProduct.imageUrl1,
                      //         imageUrl2: _editedProduct.imageUrl2,
                      //         id: _editedProduct.id,
                      //         isFavorite: _editedProduct.isFavorite,
                      //         sku: _editedProduct.sku,
                      //         status: _editedProduct.status,
                      //         type: _editedProduct.type,
                      //         size: _editedProduct.size,
                      //         shippingAddress: '',
                      //         shippingEmail: '',
                      //         poster: this._user!.email.toString() + ' ::> ' + this._user!.uid.toString(),
                      //         shippingState: '',
                      //         buyer: '',
                      //         shippingName: '',
                      //         shippingPhone: '',
                      //         shippingZip: '',
                      //         shippingCity: '',
                      //         postertimeStamp: DateTime.now().toIso8601String(),
                      //         buyertimeStamp: '',
                      //         piToken: '',
                      //       );
                      //     }
                      //   },
                      // ),
                      TextFormField(
                        initialValue: _initValues['description']?.toString(),
                        decoration: const InputDecoration(labelText: 'Description'),
                        maxLines: 3,
                        keyboardType: TextInputType.multiline,
                        focusNode: _descriptionFocusNode,
                        textInputAction: TextInputAction.done,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter a description.';
                          }
                          if (value.length < 10) {
                            return 'Should be at least 10 characters long.';
                          }
                          return null;
                        },
                        onSaved: (value) {
                          if (value != null) {
                            _updateEditedProduct(description: value);
                          }
                        },
                      ),

                      SizedBox(height: 30),

                      // Row(
                      //   crossAxisAlignment: CrossAxisAlignment.end,
                      //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      //   children: <Widget>[
                      //     Flexible(
                      //       child: GestureDetector(
                      //         onTap: () {
                      //           // print("Box0 pressed");
                      //           // print("_storedImage0: $_storedImage0");
                      //           // print("_urlLoacation: $_urlLocation");
                      //           // print("_editedProduct0: ${_editedProduct.imageUrl0}");
                      //           displayBottomSheet(context, 'imageUrl0');
                      //         },
                      //         onLongPress: () {
                      //           print("Box0 long pressed");
                      //           {
                      //             showDialog(
                      //               context: context,
                      //               builder: (ctx) => AlertDialog(
                      //                 title: Text('Delete Image?', textAlign: TextAlign.center),
                      //                 content: Text('Do you want to delete image from current Product post?'),
                      //                 actions: <Widget>[
                      //                   TextButton(
                      //                     child: Text('No'),
                      //                     onPressed: () {
                      //                       Navigator.of(ctx).pop(false);
                      //                     },
                      //                   ),
                      //                   TextButton(
                      //                     child: Text('Yes', style: TextStyle(color: Colors.red)),
                      //                     onPressed: () {
                      //                       print("yes pressed");
                      //                       _urlLocation = 'imageUrl0';
                      //                       setState(() {
                      //                         _editedProduct = Product(
                      //                           title: _editedProduct.title,
                      //                           price: _editedProduct.price,
                      //                           description: _editedProduct.description,
                      //                           imageUrl0: 'imageUrl0',
                      //                           imageUrl1: _editedProduct.imageUrl1,
                      //                           imageUrl2: _editedProduct.imageUrl2,
                      //                           id: _editedProduct.id,
                      //                           isFavorite: _editedProduct.isFavorite,
                      //                           sku: _editedProduct.sku,
                      //                           status: _editedProduct.status,
                      //                           type: _editedProduct.type,
                      //                           size: _editedProduct.size,
                      //                           shippingAddress: '',
                      //                           shippingEmail: '',
                      //                           poster: this._user!.email.toString() + ' ::> ' + this._user!.uid.toString(),
                      //                           shippingState: '',
                      //                           buyer: '',
                      //                           shippingName: '',
                      //                           shippingPhone: '',
                      //                           shippingZip: '',
                      //                           shippingCity: '',
                      //                           postertimeStamp: DateTime.now().toIso8601String(),
                      //                           buyertimeStamp: '',
                      //                           piToken: '',
                      //                         );
                      //                       });
                      //
                      //                       //print("yes pressed #2");
                      //                       Navigator.of(ctx).pop(true);
                      //                     },
                      //                   ),
                      //                 ],
                      //               ),
                      //             );
                      //           }
                      //         },
                      //         child: Container(
                      //           alignment: Alignment.center,
                      //           width: 115,
                      //           //width: double.infinity,
                      //           height: 115,
                      //           margin: EdgeInsets.only(top: 8, right: 10),
                      //
                      //           decoration: BoxDecoration(border: Border.all(width: 2, color: Colors.grey)),
                      //
                      //           child:
                      //               _storedImage0 != null &&
                      //                   _urlLocation ==
                      //                       'imageUrl0' //need imageUrl from product
                      //               ? Image.file(_storedImage0!, fit: BoxFit.cover, width: double.infinity)
                      //               : _storedImage0 != null
                      //               ? Image.file(_storedImage0!, fit: BoxFit.cover, width: double.infinity)
                      //               : _editedProduct.imageUrl0 == '' || _editedProduct.imageUrl0 == 'imageUrl0'
                      //               ? Text('Select Image', textAlign: TextAlign.center)
                      //               : Image.network(_editedProduct.imageUrl0),
                      //           //: Text( 'No Image Taken'),
                      //         ),
                      //       ),
                      //     ),
                      //     Flexible(
                      //       child: GestureDetector(
                      //         onTap: () {
                      //           // print("Box1 pressed");
                      //           // print("_storedImage1: $_storedImage1");
                      //           // print("_urlLoacation: $_urlLocation");
                      //           displayBottomSheet(context, 'imageUrl1');
                      //         },
                      //         onLongPress: () {
                      //           print("Box1 long pressed");
                      //           {
                      //             showDialog(
                      //               context: context,
                      //               builder: (ctx) => AlertDialog(
                      //                 title: Text('Delete Image?', textAlign: TextAlign.center),
                      //                 content: Text('Do you want to delete image from current Product post?'),
                      //                 actions: <Widget>[
                      //                   TextButton(
                      //                     child: Text('No'),
                      //                     onPressed: () {
                      //                       Navigator.of(ctx).pop(false);
                      //                     },
                      //                   ),
                      //                   TextButton(
                      //                     child: Text('Yes', style: TextStyle(color: Colors.red)),
                      //                     onPressed: () {
                      //                       print("yes pressed");
                      //                       _urlLocation = 'imageUrl1';
                      //                       setState(() {
                      //                         _editedProduct = Product(
                      //                           title: _editedProduct.title,
                      //                           price: _editedProduct.price,
                      //                           description: _editedProduct.description,
                      //                           imageUrl0: _editedProduct.imageUrl0,
                      //                           imageUrl1: 'imageUrl1',
                      //                           imageUrl2: _editedProduct.imageUrl2,
                      //                           id: _editedProduct.id,
                      //                           isFavorite: _editedProduct.isFavorite,
                      //                           sku: _editedProduct.sku,
                      //                           status: _editedProduct.status,
                      //                           type: _editedProduct.type,
                      //                           size: _editedProduct.size,
                      //                           shippingAddress: '',
                      //                           shippingEmail: '',
                      //                           poster: this._user!.email.toString() + ' ::> ' + this._user!.uid.toString(),
                      //                           shippingState: '',
                      //                           buyer: '',
                      //                           shippingName: '',
                      //                           shippingPhone: '',
                      //                           shippingZip: '',
                      //                           shippingCity: '',
                      //                           postertimeStamp: DateTime.now().toIso8601String(),
                      //                           buyertimeStamp: '',
                      //                           piToken: '',
                      //                         );
                      //                       });
                      //
                      //                       print("yes pressed #2");
                      //                       Navigator.of(ctx).pop(true);
                      //                     },
                      //                   ),
                      //                 ],
                      //               ),
                      //             );
                      //           }
                      //         },
                      //         child: Container(
                      //           alignment: Alignment.center,
                      //           width: 115,
                      //           //width: double.infinity,
                      //           height: 115,
                      //           margin: EdgeInsets.only(top: 8, right: 10),
                      //           decoration: BoxDecoration(border: Border.all(width: 2, color: Colors.grey)),
                      //
                      //           child:
                      //               _storedImage1 != null &&
                      //                   _urlLocation ==
                      //                       'imageUrl1' //need imageUrl from product
                      //               ? Image.file(_storedImage1!, fit: BoxFit.cover, width: double.infinity)
                      //               : _storedImage1 != null
                      //               ? Image.file(_storedImage1!, fit: BoxFit.cover, width: double.infinity)
                      //               : _editedProduct.imageUrl1 == '' || _editedProduct.imageUrl1 == 'imageUrl1'
                      //               // : _editedProduct.imageUrl0 == null
                      //               ? Text('Select Image', textAlign: TextAlign.center)
                      //               : Image.network(_editedProduct.imageUrl1),
                      //         ),
                      //       ),
                      //     ),
                      //     Flexible(
                      //       child: GestureDetector(
                      //         onTap: () {
                      //           // print("Box2 pressed");
                      //           displayBottomSheet(context, 'imageUrl2');
                      //         },
                      //         onLongPress: () {
                      //           print("Box2 long pressed");
                      //           {
                      //             showDialog(
                      //               context: context,
                      //               builder: (ctx) => AlertDialog(
                      //                 title: Text('Delete Image?', textAlign: TextAlign.center),
                      //                 content: Text('Do you want to delete image from current Product post?'),
                      //                 actions: <Widget>[
                      //                   TextButton(
                      //                     child: Text('No'),
                      //                     onPressed: () {
                      //                       Navigator.of(ctx).pop(false);
                      //                     },
                      //                   ),
                      //                   TextButton(
                      //                     child: Text('Yes', style: TextStyle(color: Colors.red)),
                      //                     onPressed: () {
                      //                       print("yes pressed");
                      //                       _urlLocation = 'imageUrl2';
                      //                       setState(() {
                      //                         _editedProduct = Product(
                      //                           title: _editedProduct.title,
                      //                           price: _editedProduct.price,
                      //                           description: _editedProduct.description,
                      //                           imageUrl0: _editedProduct.imageUrl0,
                      //                           imageUrl1: _editedProduct.imageUrl1,
                      //                           imageUrl2: 'imageUrl2',
                      //                           id: _editedProduct.id,
                      //                           isFavorite: _editedProduct.isFavorite,
                      //                           sku: _editedProduct.sku,
                      //                           status: _editedProduct.status,
                      //                           type: _editedProduct.type,
                      //                           size: _editedProduct.size,
                      //                           shippingAddress: '',
                      //                           shippingEmail: '',
                      //                           poster: this._user!.email.toString() + ' ::> ' + this._user!.uid.toString(),
                      //                           shippingState: '',
                      //                           buyer: '',
                      //                           shippingName: '',
                      //                           shippingPhone: '',
                      //                           shippingZip: '',
                      //                           shippingCity: '',
                      //                           postertimeStamp: DateTime.now().toIso8601String(),
                      //                           buyertimeStamp: '',
                      //                           piToken: '',
                      //                         );
                      //                       });
                      //
                      //                       print("yes pressed #2");
                      //                       Navigator.of(ctx).pop(true);
                      //                     },
                      //                   ),
                      //                 ],
                      //               ),
                      //             );
                      //           }
                      //         },
                      //         child: Container(
                      //           alignment: Alignment.center,
                      //           width: 115,
                      //           height: 115,
                      //           margin: EdgeInsets.only(top: 8, right: 10),
                      //           decoration: BoxDecoration(border: Border.all(width: 2, color: Colors.grey)),
                      //
                      //           child:
                      //               _storedImage2 != null &&
                      //                   _urlLocation ==
                      //                       'imageUrl2' //need imageUrl from product
                      //               ? Image.file(_storedImage2!, fit: BoxFit.cover, width: double.infinity)
                      //               : _storedImage2 != null
                      //               ? Image.file(_storedImage2!, fit: BoxFit.cover, width: double.infinity)
                      //               : _editedProduct.imageUrl2 == '' || _editedProduct.imageUrl2 == 'imageUrl2'
                      //               ? Text('Select Image', textAlign: TextAlign.center)
                      //               : Image.network(_editedProduct.imageUrl2),
                      //           //: Text( 'No Image Taken),
                      //         ),
                      //       ),
                      //     ),
                      //   ],
                      // ),
                      // Padding(padding: const EdgeInsets.symmetric(vertical: 8.0), child: buildImagePickerGrid()),
                      Padding(padding: const EdgeInsets.symmetric(vertical: 8.0), child: buildCarouselSlider()),
                      Row(children: <Widget>[SizedBox(height: 20)]),
                    ],
                  ),
                ),
              ),
              // bottomNavigationBar: Container(
              //   decoration: BoxDecoration(
              //     color: Colors.white,
              //     boxShadow: [BoxShadow(color: Colors.black)],
              //   ),
              //   child: Padding(
              //     padding: EdgeInsets.all(15.0),
              //     child: TextButton.icon(
              //       style: TextButton.styleFrom(
              //         foregroundColor: Colors.white,
              //         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              //         minimumSize: Size(0, 48),
              //         backgroundColor: Colors.black,
              //       ),
              //       label: Text(
              //         'Save',
              //         style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.w400, color: Colors.white, wordSpacing: 2.0, letterSpacing: 0.9),
              //       ),
              //       icon: Icon(Icons.save, color: Colors.white),
              //       onPressed: () async {
              //         // print('Save Button pressed');
              //
              //         // print("!!!123!!!");
              //         // print('_pickedImage0 ::> ${_pickedImage0?.uri}');
              //         // print('_pickedImage1 ::> ${_pickedImage1?.uri}');
              //         // print('_pickedImage2 ::> ${_pickedImage2?.uri}');
              //
              //         _oldImage0 = _editedProduct.imageUrl0;
              //         _oldImage1 = _editedProduct.imageUrl1;
              //         _oldImage2 = _editedProduct.imageUrl2;
              //
              //         if (_form.currentState!.validate()) {
              //           await _uploadImage(_pickedImage0!, _oldImage0!, _pickedImage1!, _oldImage1!, _pickedImage2!, _oldImage2!);
              //
              //           Navigator.of(context).pop();
              //         }
              //
              //         // print('***image to be uploaded:$_pickedImage');
              //
              //         // print('After pause');
              //       },
              //       onLongPress: () async {
              //         print('<:: long press for duplicate ::>');
              //
              //         ///Add code to duplicate entry for multiple entries
              //       },
              //     ),
              //   ),
              // ),
              bottomNavigationBar: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [BoxShadow(color: Colors.black12)],
                ),
                child: Padding(
                  padding: EdgeInsets.all(15.0),
                  child: TextButton.icon(
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.black,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      minimumSize: Size(0, 48),
                    ),
                    icon: Icon(Icons.save, color: Colors.white),
                    label: Text(
                      'Save',
                      style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.w400, color: Colors.white, wordSpacing: 2.0, letterSpacing: 0.9),
                    ),
                    onPressed: () async {
                      final isValid = _form.currentState?.validate() ?? false;
                      if (!isValid) return;

                      _form.currentState?.save();

                      final oldImageUrls = List<String>.from(_editedProduct.imageUrls);

                      // Ensure all picked images are uploaded
                      print('🟨 Start save — picked images:');
                      for (int i = 0; i < _pickedImages.length; i++) {
                        print('🟨 Image $i: ${_pickedImages[i]?.path}');
                        final newImage = _pickedImages[i];
                        final oldImage = i < oldImageUrls.length ? oldImageUrls[i] : '';

                        if (newImage != null) {
                          final uploadedUrl = await _uploadSingleImage(newImage, oldImage);
                          print('✅ Uploaded URL $i: $uploadedUrl');

                          if (i < _editedProduct.imageUrls.length) {
                            _editedProduct.imageUrls[i] = uploadedUrl;
                          } else {
                            _editedProduct.imageUrls.add(uploadedUrl);
                          }
                        } else {
                          print('⛔ Skipping image $i — no file selected');
                        }
                      }

                      Provider.of<Products>(context, listen: false).addProduct(_editedProduct);

                      Navigator.of(context).pop();
                    },
                    onLongPress: () async {
                      print('<:: long press for duplicate ::>');
                      // TODO: Duplicate logic here
                    },
                  ),
                ),
              ),
            ),
          );
  }

  Widget buildCarouselSlider() {
    return CarouselSlider(
      options: CarouselOptions(height: 150, enableInfiniteScroll: false, viewportFraction: 0.5, enlargeCenterPage: true),
      items: List.generate(10, (index) {
        final hasImage = _editedProduct.imageUrls.length > index && _editedProduct.imageUrls[index].isNotEmpty;
        final imageUrl = hasImage ? _editedProduct.imageUrls[index] : null;

        return GestureDetector(
          onTap: () => displayBottomSheet(context, index),
          onLongPress: hasImage
              ? () => showDialog(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: Text('Delete Image?', textAlign: TextAlign.center),
                    content: Text('Do you want to delete this image from the product post?'),
                    actions: [
                      TextButton(child: Text('No'), onPressed: () => Navigator.of(ctx).pop()),
                      TextButton(
                        child: Text('Yes', style: TextStyle(color: Colors.red)),
                        onPressed: () {
                          setState(() {
                            _editedProduct.imageUrls[index] = '';
                          });
                          Navigator.of(ctx).pop();
                        },
                      ),
                    ],
                  ),
                )
              : null,
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              border: Border.all(width: 2, color: Colors.grey),
              borderRadius: BorderRadius.circular(8),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: imageUrl != null && imageUrl.isNotEmpty
                  ? imageUrl.startsWith('http')
                        ? Image.network(imageUrl, fit: BoxFit.cover, width: double.infinity)
                        : Image.file(File(imageUrl), fit: BoxFit.cover, width: double.infinity)
                  : Center(child: Text('Select Image')),
            ),
          ),
        );
      }),
    );
  }

  // Future<String> _uploadImage(File uploadingImage0, String oldImage0, File uploadingImage1, String oldImage1, File uploadingImage2, String oldImage2) async {
  //   File _image0 = uploadingImage0;
  //   File _image1 = uploadingImage1;
  //   File _image2 = uploadingImage2;
  //
  //   String link0 = '';
  //   String link1 = '';
  //   String link2 = '';
  //
  //   // print('now in _uploadImage');
  //   // print('upladingImage !!!:${_image0.toString()}');
  //   // print('leaving _uploadImage');
  //
  //   List<File> _images = [];
  //
  //   _images.add(_image0);
  //   _images.add(_image1);
  //   _images.add(_image2);
  //
  //   if (_image0.toString() == File('/fake/file/path').toString()) {
  //     print("TRUE TRUE TRUE");
  //   } else {
  //     print('---------------');
  //     print(_image0.toString());
  //     print(File('/fake/file/path').toString());
  //     print('---------------');
  //   }
  //   print('File::> ${File('')}');
  //   print('current value of _image0 ::> ${_image0.toString()}');
  //   print('_image0.toString() ::> ${_image0.toString()}');
  //
  //   if (_image0.toString() != File('/fake/file/path').toString()) {
  //     print('** Now in True _image0');
  //     await _uploadImage0(_image0);
  //     print('***await for link0 is done: $link0***');
  //   }
  //
  //   //if (_image1 != '') {
  //   if (_image1.toString() != File('/fake/file/path').toString()) {
  //     await _uploadImage1(_image1);
  //     print('***await for link1 is done: $link1***');
  //   }
  //
  //   //if (_image2 != '') {
  //   if (_image2.toString() != File('/fake/file/path').toString()) {
  //     await _uploadImage2(_image2);
  //     print('***new link2: $link2***');
  //   }
  //
  //   //fix here (use above logic to check against File('/fake/file/path')
  //   //check if each image slot IS blank/empty, then set to old image (meaning the image was not updated and the old one should be used)
  //   if (_image0.toString() == File('/fake/file/path').toString() && _image1.toString() == File('/fake/file/path').toString() && _image2.toString() == File('/fake/file/path').toString()) {
  //     setState(() {
  //       _editedProduct = Product(
  //         title: _editedProduct.title,
  //         price: _editedProduct.price,
  //         description: _editedProduct.description,
  //         imageUrl0: oldImage0,
  //         imageUrl1: oldImage1,
  //         imageUrl2: oldImage2,
  //         id: _editedProduct.id,
  //         isFavorite: _editedProduct.isFavorite,
  //         sku: _editedProduct.sku,
  //         status: _editedProduct.status,
  //         type: _editedProduct.type,
  //         size: _editedProduct.size,
  //         shippingAddress: '',
  //         shippingEmail: '',
  //         poster: this._user!.email.toString() + ' ::> ' + this._user!.uid.toString(),
  //         shippingState: '',
  //         buyer: '',
  //         shippingName: '',
  //         shippingPhone: '',
  //         shippingZip: '',
  //         shippingCity: '',
  //         postertimeStamp: DateTime.now().toIso8601String(),
  //         buyertimeStamp: '',
  //         piToken: '',
  //       );
  //       // print('::> TimeStamp check: ${DateTime.now()} <::');
  //       // print('::> Other check: ${DateTime.now().toIso8601String()} <::');
  //       // print('::> Other check: ${_editedProduct.postertimeStamp} <::');
  //     });
  //
  //     _saveForm();
  //   }
  //
  //   _saveForm();
  //   return 'done';
  // }

  // Future<List<String>> _uploadImage(List<File?> pickedImages, List<String> oldImageUrls) async {
  //   List<String> finalUrls = [];
  //
  //   for (int i = 0; i < pickedImages.length; i++) {
  //     final image = pickedImages[i];
  //
  //     if (image != null && image.path != '/fake/file/path') {
  //       // Upload new image and get URL
  //       final uploadedUrl = await _uploadSingleImage(image, index: i);
  //       finalUrls.add(uploadedUrl);
  //     } else if (i < oldImageUrls.length) {
  //       // Retain old image if no new image provided
  //       finalUrls.add(oldImageUrls[i]);
  //     } else {
  //       // Fill with empty string if there's no new or old image
  //       finalUrls.add('');
  //     }
  //   }
  //
  //   return finalUrls;
  // }

  // void displayBottomSheet(BuildContext context, String urlLocation) {
  //   print("current URL Position: $urlLocation");
  //
  //   showModalBottomSheet(
  //     context: context,
  //     builder: (ctx) {
  //       return Container(
  //         height: MediaQuery.of(context).size.height * 0.12,
  //         child: Row(
  //           children: <Widget>[
  //             Expanded(
  //               child: TextButton.icon(
  //                 icon: Icon(Icons.camera, color: Colors.black),
  //                 label: Text('Camera', style: TextStyle(color: Colors.black)),
  //                 onPressed: () => _takePicture(urlLocation),
  //               ),
  //             ),
  //             VerticalDivider(thickness: 2, color: Colors.black, width: 10),
  //             Expanded(
  //               child: TextButton.icon(
  //                 icon: Icon(Icons.filter, color: Colors.black),
  //                 label: Text('Gallery', style: TextStyle(color: Colors.black)),
  //                 onPressed: () => _selectPicture(urlLocation),
  //               ),
  //             ),
  //           ],
  //         ),
  //       );
  //     },
  //   );
  // }

  void displayBottomSheet(BuildContext context, int index) {
    showModalBottomSheet(
      context: context,
      builder: (ctx) => Container(
        height: MediaQuery.of(context).size.height * 0.12,
        child: Row(
          children: <Widget>[
            Expanded(
              child: TextButton.icon(icon: Icon(Icons.camera), label: Text('Camera'), onPressed: () => _takePicture(index)),
            ),
            VerticalDivider(thickness: 2),
            Expanded(
              child: TextButton.icon(icon: Icon(Icons.filter), label: Text('Gallery'), onPressed: () => _selectPicture(index)),
            ),
          ],
        ),
      ),
    );
  }

  // Future<void> _uploadImage0(File _image0) async {
  //   String link0 = '';
  //   //String link1;
  //
  //   print('**_uploadImage0 current _image0 ::> $_image0');
  //   FirebaseStorage fs = FirebaseStorage.instance;
  //
  //   Reference rootReference = fs.ref();
  //
  //   Reference pictureFolderRef = rootReference.child("pictures").child("${DateTime.now()}");
  //
  //   await pictureFolderRef.putFile(_image0).then((storageTask) async {
  //     link0 = await storageTask.ref.getDownloadURL();
  //   });
  //
  //   print("uploaded");
  //   print("**********");
  //   print(link0);
  //
  //   print('current imageUrl ${_editedProduct.imageUrl0}');
  //   print('current link value ${link0.toString()}');
  //   setState(() {
  //     _editedProduct = Product(
  //       title: _editedProduct.title,
  //       price: _editedProduct.price,
  //       description: _editedProduct.description,
  //       imageUrl0: link0.toString(),
  //       imageUrl1: _editedProduct.imageUrl1,
  //       imageUrl2: _editedProduct.imageUrl2,
  //       id: _editedProduct.id,
  //       isFavorite: _editedProduct.isFavorite,
  //       sku: _editedProduct.sku,
  //       status: _editedProduct.status,
  //       type: _editedProduct.type,
  //       size: _editedProduct.size,
  //       shippingAddress: '',
  //       shippingEmail: '',
  //       poster: this._user!.email.toString() + ' ::> ' + this._user!.uid.toString(),
  //       shippingState: '',
  //       buyer: '',
  //       shippingName: '',
  //       shippingPhone: '',
  //       shippingZip: '',
  //       shippingCity: '',
  //       postertimeStamp: DateTime.now().toIso8601String(),
  //       buyertimeStamp: '',
  //       piToken: '',
  //     );
  //   });
  //
  //   print('***new link: $link0***');
  // }
  //
  // Future<void> _uploadImage1(File _image1) async {
  //   String link1 = '';
  //
  //   FirebaseStorage fs = FirebaseStorage.instance;
  //
  //   Reference rootReference = fs.ref();
  //
  //   Reference pictureFolderRef = rootReference.child("pictures").child("${DateTime.now()}");
  //
  //   await pictureFolderRef.putFile(_image1).then((storageTask) async {
  //     link1 = await storageTask.ref.getDownloadURL();
  //   });
  //
  //   print("uploaded");
  //   print("**********");
  //   print(link1);
  //
  //   print('current imageUrl ${_editedProduct.imageUrl0}');
  //   print('current link value ${link1.toString()}');
  //   setState(() {
  //     _editedProduct = Product(
  //       title: _editedProduct.title,
  //       price: _editedProduct.price,
  //       description: _editedProduct.description,
  //       imageUrl0: _editedProduct.imageUrl0,
  //       imageUrl1: link1.toString(),
  //       imageUrl2: _editedProduct.imageUrl2,
  //       id: _editedProduct.id,
  //       isFavorite: _editedProduct.isFavorite,
  //       sku: _editedProduct.sku,
  //       status: _editedProduct.status,
  //       type: _editedProduct.type,
  //       size: _editedProduct.size,
  //       shippingAddress: '',
  //       shippingEmail: '',
  //       poster: this._user!.email.toString() + ' ::> ' + this._user!.uid.toString(),
  //       shippingState: '',
  //       buyer: '',
  //       shippingName: '',
  //       shippingPhone: '',
  //       shippingZip: '',
  //       shippingCity: '',
  //       postertimeStamp: DateTime.now().toIso8601String(),
  //       buyertimeStamp: '',
  //       piToken: '',
  //     );
  //   });
  //   print('***new link: $link1***');
  //   //    _saveForm();
  //   //return link;
  //   //   });
  // }
  //
  // Future<void> _uploadImage2(File _image2) async {
  //   String link2 = '';
  //
  //   FirebaseStorage fs = FirebaseStorage.instance;
  //
  //   Reference rootReference = fs.ref();
  //
  //   Reference pictureFolderRef = rootReference.child("pictures").child("${DateTime.now()}");
  //
  //   await pictureFolderRef.putFile(_image2)
  //   //.onComplete
  //   .then((storageTask) async {
  //     link2 = await storageTask.ref.getDownloadURL();
  //   });
  //   print("uploaded");
  //   print("**********");
  //   print(link2);
  //
  //   print('current imageUrl ${_editedProduct.imageUrl2}');
  //   print('current link value ${link2.toString()}');
  //   setState(() {
  //     _editedProduct = Product(
  //       title: _editedProduct.title,
  //       price: _editedProduct.price,
  //       description: _editedProduct.description,
  //       imageUrl0: _editedProduct.imageUrl0,
  //       imageUrl1: _editedProduct.imageUrl1,
  //       imageUrl2: link2.toString(),
  //       id: _editedProduct.id,
  //       isFavorite: _editedProduct.isFavorite,
  //       sku: _editedProduct.sku,
  //       status: _editedProduct.status,
  //       type: _editedProduct.type,
  //       size: _editedProduct.size,
  //       shippingAddress: '',
  //       shippingEmail: '',
  //       poster: this._user!.email.toString() + ' ::> ' + this._user!.uid.toString(),
  //       shippingState: '',
  //       buyer: '',
  //       shippingName: '',
  //       shippingPhone: '',
  //       shippingZip: '',
  //       shippingCity: '',
  //       postertimeStamp: DateTime.now().toIso8601String(),
  //       buyertimeStamp: '',
  //       piToken: '',
  //     );
  //   });
  // }

  Future<String> _uploadSingleImage(File imageFile, String oldUrl) async {
    print('📸 Uploading image: ${imageFile.path}');
    try {
      if (imageFile.path == '/fake/file/path') return oldUrl;

      final storageRef = FirebaseStorage.instance.ref().child('pictures/${DateTime.now().millisecondsSinceEpoch}_${imageFile.path.split('/').last}');

      final uploadTask = await storageRef.putFile(imageFile);
      final downloadUrl = await uploadTask.ref.getDownloadURL();

      return downloadUrl; // ✅ must return Firebase URL
    } catch (e) {
      print('Upload failed: $e');
      return oldUrl;
    }
  }

  Future<String> uploadImageToFirebase(File imageFile) async {
    FirebaseStorage storage = FirebaseStorage.instance;
    final ref = storage.ref().child('pictures/${DateTime.now().toIso8601String()}');
    final uploadTask = await ref.putFile(imageFile);
    return await uploadTask.ref.getDownloadURL();
  }
}
