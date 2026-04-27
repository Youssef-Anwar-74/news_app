import '../api/model/sources/source.dart';

class SourceResponse {
  SourceResponse({
    this.status,
    this.sources,
    this.code,
    this.message,
  });

  SourceResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    code = json['code'];
    message = json['message'];

    if (json['sources'] != null) {
      sources = (json['sources'] as List)
          .map((v) => Source.fromJson(v))
          .toList();
    }
  }

  String? status;
  List<Source>? sources;
  String? code;
  String? message;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['code'] = code;
    map['message'] = message;
    if (sources != null) {
      map['sources'] = sources!.map((v) => v.toJson()).toList();
    }
    return map;
  }
}