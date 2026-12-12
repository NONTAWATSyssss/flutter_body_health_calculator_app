import 'package:material_ui/material_ui.dart';

class BmiUi extends StatefulWidget {
  const BmiUi({super.key});

  @override
  State<BmiUi> createState() => _BmiUiState();
}

class _BmiUiState extends State<BmiUi> {
  final _weight = TextEditingController();
  final _height = TextEditingController();
  double? _bmi;

  @override
  void dispose() {
    _weight.dispose();
    _height.dispose();
    super.dispose();
  }

  void _calculate() {
    if (_weight.text.trim().isEmpty || _height.text.trim().isEmpty) {
      showInputError(context, 'กรุณากรอกข้อมูลให้ครบถ้วน');
      return;
    }
    final weight = positiveMeasurement(_weight.text);
    final height = positiveMeasurement(_height.text);
    if (weight == null || height == null) {
      showInputError(
          context, 'กรุณากรอกน้ำหนักและส่วนสูงเป็นตัวเลขที่มากกว่า 0');
      return;
    }
    // สูตร BMI ใช้ส่วนสูงเป็นเมตร แต่ช่องกรอกรับค่าเป็นเซนติเมตร
    final meters = height / 100;
    final bmi = weight / (meters * meters);
    if (!bmi.isFinite || bmi <= 0) {
      showInputError(context, 'กรุณาตรวจสอบน้ำหนักและส่วนสูง');
      return;
    }
    setState(() => _bmi = bmi);
  }

  String _interpret(double? bmi) {
    if (bmi == null) return 'กรอกน้ำหนักและส่วนสูงเพื่อดูผล';
    if (bmi < 18.5) return 'น้ำหนักต่ำกว่าเกณฑ์';
    if (bmi <= 22.9) return 'น้ำหนักสมส่วน';
    if (bmi <= 24.9) return 'น้ำหนักเกิน';
    if (bmi <= 29.9) return 'โรคอ้วนระดับ 1';
    return 'โรคอ้วนระดับ 2';
  }

  @override
  Widget build(BuildContext context) {
    return CalculatorForm(
      title: 'ดัชนีมวลกาย',
      image: 'assets/images/bmi.png',
      metric: 'BMI',
      value: _bmi?.toStringAsFixed(2) ?? '—',
      caption: _interpret(_bmi),
      fields: [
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
      ],
      onCalculate: _calculate,
      onClear: () {
        _weight.clear();
        _height.clear();
        setState(() => _bmi = null);
      },
    );
  }
}

class CalculatorForm extends StatelessWidget {
  const CalculatorForm({
    super.key,
    required this.title,
    required this.image,
    required this.fields,
    required this.metric,
    required this.value,
    required this.caption,
    required this.onCalculate,
    required this.onClear,
  });

  final String title, image, metric, value, caption;
  final List<Widget> fields;
  final VoidCallback onCalculate, onClear;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final subtitle = metric == 'BMI'
        ? 'ประเมินน้ำหนักเทียบกับส่วนสูง'
        : 'ประเมินพลังงานที่ร่างกายใช้ขณะพักต่อวัน';
    final form = Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: theme.dividerColor)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        ...fields,
        ElevatedButton.icon(
            onPressed: onCalculate,
            icon: const Icon(Icons.calculate_outlined, size: 20),
            label: Text('คำนวณ $metric')),
        const SizedBox(height: 8),
        OutlinedButton.icon(
            onPressed: onClear,
            icon: const Icon(Icons.restart_alt_rounded, size: 18),
            label: const Text('ล้างข้อมูล')),
      ]),
    );
    final result = Semantics(
        liveRegion: true,
        child: Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
              color: const Color(0xffe5efe6),
              borderRadius: BorderRadius.circular(22)),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              const Icon(Icons.insights_rounded, color: Color(0xff355b45)),
              const SizedBox(width: 8),
              Expanded(
                  child: Text('ผลการคำนวณ $metric',
                      style: theme.textTheme.titleMedium?.copyWith(
                          color: const Color(0xff355b45),
                          fontWeight: FontWeight.w600))),
            ]),
            const SizedBox(height: 18),
            Text(value,
                style: theme.textTheme.displayMedium?.copyWith(
                    color: const Color(0xff254633),
                    fontWeight: FontWeight.w600,
                    height: 1.15)),
            const SizedBox(height: 10),
            Text(caption,
                style: theme.textTheme.bodyMedium
                    ?.copyWith(color: const Color(0xff355b45))),
          ]),
        ));
    return ListView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
      children: [
        Center(
            child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Row(children: [
              Container(
                  width: 64,
                  height: 64,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                      color: colors.primaryContainer,
                      borderRadius: BorderRadius.circular(18)),
                  child: Image.asset(image, excludeFromSemantics: true)),
              const SizedBox(width: 16),
              Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    Text(title,
                        style: theme.textTheme.headlineSmall
                            ?.copyWith(fontWeight: FontWeight.w600)),
                    Text(subtitle,
                        style: theme.textTheme.bodyMedium
                            ?.copyWith(color: colors.onSurfaceVariant)),
                  ])),
            ]),
            const SizedBox(height: 22),
            LayoutBuilder(builder: (context, bounds) {
              if (bounds.maxWidth >= 700) {
                return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 3, child: form),
                      const SizedBox(width: 20),
                      Expanded(flex: 2, child: result),
                    ]);
              }
              return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [form, const SizedBox(height: 16), result]);
            }),
          ]),
        )),
      ],
    );
  }
}

class MeasurementField extends StatelessWidget {
  const MeasurementField(
      {super.key,
      required this.label,
      required this.unit,
      required this.hint,
      required this.controller,
      this.decimal = true});
  final String label, unit, hint;
  final TextEditingController controller;
  final bool decimal;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.numberWithOptions(decimal: decimal),
        decoration: InputDecoration(
            labelText: label,
            hintText: hint,
            suffixText: unit,
            floatingLabelBehavior: FloatingLabelBehavior.always),
      ),
    );
  }
}

double? positiveMeasurement(String input) {
  final value = double.tryParse(input.trim());
  return value != null && value.isFinite && value > 0 ? value : null;
}

void showInputError(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 2)));
}
