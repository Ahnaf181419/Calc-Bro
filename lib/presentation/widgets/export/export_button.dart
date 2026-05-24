import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:calc_bro/theme/app_theme.dart';

// Button that generates a PDF via the provided async callback,
// then opens the native share sheet with share_plus. Shows a
// loading spinner during generation.
class ExportButton extends StatefulWidget {
  final Future<String> Function() onGenerate;
  final String label;

  const ExportButton({
    super.key,
    required this.onGenerate,
    required this.label,
  });

  @override
  State<ExportButton> createState() => _ExportButtonState();
}

class _ExportButtonState extends State<ExportButton> {
  bool _isGenerating = false;

  Future<void> _handleGenerate() async {
    setState(() => _isGenerating = true);
    try {
      final path = await widget.onGenerate();
      if (!mounted) return;
      await Share.shareXFiles(
        [XFile(path)],
        subject: widget.label,
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to generate PDF: $e'),
          backgroundColor: AppColors.destructive,
        ),
      );
    } finally {
      if (mounted) setState(() => _isGenerating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: _isGenerating ? null : _handleGenerate,
        icon: _isGenerating
            ? const SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.black,
                ),
              )
            : const Icon(Icons.picture_as_pdf_outlined, size: 18),
        label: Text(
          _isGenerating ? 'Generating...' : 'Generate PDF',
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
        ),
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        ),
      ),
    );
  }
}
