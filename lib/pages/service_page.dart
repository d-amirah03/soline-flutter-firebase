import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/service_item.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import '../theme/app_theme.dart';

class ServicePage extends StatefulWidget {
  const ServicePage({super.key});

  @override
  State<ServicePage> createState() => _ServicePageState();
}

class _ServicePageState extends State<ServicePage> {
  final _authService = AuthService();
  final _firestoreService = FirestoreService();

  Future<void> _handleLogout() async {
    await _authService.logout();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Signed out of Soliné.'),
        backgroundColor: AppTheme.deepIndigo,
        behavior: SnackBarBehavior.floating,
      ),
    );
    Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
  }

  /// CREATE & UPDATE: Opens a self-contained bottom sheet so controllers
  /// are disposed safely by Flutter after the closing animation completes.
  Future<void> _openServiceForm({ServiceItem? existing}) async {
    final isEditing = existing != null;

    final bool? saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _ServiceFormSheet(
        existing: existing,
        firestoreService: _firestoreService,
      ),
    );

    if (saved == true && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isEditing
                ? 'Service updated successfully!'
                : 'New service added to Soliné!',
          ),
          backgroundColor: AppTheme.successEmerald,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  /// DELETE: Confirmation Dialog before removing from Firestore
  Future<void> _confirmDelete(ServiceItem service) async {
    final bool? shouldDelete = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          icon: const Icon(
            Icons.delete_forever_outlined,
            color: AppTheme.dangerRose,
            size: 38,
          ),
          title: Text(
            'Delete Service?',
            style: GoogleFonts.cormorantGaramond(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: AppTheme.deepIndigo,
            ),
          ),
          content: Text(
            'Are you sure you want to delete "${service.title}"? This will remove it from Firebase Firestore.',
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppTheme.mutedMauve, height: 1.4),
          ),
          actionsAlignment: MainAxisAlignment.center,
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: AppTheme.dangerRose,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );

    if (shouldDelete != true) return;

    try {
      await _firestoreService.deleteService(service.id);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('"${service.title}" deleted.'),
          backgroundColor: AppTheme.deepIndigo,
          behavior: SnackBarBehavior.floating,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Could not delete service: $e'),
          backgroundColor: AppTheme.dangerRose,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final userEmail = _authService.currentUser?.email ?? 'Atelier Member';

    return Scaffold(
      appBar: AppBar(
        title: const Text('SOLINÉ SERVICES'),
        actions: [
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout_rounded),
            onPressed: _handleLogout,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openServiceForm(),
        icon: const Icon(Icons.add),
        label: const Text('Add Service'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: StreamBuilder<List<ServiceItem>>(
            stream: _firestoreService.watchServices(),
            builder: (context, snapshot) {
              final services = snapshot.data ?? [];

              return Column(
                children: [
                  // Signed-in Atelier Banner
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.fromLTRB(20, 20, 20, 12),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [AppTheme.deepIndigo, AppTheme.primaryViolet],
                      ),
                      borderRadius: BorderRadius.circular(22),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.primaryViolet.withValues(alpha: 0.2),
                          blurRadius: 16,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Icon(
                            Icons.shopping_bag_outlined,
                            color: Colors.white,
                            size: 26,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Boutique Bag Services',
                                style: GoogleFonts.cormorantGaramond(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                userEmail,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.8),
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '${services.length} ${services.length == 1 ? 'Item' : 'Items'}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Live Firestore Content Area
                  Expanded(
                    child: _buildStreamContent(snapshot, services),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildStreamContent(
    AsyncSnapshot<List<ServiceItem>> snapshot,
    List<ServiceItem> services,
  ) {
    if (snapshot.connectionState == ConnectionState.waiting) {
      return const Center(
        child: CircularProgressIndicator(color: AppTheme.primaryViolet),
      );
    }

    if (snapshot.hasError) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.cloud_off_outlined,
                    size: 46,
                    color: AppTheme.dangerRose,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Unable to load services',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: AppTheme.deepIndigo,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Make sure your Firestore Security Rules are published.\n\nDetails: ${snapshot.error}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppTheme.mutedMauve,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    if (services.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: const BoxDecoration(
                      color: AppTheme.softLilac,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.auto_awesome_outlined,
                      size: 38,
                      color: AppTheme.primaryViolet,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No Boutique Services Yet',
                    style: GoogleFonts.cormorantGaramond(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.deepIndigo,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Tap "Add Service" below to create your first Soliné bag care, personalization, or styling service.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppTheme.mutedMauve, height: 1.4),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: () => _openServiceForm(),
                    icon: const Icon(Icons.add),
                    label: const Text('Add First Service'),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    // READ: Organized List of Service Cards
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 96),
      itemCount: services.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final service = services[index];
        return Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Service Icon Badge
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: AppTheme.softLilac,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppTheme.lilacBorder),
                  ),
                  child: Icon(
                    ServiceItem.iconForKey(service.iconKey),
                    color: AppTheme.primaryViolet,
                    size: 26,
                  ),
                ),
                const SizedBox(width: 14),

                // Title, Tag & Description
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.softLilac,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          ServiceItem.labelForKey(service.iconKey),
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.primaryViolet,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        service.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.deepIndigo,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        service.description,
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppTheme.mutedMauve,
                          height: 1.45,
                        ),
                      ),
                    ],
                  ),
                ),

                // Update & Delete Action Buttons
                Column(
                  children: [
                    IconButton(
                      tooltip: 'Edit Service',
                      icon: const Icon(
                        Icons.edit_outlined,
                        color: AppTheme.primaryViolet,
                        size: 21,
                      ),
                      onPressed: () => _openServiceForm(existing: service),
                    ),
                    IconButton(
                      tooltip: 'Delete Service',
                      icon: const Icon(
                        Icons.delete_outline_rounded,
                        color: AppTheme.dangerRose,
                        size: 21,
                      ),
                      onPressed: () => _confirmDelete(service),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// Dedicated StatefulWidget for the Add / Edit bottom sheet so Flutter
/// safely disposes the TextEditingControllers AFTER the closing animation ends.
class _ServiceFormSheet extends StatefulWidget {
  final ServiceItem? existing;
  final FirestoreService firestoreService;

  const _ServiceFormSheet({
    required this.existing,
    required this.firestoreService,
  });

  @override
  State<_ServiceFormSheet> createState() => _ServiceFormSheetState();
}

class _ServiceFormSheetState extends State<_ServiceFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  late String _selectedIconKey;
  bool _isSaving = false;
  String? _errorText;

  bool get _isEditing => widget.existing != null;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(
      text: widget.existing?.title ?? '',
    );
    _descriptionController = TextEditingController(
      text: widget.existing?.description ?? '',
    );
    _selectedIconKey = widget.existing?.iconKey ?? 'bag';
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    FocusScope.of(context).unfocus();
    setState(() {
      _isSaving = true;
      _errorText = null;
    });

    try {
      if (_isEditing) {
        await widget.firestoreService.updateService(
          id: widget.existing!.id,
          title: _titleController.text,
          description: _descriptionController.text,
          iconKey: _selectedIconKey,
        );
      } else {
        await widget.firestoreService.addService(
          title: _titleController.text,
          description: _descriptionController.text,
          iconKey: _selectedIconKey,
        );
      }

      if (!mounted) return;
      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isSaving = false;
        _errorText = 'Could not save service: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(24, 20, 24, bottomInset + 24),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Drag Handle
              Center(
                child: Container(
                  width: 42,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppTheme.lilacBorder,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 18),

              // Sheet Title
              Text(
                _isEditing ? 'Edit Boutique Service' : 'Add New Service',
                style: GoogleFonts.cormorantGaramond(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.deepIndigo,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                _isEditing
                    ? 'Update the service details saved in Firestore'
                    : 'Create a new Soliné bag care or styling service',
                style: const TextStyle(
                  color: AppTheme.mutedMauve,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 20),

              if (_errorText != null) ...[
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.dangerRose.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppTheme.dangerRose.withValues(alpha: 0.35),
                    ),
                  ),
                  child: Text(
                    _errorText!,
                    style: const TextStyle(
                      color: AppTheme.dangerRose,
                      fontSize: 12,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
              ],

              // Service Title Input
              TextFormField(
                controller: _titleController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Service Title',
                  hintText: 'e.g. Custom Bag Personalization',
                  prefixIcon: Icon(Icons.title_rounded),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a service title';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Service Description Input
              TextFormField(
                controller: _descriptionController,
                maxLines: 3,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Service Description',
                  hintText:
                      'e.g. Monogram initials, bag charms & bespoke strap styling.',
                  prefixIcon: Icon(Icons.notes_rounded),
                  alignLabelWithHint: true,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a service description';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 18),

              // Visual Icon Picker
              const Text(
                'Choose Service Icon',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: AppTheme.deepIndigo,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: ServiceItem.iconOptions.map((option) {
                  final isSelected = _selectedIconKey == option.key;
                  return InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () {
                      setState(() {
                        _selectedIconKey = option.key;
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 160),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppTheme.primaryViolet
                            : AppTheme.softLilac,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: isSelected
                              ? AppTheme.primaryViolet
                              : AppTheme.lilacBorder,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            option.icon,
                            size: 18,
                            color: isSelected
                                ? Colors.white
                                : AppTheme.primaryViolet,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            option.label,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: isSelected
                                  ? Colors.white
                                  : AppTheme.deepIndigo,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 24),

              // Save / Update Button
              ElevatedButton.icon(
                onPressed: _isSaving ? null : _submit,
                icon: _isSaving
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Icon(
                        _isEditing
                            ? Icons.check_circle_outline
                            : Icons.add_circle_outline,
                      ),
                label: Text(_isEditing ? 'Save Changes' : 'Add Service'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
