import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import '../services/decision_service.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final result = context.watch<DecisionService>().currentResult;

    if (result == null) {
      return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: const Text('Analysis Results'),
        ),
        body: const Center(
          child: Text('No results available.'),
        ),
      );
    }

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: const Text('Analysis Results'),
          bottom: TabBar(
            indicatorColor: const Color(0xFF67BA90),
            labelColor: const Color(0xFF67BA90),
            unselectedLabelColor: Colors.grey,
            indicatorSize: TabBarIndicatorSize.label,
            tabs: const [
              Tab(text: 'Pros/Cons'),
              Tab(text: 'Comparison'),
              Tab(text: 'SWOT'),
            ],
          ),
        ),
        body: Column(
          children: [
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF67BA90),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info_outline, color: Colors.white),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      result.decisions,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  Markdown(
                    data: result.prosAndCons,
                    styleSheet: MarkdownStyleSheet(
                      h3: const TextStyle(color: Color(0xFF67BA90), fontWeight: FontWeight.bold),
                    ),
                  ),
                  Markdown(
                    data: result.comparisonTable,
                    styleSheet: MarkdownStyleSheet(
                      tableBorder: TableBorder.all(color: Colors.grey.shade300),
                      tableHead: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  Markdown(
                    data: result.swotAnalysis,
                    styleSheet: MarkdownStyleSheet(
                      h3: const TextStyle(color: Color(0xFF67BA90), fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
