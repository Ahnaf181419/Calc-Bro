import 'dart:io';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import 'package:intl/intl.dart';
import 'package:calc_bro/data/models/semester.dart';
import 'package:calc_bro/data/models/exam.dart';
import 'package:calc_bro/data/models/exam_type.dart';

// Generates PDF reports for CGPA transcripts, exam schedules, tasks, and study stats.
// Uses the 'pdf' and 'printing' packages to create A4-formatted documents.
class ExportService {
  // Color constants for PDF styling (blue-based professional theme).
  static const PdfColor _primary = PdfColors.blue800;
  static const PdfColor _headerBg = PdfColors.blue700;
  static const PdfColor _textDark = PdfColors.grey900;
  static const PdfColor _textMedium = PdfColors.grey700;
  static const PdfColor _textLight = PdfColors.grey500;
  static const PdfColor _borderColor = PdfColors.grey300;
  static const PdfColor _rowEven = PdfColors.grey100;
  static const double _margin = 32;
  static const double _cellPadding = 6;

  // ┌─ Report Generators ──────────────────────────────────

  // Generates a PDF transcript showing each semester's courses, GPA, and final CGPA.
  Future<String> generateCgpaTranscript(
    List<Semester> semesters,
    Map<String, double> gradingScale,
    String profileName,
  ) async {
    final pdf = _createDocument();
    pdf.addPage(
      pw.MultiPage(
        margin: pw.EdgeInsets.all(_margin),
        pageFormat: PdfPageFormat.a4,
        header: (context) => _buildPageHeader(profileName, 'Academic Transcript'),
        footer: (context) => _buildFooter(context),
        build: (context) => [
          if (semesters.isEmpty)
            _buildEmptyState('No semester data available.')
          else ...[
            for (int i = 0; i < semesters.length; i++) ...[
              _buildSemesterTable(semesters[i], gradingScale, i + 1),
              pw.SizedBox(height: 16),
            ],
            pw.Divider(color: _borderColor, thickness: 1),
            pw.SizedBox(height: 8),
            _buildCgpaSummary(semesters, gradingScale),
          ],
        ],
      ),
    );
    return _savePdf(pdf, 'CGPA_Transcript');
  }

  // Generates a PDF of all exams sorted by date, with type and countdown status.
  Future<String> generateExamSchedule(
    List<Exam> exams,
    List<ExamType> examTypes,
  ) async {
    final pdf = _createDocument();
    final sorted = List<Exam>.from(exams)
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));

    pdf.addPage(
      pw.MultiPage(
        margin: pw.EdgeInsets.all(_margin),
        pageFormat: PdfPageFormat.a4,
        header: (context) => _buildPageHeader('StudyBro', 'Exam Schedule'),
        footer: (context) => _buildFooter(context),
        build: (context) => [
          if (sorted.isEmpty)
            _buildEmptyState('No exam data available.')
          else
            _buildExamTable(sorted, examTypes),
        ],
      ),
    );
    return _savePdf(pdf, 'Exam_Schedule');
  }

  // Generates a PDF task report with summary stats and a full task table.
  Future<String> generateTaskReport(List<Map<String, dynamic>> tasks) async {
    final pdf = _createDocument();
    pdf.addPage(
      pw.MultiPage(
        margin: pw.EdgeInsets.all(_margin),
        pageFormat: PdfPageFormat.a4,
        header: (context) => _buildPageHeader('StudyBro', 'Task Report'),
        footer: (context) => _buildFooter(context),
        build: (context) => [
          if (tasks.isEmpty)
            _buildEmptyState('No task data available.')
          else ...[
            _buildTaskSummary(tasks),
            pw.SizedBox(height: 20),
            _buildTaskTable(tasks),
          ],
        ],
      ),
    );
    return _savePdf(pdf, 'Task_Report');
  }

  // Generates a PDF study statistics report with total hours, streak, and breakdowns.
  Future<String> generateStudyReport(
    List<Map<String, dynamic>> sessions,
    int streak,
    Map<String, dynamic> settings,
  ) async {
    final pdf = _createDocument();
    pdf.addPage(
      pw.MultiPage(
        margin: pw.EdgeInsets.all(_margin),
        pageFormat: PdfPageFormat.a4,
        header: (context) => _buildPageHeader('StudyBro', 'Study Statistics'),
        footer: (context) => _buildFooter(context),
        build: (context) => [
          if (sessions.isEmpty)
            _buildEmptyState('No study data available.')
          else ...[
            _buildStudySummary(sessions, streak),
            pw.SizedBox(height: 20),
            _buildWeeklyBreakdown(sessions),
            pw.SizedBox(height: 20),
            _buildCourseBreakdown(sessions),
          ],
        ],
      ),
    );
    return _savePdf(pdf, 'Study_Statistics');
  }

  // Combines all reports (transcript, exams, tasks, study) into a single PDF.
  Future<String> generateFullReport({
    required List<Semester> semesters,
    required Map<String, double> gradingScale,
    required String profileName,
    required List<Exam> exams,
    required List<ExamType> examTypes,
    required List<Map<String, dynamic>> tasks,
    required List<Map<String, dynamic>> studySessions,
    required int streak,
    required Map<String, dynamic> studySettings,
  }) async {
    final pdf = _createDocument();

    final sections = <pw.Widget>[];

    sections.add(pw.Text(
      'Academic Transcript',
      style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold, color: _primary),
    ));
    sections.add(pw.SizedBox(height: 12));
    if (semesters.isEmpty) {
      sections.add(_buildEmptyState('No semester data available.'));
    } else {
      for (int i = 0; i < semesters.length; i++) {
        sections.add(_buildSemesterTable(semesters[i], gradingScale, i + 1));
        sections.add(pw.SizedBox(height: 16));
      }
      sections.add(pw.Divider(color: _borderColor, thickness: 1));
      sections.add(pw.SizedBox(height: 8));
      sections.add(_buildCgpaSummary(semesters, gradingScale));
    }

    sections.add(pw.SizedBox(height: 24));
    sections.add(pw.Divider(color: _borderColor, thickness: 1));
    sections.add(pw.SizedBox(height: 16));
    sections.add(pw.Text(
      'Exam Schedule',
      style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold, color: _primary),
    ));
    sections.add(pw.SizedBox(height: 12));
    if (exams.isEmpty) {
      sections.add(_buildEmptyState('No exam data available.'));
    } else {
      sections.add(_buildExamTable(exams, examTypes));
    }

    if (tasks.isNotEmpty) {
      sections.add(pw.SizedBox(height: 24));
      sections.add(pw.Divider(color: _borderColor, thickness: 1));
      sections.add(pw.SizedBox(height: 16));
      sections.add(pw.Text(
        'Task Report',
        style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold, color: _primary),
      ));
      sections.add(pw.SizedBox(height: 12));
      sections.add(_buildTaskSummary(tasks));
      sections.add(pw.SizedBox(height: 20));
      sections.add(_buildTaskTable(tasks));
    }

    if (studySessions.isNotEmpty) {
      sections.add(pw.SizedBox(height: 24));
      sections.add(pw.Divider(color: _borderColor, thickness: 1));
      sections.add(pw.SizedBox(height: 16));
      sections.add(pw.Text(
        'Study Statistics',
        style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold, color: _primary),
      ));
      sections.add(pw.SizedBox(height: 12));
      sections.add(_buildStudySummary(studySessions, streak));
      sections.add(pw.SizedBox(height: 20));
      sections.add(_buildWeeklyBreakdown(studySessions));
      sections.add(pw.SizedBox(height: 20));
      sections.add(_buildCourseBreakdown(studySessions));
    }

    pdf.addPage(
      pw.MultiPage(
        margin: pw.EdgeInsets.all(_margin),
        pageFormat: PdfPageFormat.a4,
        header: (context) => _buildPageHeader(profileName, 'Full Academic Report'),
        footer: (context) => _buildFooter(context),
        build: (context) => sections,
      ),
    );
    return _savePdf(pdf, 'Full_Academic_Report');
  }

  // ┌─ PDF Building Helpers ───────────────────────────────

  pw.Document _createDocument() {
    return pw.Document(
      theme: pw.ThemeData.withFont(
        base: pw.Font.helvetica(),
        bold: pw.Font.helveticaBold(),
        italic: pw.Font.helveticaOblique(),
        boldItalic: pw.Font.helveticaBoldOblique(),
      ),
    );
  }

  pw.Widget _buildPageHeader(String title, String subtitle) {
    return pw.Container(
      margin: pw.EdgeInsets.only(bottom: 16),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            title,
            style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold, color: _primary),
          ),
          pw.SizedBox(height: 2),
          pw.Text(
            subtitle,
            style: pw.TextStyle(fontSize: 12, color: _textLight),
          ),
          pw.Divider(color: _borderColor, thickness: 1),
        ],
      ),
    );
  }

  pw.Widget _buildFooter(pw.Context context) {
    return pw.Container(
      alignment: pw.Alignment.centerRight,
      margin: pw.EdgeInsets.only(top: 12),
      child: pw.Text(
        'Generated on ${DateFormat.yMMMd().format(DateTime.now())}  |  Page ${context.pageNumber}',
        style: pw.TextStyle(fontSize: 8, color: _textLight),
      ),
    );
  }

  pw.Widget _buildEmptyState(String message) {
    return pw.Container(
      padding: pw.EdgeInsets.all(32),
      alignment: pw.Alignment.center,
      child: pw.Text(
        message,
        style: pw.TextStyle(fontSize: 14, color: _textMedium),
        textAlign: pw.TextAlign.center,
      ),
    );
  }

  pw.Widget _buildSemesterTable(Semester semester, Map<String, double> gradingScale, int index) {
    final gpa = semester.gpa(gradingScale);
    final credits = semester.totalCredits(gradingScale);

    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Container(
          padding: pw.EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          decoration: pw.BoxDecoration(color: PdfColors.blue50),
          child: pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text(
                'Semester $index: ${semester.name}',
                style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold, color: _primary),
              ),
              pw.Text(
                'GPA: ${gpa.toStringAsFixed(2)}  |  Credits: ${credits.toStringAsFixed(1)}',
                style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold, color: _textDark),
              ),
            ],
          ),
        ),
        pw.SizedBox(height: 4),
        _buildTable(
          headers: ['Course Code', 'Course Name', 'Credits', 'Grade', 'Points'],
          data: semester.courses.map((c) => [
            c.code.isEmpty ? '-' : c.code,
            c.title,
            c.credits.toStringAsFixed(1),
            c.gradeLabel,
            c.effectivePoints(gradingScale).toStringAsFixed(2),
          ]).toList(),
          columnWidths: {
            0: pw.FlexColumnWidth(1.2),
            1: pw.FlexColumnWidth(2.5),
            2: pw.FlexColumnWidth(0.8),
            3: pw.FlexColumnWidth(0.8),
            4: pw.FlexColumnWidth(0.8),
          },
        ),
      ],
    );
  }

  pw.Widget _buildCgpaSummary(List<Semester> semesters, Map<String, double> gradingScale) {
    double totalCredits = 0;
    double totalQp = 0;
    for (final s in semesters) {
      totalCredits += s.totalCredits(gradingScale);
      totalQp += s.totalQualityPoints(gradingScale);
    }
    final cgpa = totalCredits == 0 ? 0.0 : totalQp / totalCredits;

    return pw.Container(
      padding: pw.EdgeInsets.all(12),
      decoration: pw.BoxDecoration(
        color: PdfColors.blue50,
        borderRadius: pw.BorderRadius.circular(4),
        border: pw.Border.all(color: PdfColors.blue200, width: 0.5),
      ),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceAround,
        children: [
          _buildSummaryItem('CGPA', cgpa.toStringAsFixed(2)),
          _buildSummaryItem('Total Credits', totalCredits.toStringAsFixed(1)),
          _buildSummaryItem('Semesters', semesters.length.toString()),
        ],
      ),
    );
  }

  pw.Widget _buildSummaryItem(String label, String value) {
    return pw.Column(
      children: [
        pw.Text(
          value,
          style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold, color: _primary),
        ),
        pw.SizedBox(height: 2),
        pw.Text(
          label,
          style: pw.TextStyle(fontSize: 9, color: _textMedium),
        ),
      ],
    );
  }

  pw.Widget _buildExamTable(List<Exam> exams, List<ExamType> examTypes) {
    return _buildTable(
      headers: ['Date', 'Time', 'Course', 'Type', 'Venue', 'Status'],
      data: exams.map((e) {
        final type = examTypes.where((t) => t.id == e.examTypeId).firstOrNull;
        final daysLeft = e.daysLeft;
        String status;
        if (e.isCompleted) {
          status = 'Completed';
        } else if (daysLeft == 0) {
          status = 'Today';
        } else if (daysLeft > 0) {
          status = '${daysLeft}d left';
        } else {
          status = 'Past';
        }
        return [
          DateFormat.yMMMd().format(e.dateTime),
          e.timeRange,
          '${e.title}${e.courseCode != null ? ' (${e.courseCode})' : ''}',
          type?.name ?? 'Unknown',
          e.venue.isEmpty ? '-' : e.venue,
          status,
        ];
      }).toList(),
      columnWidths: {
        0: pw.FlexColumnWidth(1.2),
        1: pw.FlexColumnWidth(1.0),
        2: pw.FlexColumnWidth(2.0),
        3: pw.FlexColumnWidth(0.8),
        4: pw.FlexColumnWidth(1.0),
        5: pw.FlexColumnWidth(0.8),
      },
    );
  }

  pw.Widget _buildTaskSummary(List<Map<String, dynamic>> tasks) {
    final total = tasks.length;
    final completed = tasks.where((t) => t['status'] == 'completed').length;
    final pending = tasks.where((t) => t['status'] == 'pending').length;
    final overdue = tasks.where((t) => t['status'] == 'overdue').length;
    final rate = total == 0 ? 0.0 : (completed / total * 100);

    return pw.Container(
      padding: pw.EdgeInsets.all(12),
      decoration: pw.BoxDecoration(
        color: PdfColors.green50,
        borderRadius: pw.BorderRadius.circular(4),
        border: pw.Border.all(color: PdfColors.green200, width: 0.5),
      ),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceAround,
        children: [
          _buildSummaryItem('Total', total.toString()),
          _buildSummaryItem('Completed', completed.toString()),
          _buildSummaryItem('Pending', pending.toString()),
          _buildSummaryItem('Overdue', overdue.toString()),
          _buildSummaryItem('Rate', '${rate.toStringAsFixed(0)}%'),
        ],
      ),
    );
  }

  pw.Widget _buildTaskTable(List<Map<String, dynamic>> tasks) {
    return _buildTable(
      headers: ['Task', 'Course', 'Due Date', 'Priority', 'Status'],
      data: tasks.map((t) => <String>[
        (t['title'] ?? 'Untitled') as String,
        (t['course'] ?? '-') as String,
        (t['dueDate'] ?? '-') as String,
        _capitalize((t['priority'] ?? 'normal') as String),
        _capitalize((t['status'] ?? 'pending') as String),
      ]).toList(),
      columnWidths: {
        0: pw.FlexColumnWidth(2.5),
        1: pw.FlexColumnWidth(1.2),
        2: pw.FlexColumnWidth(1.2),
        3: pw.FlexColumnWidth(0.8),
        4: pw.FlexColumnWidth(0.8),
      },
    );
  }

  pw.Widget _buildStudySummary(List<Map<String, dynamic>> sessions, int streak) {
    double totalHours = 0;
    for (final s in sessions) {
      totalHours += (s['durationMinutes'] as num?)?.toDouble() ?? 0;
    }
    totalHours = totalHours / 60;

    return pw.Container(
      padding: pw.EdgeInsets.all(12),
      decoration: pw.BoxDecoration(
        color: PdfColors.purple50,
        borderRadius: pw.BorderRadius.circular(4),
        border: pw.Border.all(color: PdfColors.purple200, width: 0.5),
      ),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceAround,
        children: [
          _buildSummaryItem('Total Hours', totalHours.toStringAsFixed(1)),
          _buildSummaryItem('Sessions', sessions.length.toString()),
          _buildSummaryItem('Streak', '$streak days'),
        ],
      ),
    );
  }

  pw.Widget _buildWeeklyBreakdown(List<Map<String, dynamic>> sessions) {
    final Map<String, double> weeklyData = {};
    for (final s in sessions) {
      final dateStr = s['date'] as String? ?? '';
      weeklyData[dateStr] = (weeklyData[dateStr] ?? 0) + ((s['durationMinutes'] as num?)?.toDouble() ?? 0) / 60;
    }

    final sortedKeys = weeklyData.keys.toList()..sort();

    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          'Weekly Breakdown',
          style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold, color: _textDark),
        ),
        pw.SizedBox(height: 8),
        if (sortedKeys.isEmpty)
          pw.Text('No data available.', style: pw.TextStyle(fontSize: 10, color: _textMedium))
        else
          _buildTable(
            headers: ['Week', 'Hours Studied'],
            data: sortedKeys.map((k) => [
              k,
              weeklyData[k]!.toStringAsFixed(1),
            ]).toList(),
            columnWidths: {
              0: pw.FlexColumnWidth(2),
              1: pw.FlexColumnWidth(1),
            },
          ),
      ],
    );
  }

  pw.Widget _buildCourseBreakdown(List<Map<String, dynamic>> sessions) {
    final Map<String, double> courseData = {};
    for (final s in sessions) {
      final course = s['course'] as String? ?? 'Other';
      courseData[course] = (courseData[course] ?? 0) + ((s['durationMinutes'] as num?)?.toDouble() ?? 0) / 60;
    }

    final sortedEntries = courseData.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          'Course-wise Study Time',
          style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold, color: _textDark),
        ),
        pw.SizedBox(height: 8),
        if (sortedEntries.isEmpty)
          pw.Text('No data available.', style: pw.TextStyle(fontSize: 10, color: _textMedium))
        else
          _buildTable(
            headers: ['Course', 'Hours', '% of Total'],
            data: () {
              final totalHours = courseData.values.fold(0.0, (a, b) => a + b);
              return sortedEntries.map((e) => [
                e.key,
                e.value.toStringAsFixed(1),
                totalHours == 0 ? '0%' : '${(e.value / totalHours * 100).toStringAsFixed(0)}%',
              ]).toList();
            }(),
            columnWidths: {
              0: pw.FlexColumnWidth(2.5),
              1: pw.FlexColumnWidth(1),
              2: pw.FlexColumnWidth(1),
            },
          ),
      ],
    );
  }

  // Shared table builder with header row, alternating row colors, and custom column widths.
  pw.Widget _buildTable({
    required List<String> headers,
    required List<List<String>> data,
    required Map<int, pw.FlexColumnWidth> columnWidths,
  }) {
    return pw.Table(
      border: pw.TableBorder.all(color: _borderColor, width: 0.5),
      columnWidths: columnWidths,
      children: [
        pw.TableRow(
          decoration: pw.BoxDecoration(color: _headerBg),
          children: headers.map((h) => pw.Padding(
            padding: pw.EdgeInsets.all(_cellPadding),
            child: pw.Text(
              h,
              style: pw.TextStyle(
                fontSize: 9,
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.white,
              ),
            ),
          )).toList(),
        ),
        for (int i = 0; i < data.length; i++)
          pw.TableRow(
            decoration: pw.BoxDecoration(color: i.isEven ? _rowEven : PdfColors.white),
            children: data[i].map((cell) => pw.Padding(
              padding: pw.EdgeInsets.all(_cellPadding),
              child: pw.Text(
                cell,
                style: pw.TextStyle(fontSize: 8.5, color: _textDark),
              ),
            )).toList(),
          ),
      ],
    );
  }

  String _capitalize(String input) {
    if (input.isEmpty) return input;
    return input[0].toUpperCase() + input.substring(1);
  }

  // Saves the PDF to a temporary file and returns its path.
  Future<String> _savePdf(pw.Document pdf, String fileName) async {
    final dir = await getTemporaryDirectory();
    final timestamp = DateFormat('yyyyMMdd_HHmmss').format(DateTime.now());
    final file = File('${dir.path}/${fileName}_$timestamp.pdf');
    await file.writeAsBytes(await pdf.save());
    return file.path;
  }
}
