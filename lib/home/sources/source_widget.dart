import 'package:flutter/material.dart';
import 'package:news_app/home/news/news_widget.dart';
import 'package:news_app/home/sources/source_tab.dart';
import 'package:news_app/utils/app_colors.dart';
import '../../api/model/sources/source.dart';

class SourceWidget extends StatefulWidget {
  final List<Source> sourcesList;

  const SourceWidget({super.key, required this.sourcesList});

  @override
  State<SourceWidget> createState() => _SourceWidgetState();
}

class _SourceWidgetState extends State<SourceWidget> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    if (widget.sourcesList.isEmpty) {
      return const Center(child: Text("No Sources Found"));
    }

    return DefaultTabController(
        length: widget.sourcesList.length,
        child: Column(
          children: [
            TabBar(
                isScrollable: true,
                indicatorColor: Theme.of(context).splashColor,
                dividerColor: AppColors.transparentColor,
                tabAlignment: TabAlignment.start,
                onTap: (index) {
                  selectedIndex = index;
                  setState(() {});
                },
                tabs: widget.sourcesList
                    .map((source) => SourceTab(
                          sources: source,
                          isSelected: selectedIndex ==
                              widget.sourcesList.indexOf(source),
                        ))
                    .toList()),
            Expanded(
              child: NewsWidget(
                key: ValueKey(widget.sourcesList[selectedIndex].id),
                source: widget.sourcesList[selectedIndex],
              ),
            )
          ],
        ));
  }
}
