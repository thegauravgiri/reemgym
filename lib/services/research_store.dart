import 'dart:math' as math;

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;

import '../models.dart';
import 'food_analyzer.dart';

/// One analysed meal, kept for research: what was sent, what the model
/// answered, and what the user corrected it to before logging.
class ResearchSample {
  final FoodEntry logged;
  final AnalysisResult analysis;
  final Uint8List? image;
  final String mimeType;
  final String? description;

  const ResearchSample({
    required this.logged,
    required this.analysis,
    this.image,
    this.mimeType = 'image/jpeg',
    this.description,
  });
}

/// Saves research samples. Only called for users who agreed to share.
abstract class ResearchStore {
  Future<void> save(String uid, ResearchSample sample);
}

class NoResearchStore implements ResearchStore {
  @override
  Future<void> save(String uid, ResearchSample sample) async {}
}

/// A meal photo ready to store for research.
class ResearchPhoto {
  final Uint8List jpeg;
  final int width;
  final int height;
  const ResearchPhoto(this.jpeg, this.width, this.height);
}

/// Longest side of a stored research photo, in pixels.
const researchPhotoMaxSide = 1024;

/// Largest stored photo. Firestore documents are capped at 1 MiB; this
/// leaves room for the other fields.
const researchPhotoMaxBytes = 700 * 1024;

/// Re-encodes [bytes] for the research dataset: rotation from EXIF is baked
/// into the pixels, the long side is at most [researchPhotoMaxSide], and the
/// result is a plain JPEG with **no metadata** (no GPS location, camera or
/// time). Quality steps down until it fits [researchPhotoMaxBytes].
/// Returns null if the image can't be decoded or made small enough.
ResearchPhoto? prepareResearchPhoto(Uint8List bytes) {
  final decoded = img.decodeImage(bytes);
  if (decoded == null) return null;
  var image = img.bakeOrientation(decoded);
  final longSide = math.max(image.width, image.height);
  if (longSide > researchPhotoMaxSide) {
    image = image.width >= image.height
        ? img.copyResize(image, width: researchPhotoMaxSide)
        : img.copyResize(image, height: researchPhotoMaxSide);
  }
  // Drop every metadata block, so nothing but pixels is written out.
  image.exif = img.ExifData();
  for (final quality in [82, 72, 60, 48]) {
    final jpeg = img.encodeJpg(image, quality: quality);
    if (jpeg.length <= researchPhotoMaxBytes) {
      return ResearchPhoto(jpeg, image.width, image.height);
    }
  }
  return null;
}

/// Everything goes to Firestore, which stays free on the Spark plan:
///
/// * the record: `users/{uid}/analyses/{entryId}`
/// * the photo, as a compressed JPEG blob: `users/{uid}/analysisPhotos/{entryId}`
///
/// The photo lives in its own document so records stay small to query. To
/// build a dataset, run a collection-group query on `analyses` and fetch the
/// matching `analysisPhotos` documents.
class FirebaseResearchStore implements ResearchStore {
  @override
  Future<void> save(String uid, ResearchSample sample) async {
    try {
      final db = FirebaseFirestore.instance;
      final id = sample.logged.id;
      final user = db.collection('users').doc(uid);

      String? photoPath;
      if (sample.image != null) {
        // Decoding and encoding take a moment, so keep them off the UI thread.
        final photo = await compute(prepareResearchPhoto, sample.image!);
        if (photo == null) {
          debugPrint('Research photo skipped: could not prepare it.');
        } else {
          final ref = user.collection('analysisPhotos').doc(id);
          await ref.set({
            'uid': uid,
            'entryId': id,
            'createdAt': FieldValue.serverTimestamp(),
            'contentType': 'image/jpeg',
            'width': photo.width,
            'height': photo.height,
            'bytes': photo.jpeg.length,
            'jpeg': Blob(photo.jpeg),
          });
          photoPath = ref.path;
        }
      }

      await user.collection('analyses').doc(id).set({
        'uid': uid,
        'entryId': id,
        'createdAt': FieldValue.serverTimestamp(),
        'input': sample.image != null ? 'photo' : 'text',
        'photoPath': photoPath,
        'description': sample.description,
        'model': sample.analysis.model,
        'ownKey': sample.analysis.ownKey,
        'ai': sample.analysis.toMap(),
        'logged': {
          'title': sample.logged.title,
          'meal': sample.logged.meal.name,
          'items': sample.logged.items.map((i) => i.toMap()).toList(),
          'calories': sample.logged.calories,
          'protein': sample.logged.protein,
          'carbs': sample.logged.carbs,
          'fat': sample.logged.fat,
        },
      });
    } catch (e) {
      // Never let research capture get in the way of logging a meal.
      debugPrint('Saving research sample failed: $e');
    }
  }
}
