---
id: fl-lists-forms
title: Lists, images, buttons and text input
level: 1
minutes: 12
module: Part 3: Building screens
---
## Lists

Use `ListView.builder` for anything long. It builds only the rows that are on screen, so a list of 10,000 items costs the same as a list of 20.

```dart
import 'package:flutter/material.dart';

class CourseList extends StatelessWidget {
  const CourseList({super.key, required this.titles});

  final List<String> titles;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: titles.length,
      separatorBuilder: (_, _) => const Divider(height: 1),
      itemBuilder: (context, i) => ListTile(
        leading: CircleAvatar(child: Text('${i + 1}')),
        title: Text(titles[i]),
        onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(titles[i]))),
      ),
    );
  }
}
```

## Images

`Image.asset('assets/logo.png')` for files you ship (declare them under `assets:` in `pubspec.yaml`). `Image.network(url)` for the web. For a network image that should be cached, use the `cached_network_image` package.

## Buttons

`ElevatedButton`, `FilledButton`, `OutlinedButton` and `TextButton` cover almost everything. `onPressed: null` shows the button as disabled.

## Text input and forms

```dart
import 'package:flutter/material.dart';

class EmailForm extends StatefulWidget {
  const EmailForm({super.key});

  @override
  State<EmailForm> createState() => _EmailFormState();
}

class _EmailFormState extends State<EmailForm> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(children: [
        TextFormField(
          controller: _email,
          keyboardType: TextInputType.emailAddress,
          decoration: const InputDecoration(labelText: 'Email'),
          validator: (v) => (v == null || !v.contains('@')) ? 'Enter a valid email' : null,
        ),
        const SizedBox(height: 12),
        FilledButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Saved ${_email.text}')));
            }
          },
          child: const Text('Save'),
        ),
      ]),
    );
  }
}
```

A `validator` returns an error string or null. `_formKey.currentState!.validate()` runs every validator in the form at once.

?? Why use ListView.builder for long lists? | It looks nicer | It builds only visible rows* | It sorts items | Building lazily keeps memory and time low.
?? What does a validator return when the input is fine? | true | An empty string | null* | A non-null string is treated as an error message.

Q: How do you build a long list efficiently?
A: Use ListView.builder or a sliver list so rows are built lazily as they scroll in, keep each row widget small and const where possible, give rows stable keys if they can reorder, and size and cache images. Never build hundreds of children in a Column.
T: Lists
