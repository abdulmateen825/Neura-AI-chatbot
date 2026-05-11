
import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:flutter_application_2/services/chat_web.dart';
import 'package:shimmer/shimmer.dart';

class Answersection extends StatefulWidget {
  const Answersection({super.key});

  @override
  State<Answersection> createState() => _AnswersectionState();
}

class _AnswersectionState extends State<Answersection> {
  bool isloading = true;
  String fullResponse = "";
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    ChatWebService().contentStream.listen((data) {
      setState(() {
        if (isloading) {
          fullResponse = "";
          isloading = false;
        }
        fullResponse += data['data'];
      });

      // Auto-scroll to bottom
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_scrollController.hasClients) {
          _scrollController.animateTo(
            _scrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
          );
        }
      });
    });
  }

  Widget _buildShimmerPlaceholder() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(6, (index) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: Colors.grey.shade100,
            child: Container(
              width: double.infinity,
              height: 16,
              color: Colors.white,
            ),
          ),
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(16),
      ),
      child: SizedBox(
        height: 300, // Adjust based on your layout
        child: isloading
            ? _buildShimmerPlaceholder()
            : SingleChildScrollView(
                controller: _scrollController,
                child: MarkdownBody(
                  data: fullResponse,
                  styleSheet: MarkdownStyleSheet(
                    p: const TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),
      ),
    );
  }
}

