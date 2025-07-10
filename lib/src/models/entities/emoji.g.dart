// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'emoji.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$EmojiCWProxy {
  Emoji emojiName(String emojiName);

  Emoji image(String image);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `Emoji(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// Emoji(...).copyWith(id: 12, name: "My name")
  /// ````
  Emoji call({
    String emojiName,
    String image,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfEmoji.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfEmoji.copyWith.fieldName(...)`
class _$EmojiCWProxyImpl implements _$EmojiCWProxy {
  const _$EmojiCWProxyImpl(this._value);

  final Emoji _value;

  @override
  Emoji emojiName(String emojiName) => this(emojiName: emojiName);

  @override
  Emoji image(String image) => this(image: image);

  @override

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `Emoji(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// Emoji(...).copyWith(id: 12, name: "My name")
  /// ````
  Emoji call({
    Object? emojiName = const $CopyWithPlaceholder(),
    Object? image = const $CopyWithPlaceholder(),
  }) {
    return Emoji(
      emojiName: emojiName == const $CopyWithPlaceholder()
          ? _value.emojiName
          // ignore: cast_nullable_to_non_nullable
          : emojiName as String,
      image: image == const $CopyWithPlaceholder()
          ? _value.image
          // ignore: cast_nullable_to_non_nullable
          : image as String,
    );
  }
}

extension $EmojiCopyWith on Emoji {
  /// Returns a callable class that can be used as follows: `instanceOfEmoji.copyWith(...)` or like so:`instanceOfEmoji.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$EmojiCWProxy get copyWith => _$EmojiCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Emoji _$EmojiFromJson(Map<String, dynamic> json) => Emoji(
      emojiName: json['emojiName'] as String,
      image: json['image'] as String,
    );

Map<String, dynamic> _$EmojiToJson(Emoji instance) => <String, dynamic>{
      'emojiName': instance.emojiName,
      'image': instance.image,
    };
