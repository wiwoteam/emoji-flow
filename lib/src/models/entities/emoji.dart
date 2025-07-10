import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:mid_journal/gen/assets.gen.dart';

part 'emoji.g.dart';
@JsonSerializable()
@CopyWith()
class Emoji extends Equatable {
  final String emojiName;
  final String image;

  const Emoji({
    required this.emojiName,
    required this.image,
  });

  factory Emoji.terrible({bool status = true}) => Emoji(emojiName: "Terrible", image: status ? Assets.images.icTerrible.path : Assets.images.icTerribleOffPng.path);
  factory Emoji.bad({bool status = true}) => Emoji(emojiName: "Bad", image: status ? Assets.images.icBad.path : Assets.images.icBadOffPng.path);
  factory Emoji.neutral({bool status = true}) => Emoji(emojiName: "Neutral", image: status ? Assets.images.icNeutral.path : Assets.images.icNeutralOff.path);
  factory Emoji.happy({bool status = true}) => Emoji(emojiName: "Happy", image: status ? Assets.images.icHappy.path : Assets.images.icHappyOffPng.path);
  factory Emoji.awesome({bool status = true}) => Emoji(emojiName: "Awesome", image: status ? Assets.images.icAwesome.path : Assets.images.icAwesomeOffPng.path);
  
  @override
  List<Object?> get props => [emojiName, image];

  factory Emoji.fromJson(Map<String, dynamic> json) => _$EmojiFromJson(json);
  Map<String, dynamic> toJson() => _$EmojiToJson(this);

  String get activeImage {
    switch (emojiName) {
      case "Terrible":
        return Assets.images.icTerrible.path;
      case "Bad":
        return Assets.images.icBad.path;
      case "Neutral":
        return Assets.images.icNeutral.path;
      case "Happy":
        return Assets.images.icHappy.path;
      case "Awesome":
        return Assets.images.icAwesome.path;
      default:
        return Assets.images.icTerrible.path;
    }
  }

  String get inactiveImage {
    switch (emojiName) {
      case "Terrible":
        return Assets.images.icTerribleOffPng.path;
      case "Bad":
        return Assets.images.icBadOffPng.path;
      case "Neutral":
        return Assets.images.icNeutralOff.path;
      case "Happy":
        return Assets.images.icHappyOffPng.path;
      case "Awesome":
        return Assets.images.icAwesomeOffPng.path;
      default:
        return Assets.images.icTerribleOffPng.path;
    }
  }

  bool get isActive {
    return image != inactiveImage;
  }

}