import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/api/api_error_message.dart';
import '../catalogue/place.dart';
import 'collection_model.dart';
import 'discovery.dart';
import 'discovery_status.dart';

class DiscoveryFormScreen extends StatefulWidget {
  const DiscoveryFormScreen({super.key, this.place, this.existing})
    : assert(place != null || existing != null);

  final Place? place;
  final Discovery? existing;

  @override
  State<DiscoveryFormScreen> createState() => _DiscoveryFormScreenState();
}

class _DiscoveryFormScreenState extends State<DiscoveryFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _notes;
  late DiscoveryStatus _status;
  late double _rating;

  DateTime? _plannedDate;
  DateTime? _visitedDate;

  bool _dirty = false;
  bool _allowPop = false;

  bool get _editing => widget.existing != null;

  @override
  void initState() {
    super.initState();

    final existing = widget.existing;

    _notes = TextEditingController(text: existing?.notes ?? '');

    _status = existing == null
        ? DiscoveryStatus.wantToVisit
        : DiscoveryStatus.fromValue(existing.status);

    _rating = existing?.rating ?? 3;

    _plannedDate = existing?.plannedDate;
    _visitedDate = existing?.visitedDate;
  }

  @override
  void dispose() {
    _notes.dispose();
    super.dispose();
  }

  void _markDirty() {
    if (!_dirty) {
      setState(() => _dirty = true);
    }
  }

  Future<void> _pickDate(bool visited) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final first = visited ? DateTime(1900) : today;
    final last = visited ? today : DateTime(today.year + 20);

    final current = visited ? _visitedDate : _plannedDate;

    final initial =
        current == null || current.isBefore(first) || current.isAfter(last)
        ? today
        : current;

    final selected = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: first,
      lastDate: last,
    );

    if (selected == null || !mounted) return;

    setState(() {
      if (visited) {
        _visitedDate = selected;
      } else {
        _plannedDate = selected;
      }
      _dirty = true;
    });
  }

  Future<void> _save() async {
    final model = context.read<CollectionModel>();

    if (model.saving) return;
    if (_formKey.currentState?.validate() != true) return;

    FocusScope.of(context).unfocus();

    final existing = widget.existing;

    final discovery = Discovery(
      id: existing?.id ?? '',
      placeId: existing?.placeId ?? widget.place!.id.toString(),
      userId: existing?.userId ?? 'user01',
      status: _status.value,
      rating: _rating,
      notes: _notes.text.trim(),
      plannedDate: _status == DiscoveryStatus.planning ? _plannedDate : null,
      visitedDate: _status == DiscoveryStatus.visited ? _visitedDate : null,
      createdAt: existing?.createdAt ?? DateTime.now(),
    );

    final saved = await model.save(discovery);

    if (!mounted) return;

    if (saved != null) {
      _finish(saved);
    } else {
      final error = model.error;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            error == null ? 'Could not save discovery' : apiErrorMessage(error),
          ),
        ),
      );
    }
  }

  void _finish([Discovery? result]) {
    setState(() {
      _allowPop = true;
      _dirty = false;
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) Navigator.pop(context, result);
    });
  }

  Future<void> _confirmExit() async {
    if (context.read<CollectionModel>().saving) return;

    final discard = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Discard changes?'),
        content: const Text('Your unsaved changes will be lost.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Keep editing'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Discard'),
          ),
        ],
      ),
    );

    if (discard == true && mounted) _finish();
  }

  @override
  Widget build(BuildContext context) {
    final saving = context.watch<CollectionModel>().saving;

    return PopScope<Discovery>(
      canPop: _allowPop || (!_dirty && !saving),
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && !saving) _confirmExit();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(_editing ? 'Edit discovery' : 'New discovery'),
        ),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: _formKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: _fields(saving),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _fields(bool saving) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          widget.place?.title ?? 'Your discovery',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 24),
        _statusField(saving),
        const SizedBox(height: 20),
        _ratingField(saving),
        if (_status == DiscoveryStatus.planning) _dateField(false, saving),
        if (_status == DiscoveryStatus.visited) _dateField(true, saving),
        const SizedBox(height: 20),
        _notesField(saving),
        const SizedBox(height: 24),
        FilledButton.icon(
          onPressed: saving ? null : _save,
          icon: saving
              ? const SizedBox.square(
                  dimension: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.bookmark_outline),
          label: Text(saving ? 'Saving...' : 'Save discovery'),
        ),
      ],
    );
  }

  Widget _statusField(bool saving) {
    return DropdownButtonFormField<DiscoveryStatus>(
      initialValue: _status,
      decoration: const InputDecoration(labelText: 'Status'),
      items: DiscoveryStatus.values.map((status) {
        return DropdownMenuItem(value: status, child: Text(status.label));
      }).toList(),
      onChanged: saving
          ? null
          : (value) {
              if (value == null) return;
              setState(() {
                _status = value;
                _dirty = true;
              });
            },
    );
  }

  Widget _ratingField(bool saving) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Rating: ${_rating.toStringAsFixed(1)} / 5'),
        Slider(
          min: 1,
          max: 5,
          divisions: 8,
          value: _rating,
          label: _rating.toStringAsFixed(1),
          onChanged: saving
              ? null
              : (value) {
                  setState(() {
                    _rating = value;
                    _dirty = true;
                  });
                },
        ),
      ],
    );
  }

  Widget _dateField(bool visited, bool saving) {
    final date = visited ? _visitedDate : _plannedDate;

    return FormField<DateTime>(
      key: ValueKey('$visited-$date'),
      initialValue: date,
      validator: (value) {
        if (value == null) return 'Please select a date';
        return null;
      },
      builder: (field) {
        return InkWell(
          onTap: saving ? null : () => _pickDate(visited),
          child: InputDecorator(
            decoration: InputDecoration(
              labelText: visited ? 'Visited date' : 'Planned date',
              errorText: field.errorText,
              suffixIcon: const Icon(Icons.calendar_today_outlined),
            ),
            child: Text(
              date == null
                  ? 'Select a date'
                  : date.toIso8601String().split('T').first,
            ),
          ),
        );
      },
    );
  }

  Widget _notesField(bool saving) {
    return TextFormField(
      controller: _notes,
      enabled: !saving,
      maxLines: 5,
      maxLength: 500,
      textInputAction: TextInputAction.done,
      onChanged: (_) => _markDirty(),
      onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
      decoration: const InputDecoration(
        labelText: 'Travel journal',
        hintText: 'What makes this place special to you?',
        alignLabelWithHint: true,
      ),
      validator: (value) {
        if ((value?.length ?? 0) > 500) {
          return 'Maximum 500 characters';
        }
        return null;
      },
    );
  }
}
