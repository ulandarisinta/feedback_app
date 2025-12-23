import 'package:flutter/material.dart';

void main() {
  runApp(FormFeedbackApp());
}

class FormFeedbackApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Form Feedback App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: FeedbackFormPage(),
    );
  }
}

class FeedbackFormPage extends StatefulWidget {
  @override
  _FeedbackFormPageState createState() => _FeedbackFormPageState();
}

class _FeedbackFormPageState extends State<FeedbackFormPage> {
  final _formKey = GlobalKey<FormState>();
  String _nama = '';
  String _komentar = '';
  int _rating = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Formulir Feedback')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                decoration: InputDecoration(labelText: 'Nama'),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Nama harus diisi' : null,
                onSaved: (value) => _nama = value!,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Komentar'),
                validator: (value) => value == null || value.isEmpty
                    ? 'Komentar harus diisi'
                    : null,
                onSaved: (value) => _komentar = value!,
              ),
              const SizedBox(height: 16),
              Text('Rating (1–5):'),
              DropdownButtonFormField<int>(
                value: _rating,
                items: List.generate(
                  5,
                  (index) => DropdownMenuItem(
                    value: index + 1,
                    child: Text('${index + 1}'),
                  ),
                ),
                onChanged: (value) {
                  setState(() {
                    _rating = value!;
                  });
                },
              ),
              const SizedBox(height: 20),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      _formKey.currentState!.save();
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => FeedbackResultPage(
                            nama: _nama,
                            komentar: _komentar,
                            rating: _rating,
                          ),
                        ),
                      );
                    }
                  },
                  child: Text('Kirim'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class FeedbackResultPage extends StatelessWidget {
  final String nama;
  final String komentar;
  final int rating;

  FeedbackResultPage({
    required this.nama,
    required this.komentar,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Hasil Feedback')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Nama: $nama', style: TextStyle(fontSize: 18)),
            SizedBox(height: 10),
            Text('Komentar: $komentar', style: TextStyle(fontSize: 18)),
            SizedBox(height: 10),
            Text('Rating: $rating', style: TextStyle(fontSize: 18)),
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text('Kembali'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
