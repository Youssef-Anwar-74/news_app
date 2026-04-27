import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news_app/model/source_response.dart';

import '../../api/model/sources/source.dart';

class SourceTab extends StatelessWidget {
  final Source sources ;
  final bool isSelected;
   SourceTab({super.key , required this.sources ,
     required this.isSelected });

  @override
  Widget build(BuildContext context) {
    return Text(sources.name?? "" ,
      style: isSelected?
      Theme.of(context).textTheme.labelLarge :
      Theme.of(context).textTheme.labelMedium,
    );
  }
}
