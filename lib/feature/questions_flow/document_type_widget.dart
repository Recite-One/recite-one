import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:najwa_brighach/core/services/debug_ervices/debug_service.dart';
import 'package:najwa_brighach/feature/learn/widget/blurred_video_player.dart';
import 'package:najwa_brighach/feature/questions_flow/quiz_audio_player.dart';

enum DocumentType { audio, video, image, unknown }

class DocumentTypeWidget extends StatefulWidget {
  const DocumentTypeWidget({
    super.key,
    required this.documentUrl,
    required this.questionTitle,
    required this.questionType,
  });

  final String? documentUrl;
  final String questionTitle;
  final String questionType;

  @override
  State<DocumentTypeWidget> createState() => _DocumentTypeWidgetState();
}

class _DocumentTypeWidgetState extends State<DocumentTypeWidget> {
  final ValueNotifier<DocumentType?> _docTypeNotifier = ValueNotifier(null);

  @override
  void initState() {
    super.initState();
    if (widget.documentUrl != null && widget.documentUrl!.isNotEmpty) {
      checkMimeType(widget.documentUrl!);
    } else {
      _docTypeNotifier.value = null;
    }
  }

  @override
  void dispose() {
    _docTypeNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<DocumentType?>(
      valueListenable: _docTypeNotifier,
      builder: (context, docType, child) {
        if (docType == null) return SizedBox.shrink();

        switch (docType) {
          case DocumentType.video:
            DebugServices().logInfo("Video Link: ${widget.documentUrl}");
            return BlurredVideoPlayer(
              videoUrl: widget.documentUrl!,
              questionId: widget.questionTitle,
            );

          case DocumentType.audio:
            return QuizAudioPlayer(document: widget.documentUrl);

          case DocumentType.image:
            return Container(
              width: double.maxFinite,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    spreadRadius: 0.05,
                    blurRadius: 10,
                    color: Colors.black.withValues(alpha: 0.2),
                    offset: const Offset(0, 0),
                  ),
                ],
              ),
              alignment: Alignment.centerRight,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    height: MediaQuery.sizeOf(context).width / 2.2,
                    width: double.maxFinite,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      image: DecorationImage(
                        image: NetworkImage(widget.documentUrl!),
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                ],
              ),
            );

          case DocumentType.unknown:
          default:
            return SizedBox.shrink();
        }
      },
    );
  }

  Future<void> checkMimeType(String url) async {
    try {
      final response = await http.head(Uri.parse(url));
      final mime = response.headers['content-type'];

      if (mime != null) {
        if (mime.startsWith('video')) {
          _docTypeNotifier.value = DocumentType.video;
        } else if (mime.startsWith('audio')) {
          _docTypeNotifier.value = DocumentType.audio;
        } else if (mime.startsWith('image')) {
          _docTypeNotifier.value = DocumentType.image;
        } else {
          _docTypeNotifier.value = DocumentType.unknown;
        }
      } else {
        _docTypeNotifier.value = DocumentType.unknown;
      }
    } catch (e) {
      _docTypeNotifier.value = DocumentType.unknown;
      DebugServices().logInfo("Error checking MIME type: $e");
    }
  }
}
