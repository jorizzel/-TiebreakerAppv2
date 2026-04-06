import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';

import '../services/decision_service.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    final decisionService = Provider.of<DecisionService>(context).currentResult;
    final result = decisionService?.currentResult;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Analysis Results'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Pros and Cons'),
              Tab(text: 'Comparison Table'),
              Tab(text: 'SWOT Analysis'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            Markdown(data: result!.prosAndCons),
            Markdown(data: result!.comparisonTable),
            Markdown(data: result!.swotAnalysis),
          ],
        ),
      ),
    );
  }
}