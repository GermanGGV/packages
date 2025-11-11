// Copyright 2013 The Flutter Authors
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/foundation.dart' show immutable;

import 'location.dart';

/// Represents a Point of Interest (POI) on the map.
///
/// A POI represents a notable location such as a business, landmark, or other
/// place of interest that appears on Google Maps.
@immutable
class PointOfInterest {
  /// Creates a [PointOfInterest].
  const PointOfInterest({
    required this.placeId,
    required this.name,
    required this.position,
  });

  /// The Google Place ID of the POI.
  ///
  /// This ID can be used with the Google Places API to get more information
  /// about the location.
  final String placeId;

  /// The name of the POI as it appears on the map.
  final String name;

  /// The geographical coordinates of the POI.
  final LatLng position;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other.runtimeType != runtimeType) {
      return false;
    }
    return other is PointOfInterest &&
        placeId == other.placeId &&
        name == other.name &&
        position == other.position;
  }

  @override
  int get hashCode => Object.hash(placeId, name, position);

  @override
  String toString() {
    return 'PointOfInterest{placeId: $placeId, name: $name, position: $position}';
  }
}
