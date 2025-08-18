import 'dart:io';
import 'dart:typed_data';

import 'package:zuvo_landingpage/utils/formatters/formatter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:get/get.dart';

class ImageModel {
  String id;
  final String url;
  final String folder;
  final String filename;
  final String? contentType;
  final int? sizeBytes;
  String mediaCategory;
  final String? fullPath;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  // Not Mapped
  final File? file;
  RxBool isSelected = false.obs;
  final Uint8List? localImageToDisplay;

  ImageModel({
    this.id = '',
    required this.url,
    required this.folder,
    required this.filename,
    this.contentType,
    this.sizeBytes,
    this.mediaCategory = '',
    this.fullPath,
    this.createdAt,
    this.updatedAt,
    this.file,
    this.localImageToDisplay,
  });

  //----- Helper Functions -----
  static ImageModel empty() => ImageModel(
        url: '',
        folder: '',
        filename: '',
      );

  String get createdAtFormatted => CustomFormatter.formatDate(createdAt);

  String get updatedAtFormatted => CustomFormatter.formatDate(updatedAt);

  //----- Convert To Json To Upload To Firestore -----
  Map<String, dynamic> toJson() {
    return {
      'url': url,
      'folder': folder,
      'filename': filename,
      'contentType': contentType,
      'mediaCategory': mediaCategory,
      'fullPath': fullPath,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }

  //----- Convert Firestore Json & Map To ImageModel -----
  factory ImageModel.fromSnapshot(
      DocumentSnapshot<Map<String, dynamic>> document) {
    if (document.data() != null) {
      final data = document.data()!;

      return ImageModel(
        id: document.id,
        url: data['url'] ?? '',
        folder: data['folder'] ?? '',
        filename: data['filename'] ?? '',
        contentType: data['contentType'] ?? '',
        sizeBytes: data['sizeBytes'] ?? 0,
        mediaCategory: data['mediaCategory'],
        fullPath: data['fullPath'] ?? '',
        createdAt:
            data.containsKey('createdAt') ? data['createdAt']?.toDate() : null,
        updatedAt:
            data.containsKey('updatedAt') ? data['updatedAt']?.toDate() : null,
      );
    } else {
      return ImageModel.empty();
    }
  }

  //----- Map Firebase Storage Data -----
  factory ImageModel.fromFirebaseMetadata(FullMetadata metadata, String folder,
      String filename, String downloadUrl) {
    return ImageModel(
      url: downloadUrl,
      folder: folder,
      filename: filename,
      contentType: metadata.contentType,
      sizeBytes: metadata.size,
      updatedAt: metadata.updated,
      createdAt: metadata.timeCreated,
      fullPath: metadata.fullPath,
    );
  }
}
