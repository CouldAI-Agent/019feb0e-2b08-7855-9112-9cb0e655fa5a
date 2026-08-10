import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MBA Interim Report',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const ReportScreen(),
      },
    );
  }
}

class ReportScreen extends StatelessWidget {
  const ReportScreen({super.key});

  Future<Uint8List> _generatePdf(PdfPageFormat format) async {
    final pdf = pw.Document(version: PdfVersion.pdf_1_5, compress: true);
    
    // Using default font
    
    pdf.addPage(
      pw.MultiPage(
        pageFormat: format,
        build: (context) {
          return [
            pw.Header(
              level: 0,
              child: pw.Center(
                child: pw.Text(
                  'MBA Interim Report',
                  style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold),
                ),
              ),
            ),
            pw.Center(
              child: pw.Text(
                'Human Resources and Finance Specialization',
                style: pw.TextStyle(fontSize: 18),
              ),
            ),
            pw.SizedBox(height: 30),
            
            // Student Info
            pw.Container(
              padding: const pw.EdgeInsets.all(10),
              decoration: pw.BoxDecoration(
                border: pw.Border.all(color: PdfColors.grey),
                borderRadius: const pw.BorderRadius.all(pw.Radius.circular(5)),
              ),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text('Student Name: John Doe', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                  pw.Text('Enrollment No: MBA-2024-HRF-042'),
                  pw.Text('Date: August 2026'),
                ],
              ),
            ),
            
            pw.SizedBox(height: 30),
            
            pw.Header(level: 1, text: '1. Executive Summary'),
            pw.Paragraph(
              text: 'This interim report outlines the progress made during the MBA program focusing on Human Resources and Finance. It highlights key learnings from organizational behavior, talent acquisition, corporate finance, and investment analysis. The report serves as a bridge between theoretical frameworks and practical applications observed during the mid-term internship.',
            ),
            
            pw.Header(level: 1, text: '2. Human Resources Overview'),
            pw.Paragraph(
              text: 'In the HR domain, the focus has been on strategic human resource management. Key projects included analyzing employee retention strategies and the impact of performance appraisal systems on motivation. An ongoing study involves assessing diversity and inclusion metrics within corporate settings.',
            ),
            pw.Bullet(text: 'Talent Acquisition & Retention Analysis'),
            pw.Bullet(text: 'Performance Management Systems'),
            pw.Bullet(text: 'Organizational Development Interventions'),
            
            pw.SizedBox(height: 20),
            
            pw.Header(level: 1, text: '3. Financial Analysis'),
            pw.Paragraph(
              text: 'The finance specialization covered advanced topics in corporate finance, portfolio management, and financial modeling. Practical assignments involved analyzing the financial statements of publicly traded companies, calculating weighted average cost of capital (WACC), and forecasting future cash flows.',
            ),
            pw.Bullet(text: 'Corporate Valuation and WACC Analysis'),
            pw.Bullet(text: 'Portfolio Risk Assessment'),
            pw.Bullet(text: 'Financial Statement Modeling'),
            
            pw.SizedBox(height: 20),
            
            pw.Header(level: 1, text: '4. HR & Finance Integration'),
            pw.Paragraph(
              text: 'A critical aspect of this dual specialization is understanding the intersection of HR and Finance. This includes HR metrics that impact the bottom line, such as cost-per-hire, turnover costs, and the ROI of training programs. Financial justification for HR initiatives remains a core focus of upcoming research.',
            ),
            
            pw.SizedBox(height: 20),
            
            pw.Header(level: 1, text: '5. Future Objectives'),
            pw.Paragraph(
              text: 'The final phase of the program will culminate in a comprehensive dissertation combining both fields. The goal is to develop a predictive model that correlates employee engagement scores with long-term financial performance metrics in the tech sector.',
            ),
          ];
        },
      ),
    );

    return pdf.save();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MBA Interim Report Viewer'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: PdfPreview(
        build: (format) => _generatePdf(format),
        canChangeOrientation: false,
        canChangePageFormat: false,
        allowPrinting: true,
        allowSharing: true,
      ),
    );
  }
}
