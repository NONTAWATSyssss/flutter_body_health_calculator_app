import 'package:material_ui/material_ui.dart';

import 'bmi_ui.dart'
    show CalculatorForm, MeasurementField, positiveMeasurement, showInputError;

class BmrUi extends StatefulWidget {
  const BmrUi({super.key});

  @override
  State<BmrUi> createState() => _BmrUiState();
}

enum _Gender { male, female }

class _BmrUiState extends State<BmrUi> {
  final _weight = TextEditingController();
  final _height = TextEditingController();
  final _age = TextEditingController();
  _Gender _gender = _Gender.male;
  double? _bmr;

  @override
  void dispose() {
    _weight.dispose();
    _height.dispose();
    _age.dispose();
    super.dispose();
  }

  void _calculate() {
    if ([_weight, _height, _age].any((field) => field.text.trim().isEmpty)) {
      showInputError(context, 'กรุณากรอกข้อมูลให้ครบถ้วน');
      return;
    }
    final weight = positiveMeasurement(_weight.text);
    final height = positiveMeasurement(_height.text);
    final age = int.tryParse(_age.text.trim(), radix: 10);
    if (weight == null || height == null || age == null || age <= 0) {
      showInputError(context,
          'น้ำหนักและส่วนสูงต้องมากกว่า 0 และอายุต้องเป็นจำนวนเต็มบวก');
      return;
    }
    // สูตร Harris–Benedict ฉบับปรับปรุง ใช้น้ำหนัก (กก.) ส่วนสูง (ซม.) และอายุ (ปี)
    final bmr = _gender == _Gender.male
        ? 88.362 + 13.397 * weight + 4.799 * height - 5.677 * age
        : 447.593 + 9.247 * weight + 3.098 * height - 4.330 * age;
    if (!bmr.isFinite) {
      showInputError(context, 'กรุณาตรวจสอบข้อมูลที่กรอก');
      return;
    }
    setState(() => _bmr = bmr);
  }

  @override
  Widget build(BuildContext context) {
    return CalculatorForm(
      title: 'พลังงานพื้นฐาน',
      image: 'assets/images/bmr.png',
      metric: 'BMR',
      value: _bmr?.toStringAsFixed(2) ?? '—',
      caption:
          _bmr == null ? 'กรอกข้อมูลเพื่อดูพลังงานต่อวัน' : 'กิโลแคลอรี / วัน',
      fields: [
        Text('เพศที่ใช้คำนวณ', style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 8),
        SegmentedButton<_Gender>(
          segments: const [
            ButtonSegment(value: _Gender.male, label: Text('ชาย')),
            ButtonSegment(value: _Gender.female, label: Text('หญิง')),
          ],
          selected: {_gender},
          onSelectionChanged: (selection) =>
              setState(() => _gender = selection.single),
        ),
        const SizedBox(height: 20),
        MeasurementField(
            label: 'น้ำหนัก',
            unit: 'กก.',
            hint: 'เช่น 70',
            controller: _weight),
        MeasurementField(
            label: 'ส่วนสูง',
            unit: 'ซม.',
            hint: 'เช่น 175',
            controller: _height),
        MeasurementField(
            label: 'อายุ',
            unit: 'ปี',
            hint: 'เช่น 30',
            controller: _age,
            decimal: false),
      ],
      onCalculate: _calculate,
      onClear: () {
        _weight.clear();
        _height.clear();
        _age.clear();
        setState(() {
          _bmr = null;
          _gender = _Gender.male;
        });
      },
    );
  }
}
