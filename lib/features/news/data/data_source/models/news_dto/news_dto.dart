import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

import 'article.dart';

part 'news_dto.g.dart';

@JsonSerializable()
class NewsDto extends Equatable {
  final String? status;
  final int? totalResults;
  final List<Article>? articles;

  const NewsDto({this.status, this.totalResults, this.articles});

  factory NewsDto.fromJson(Map<String, dynamic> json) {
    return _$NewsDtoFromJson(json);
  }

  Map<String, dynamic> toJson() => _$NewsDtoToJson(this);

  @override
  List<Object?> get props => [status, totalResults, articles];
}
