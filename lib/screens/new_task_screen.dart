import 'package:material_ui/material_ui.dart';

import '../models/task.dart';
import '../widgets/patterned_background.dart';

/// New Task screen. Returns the new [Task] to Home with Navigator.pop when
/// Done is tapped. The back arrow pops with no result, so nothing is added.
class NewTaskScreen extends StatefulWidget {
  const NewTaskScreen({super.key});

  @override
  State<NewTaskScreen> createState() => _NewTaskScreenState();
}

class _NewTaskScreenState extends State<NewTaskScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  DateTime _deadline = DateUtils.dateOnly(DateTime.now());
  TaskColor _color = taskColors.first;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickDeadline() async {
    final today = DateUtils.dateOnly(DateTime.now());
    final picked = await showDatePicker(
      context: context,
      initialDate: _deadline,
      firstDate: today,
      lastDate: DateTime(today.year + 5),
      helpText: 'Pick a deadline',
    );
    if (picked != null) {
      setState(() => _deadline = picked);
    }
  }

  void _done() {
    // The validator shows "Please enter a title" under the field when the
    // title is empty; in that case we stay here and add nothing.
    if (!_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(content: Text('The task needs a title.')),
        );
      return;
    }

    final task = Task(
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      deadline: _deadline,
      color: _color.color,
    );
    Navigator.pop(context, task);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final deadlineText = MaterialLocalizations.of(
      context,
    ).formatFullDate(_deadline);

    return Scaffold(
      // The AppBar adds a back arrow automatically; it pops with no task.
      appBar: AppBar(title: const Text('New Task')),
      body: PatternedBackground(
        // SingleChildScrollView lets the form scroll, so no field is cut
        // off when the keyboard is open.
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _titleController,
                  textCapitalization: TextCapitalization.sentences,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'Title',
                    prefixIcon: Icon(Icons.title),
                  ),
                  validator: (value) => (value == null || value.trim().isEmpty)
                      ? 'Please enter a title'
                      : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _descriptionController,
                  textCapitalization: TextCapitalization.sentences,
                  keyboardType: TextInputType.multiline,
                  minLines: 4,
                  maxLines: 8,
                  decoration: const InputDecoration(
                    labelText: 'Description',
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: 24),
                Text('Deadline', style: theme.textTheme.titleMedium),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: _pickDeadline,
                  icon: const Icon(Icons.calendar_month),
                  label: Text(deadlineText),
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.white,
                    minimumSize: const Size.fromHeight(52),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text('Colour', style: theme.textTheme.titleMedium),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final option in taskColors)
                      ChoiceChip(
                        label: Text(option.name),
                        avatar: CircleAvatar(backgroundColor: option.color),
                        selected: option == _color,
                        onSelected: (_) => setState(() => _color = option),
                      ),
                  ],
                ),
                const SizedBox(height: 32),
                ElevatedButton.icon(
                  onPressed: _done,
                  icon: const Icon(Icons.check),
                  label: const Text('Done'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
