// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/widgets.dart';

class $AssetsIconsGen {
  const $AssetsIconsGen();

  /// File path: assets/icons/facebook.svg
  String get facebook => 'assets/icons/facebook.svg';

  /// File path: assets/icons/google-plus.svg
  String get googlePlus => 'assets/icons/google-plus.svg';

  /// File path: assets/icons/login.svg
  String get login => 'assets/icons/login.svg';

  /// File path: assets/icons/signup.svg
  String get signup => 'assets/icons/signup.svg';

  /// File path: assets/icons/twitter.svg
  String get twitter => 'assets/icons/twitter.svg';

  /// List of all assets
  List<String> get values => [facebook, googlePlus, login, signup, twitter];
}

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/Be.jpg
  AssetGenImage get be => const AssetGenImage('assets/images/Be.jpg');

  /// File path: assets/images/News.jpg
  AssetGenImage get news => const AssetGenImage('assets/images/News.jpg');

  /// File path: assets/images/News_icon.jpg
  AssetGenImage get newsIcon =>
      const AssetGenImage('assets/images/News_icon.jpg');

  /// File path: assets/images/entertaiment.avif
  String get entertaiment => 'assets/images/entertaiment.avif';

  /// File path: assets/images/error.png
  AssetGenImage get error => const AssetGenImage('assets/images/error.png');

  /// File path: assets/images/general.avif
  String get general => 'assets/images/general.avif';

  /// File path: assets/images/health.avif
  String get health => 'assets/images/health.avif';

  /// File path: assets/images/login_bottom.png
  AssetGenImage get loginBottom =>
      const AssetGenImage('assets/images/login_bottom.png');

  /// File path: assets/images/main_bottom.png
  AssetGenImage get mainBottom =>
      const AssetGenImage('assets/images/main_bottom.png');

  /// File path: assets/images/main_top.png
  AssetGenImage get mainTop =>
      const AssetGenImage('assets/images/main_top.png');

  /// File path: assets/images/science.avif
  String get science => 'assets/images/science.avif';

  /// File path: assets/images/signup_top.png
  AssetGenImage get signupTop =>
      const AssetGenImage('assets/images/signup_top.png');

  /// File path: assets/images/sports.avif
  String get sports => 'assets/images/sports.avif';

  /// File path: assets/images/technology.avif
  String get technology => 'assets/images/technology.avif';

  /// File path: assets/images/welcom.png
  AssetGenImage get welcom => const AssetGenImage('assets/images/welcom.png');

  /// List of all assets
  List<dynamic> get values => [
    be,
    news,
    newsIcon,
    entertaiment,
    error,
    general,
    health,
    loginBottom,
    mainBottom,
    mainTop,
    science,
    signupTop,
    sports,
    technology,
    welcom,
  ];
}

class Assets {
  const Assets._();

  static const $AssetsIconsGen icons = $AssetsIconsGen();
  static const $AssetsImagesGen images = $AssetsImagesGen();
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
    this.animation,
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;
  final AssetGenImageAnimation? animation;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({AssetBundle? bundle, String? package}) {
    return AssetImage(_assetName, bundle: bundle, package: package);
  }

  String get path => _assetName;

  String get keyName => _assetName;
}

class AssetGenImageAnimation {
  const AssetGenImageAnimation({
    required this.isAnimation,
    required this.duration,
    required this.frames,
  });

  final bool isAnimation;
  final Duration duration;
  final int frames;
}
