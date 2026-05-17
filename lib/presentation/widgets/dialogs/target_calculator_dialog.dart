import 'package:flutter/material.dart';
import 'package:calc_bro/theme/app_theme.dart';

class TargetCalculatorDialog extends StatefulWidget {
  final double currentCgpa;
  final double totalCredits;
  final double Function({
    required double targetCgpa,
    required double nextSemesterCredits,
  }) onCalculateRequired;

  const TargetCalculatorDialog({
    super.key,
    required this.currentCgpa,
    required this.totalCredits,
    required this.onCalculateRequired,
  });

  @override
  State<TargetCalculatorDialog> createState() =>
      _TargetCalculatorDialogState();
}

class _TargetCalculatorDialogState extends State<TargetCalculatorDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _targetCgpaController;
  double _nextCredits = 15.0;
  double? _requiredGpa;

  final List<double> _creditOptions = [12.0, 15.0, 16.0, 18.0, 20.0, 21.0, 24.0];

  @override
  void initState() {
    super.initState();
    _targetCgpaController = TextEditingController();
  }

  @override
  void dispose() {
    _targetCgpaController.dispose();
    super.dispose();
  }

  void _calculate() {
    if (_formKey.currentState!.validate()) {
      final targetCgpa = double.parse(_targetCgpaController.text);
      final required = widget.onCalculateRequired(
        targetCgpa: targetCgpa,
        nextSemesterCredits: _nextCredits,
      );
      setState(() => _requiredGpa = required);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.surface,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: AppColors.glassBorder, width: 0.5),
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    const Text(
                      'Target Calculator',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceHigh,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.close,
                            size: 18, color: AppColors.textSecondary),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                const Text(
                  'Plan your next semester',
                  style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.glassMedium,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: AppColors.glassBorder,
                      width: 0.5,
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Current CGPA',
                              style: TextStyle(
                                fontSize: 11,
                                color: AppColors.textTertiary,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              widget.currentCgpa.toStringAsFixed(2),
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 1,
                        height: 36,
                        color: AppColors.glassBorder,
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            const Text(
                              'Total Credits',
                              style: TextStyle(
                                fontSize: 11,
                                color: AppColors.textTertiary,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              widget.totalCredits.toStringAsFixed(1),
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: _targetCgpaController,
                  style: const TextStyle(color: Colors.white),
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                    labelText: 'Target CGPA',
                    hintText: 'e.g., 3.50',
                    prefixIcon: Icon(Icons.gps_fixed_outlined,
                        color: AppColors.textTertiary),
                    suffixText: '/ 4.00',
                    suffixStyle: TextStyle(
                      color: AppColors.textTertiary,
                      fontSize: 12,
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Enter target CGPA';
                    }
                    final cgpa = double.tryParse(value);
                    if (cgpa == null || cgpa < 0 || cgpa > 4.0) {
                      return 'Enter CGPA between 0.00 and 4.00';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),
                DropdownButtonFormField<double>(
                  initialValue: _nextCredits,
                  style: const TextStyle(color: Colors.white),
                  dropdownColor: AppColors.surfaceElevated,
                  decoration: const InputDecoration(
                    labelText: 'Next Semester Credits',
                    prefixIcon: Icon(Icons.credit_card_outlined,
                        color: AppColors.textTertiary),
                  ),
                  items: _creditOptions.map((credit) {
                    return DropdownMenuItem(
                      value: credit,
                      child: Text(
                        '${credit.toInt()} credits',
                        style: const TextStyle(color: Colors.white),
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) setState(() => _nextCredits = value);
                  },
                ),
                const SizedBox(height: 20),
                GestureDetector(
                  onTap: _calculate,
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Center(
                      child: Text(
                        'Calculate Required GPA',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                ),
                if (_requiredGpa != null) ...[
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0xFF1A1A2E),
                          Color(0xFF0F3460),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: AppColors.glassBorder,
                        width: 0.5,
                      ),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          'Required Semester GPA',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _requiredGpa!.clamp(0.0, 4.0).toStringAsFixed(2),
                          style: TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.w700,
                            color: AppColors.gradeColor(_requiredGpa!.clamp(0.0, 4.0)),
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.only(top: 8),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            _requiredGpa! > 4.0
                                ? 'Beyond A+'
                                : _getGradeLabel(_requiredGpa!),
                            style: const TextStyle(
                              color: Colors.white70,
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                        ),
                        if (_requiredGpa! > 4.0) ...[
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: AppColors.destructive.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color:
                                    AppColors.destructive.withValues(alpha: 0.2),
                                width: 0.5,
                              ),
                            ),
                            child: const Row(
                              children: [
                                Icon(Icons.warning_amber_outlined,
                                    color: AppColors.destructive, size: 16),
                                SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    'Target not achievable with these credits.',
                                    style: TextStyle(
                                      color: AppColors.destructive,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _getGradeLabel(double gpa) {
    if (gpa >= 4.00) return 'A+';
    if (gpa >= 3.75) return 'A';
    if (gpa >= 3.50) return 'A-';
    if (gpa >= 3.25) return 'B+';
    if (gpa >= 3.00) return 'B';
    if (gpa >= 2.75) return 'B-';
    if (gpa >= 2.50) return 'C+';
    if (gpa >= 2.25) return 'C';
    if (gpa >= 2.00) return 'D';
    return 'F';
  }
}
