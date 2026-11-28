import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../l10n/app_localizations.dart';
import 'group_dashboard_screen.dart';
import 'group_gateway_screen.dart';

class MyGroupsScreen extends StatelessWidget {
  const MyGroupsScreen({super.key});

  static const Color _primaryColor = Color(0xFF10B981);
  static const Color _darkColor = Color(0xFF0F172A);

  String get _safeUserId => FirebaseAuth.instance.currentUser?.uid ?? '';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: _primaryColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          l10n.myGroupsTitle,
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.fromLTRB(0, 10, 12, 10),
            child: TextButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ArchivedGroupsScreen(),
                  ),
                );
              },
              style: TextButton.styleFrom(
                backgroundColor: Colors.white.withValues(alpha: 0.18),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              icon: const Icon(Icons.inventory_2_outlined, size: 18),
              label: Text(
                l10n.myGroupsArchiveButton,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ],
      ),
      body: const _GroupsListView(isClosed: false),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  GroupGatewayScreen(currentUserId: _safeUserId),
            ),
          );
        },
        backgroundColor: _darkColor,
        icon: const Icon(Icons.add, color: Colors.white),
        label: Text(
          l10n.myGroupsNewJoinButton,
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

class ArchivedGroupsScreen extends StatelessWidget {
  const ArchivedGroupsScreen({super.key});

  static const Color _primaryColor = Color(0xFF10B981);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: _primaryColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          l10n.myGroupsArchivedTitle,
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: const _GroupsListView(isClosed: true),
    );
  }
}

class _GroupsListView extends StatefulWidget {
  final bool isClosed;

  const _GroupsListView({required this.isClosed});

  @override
  State<_GroupsListView> createState() => _GroupsListViewState();
}

class _GroupsListViewState extends State<_GroupsListView> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final Color _primaryColor = const Color(0xFF10B981);

  String get _safeUserId => FirebaseAuth.instance.currentUser?.uid ?? '';

  Future<void> _showRenameGroupDialog(
    String groupId,
    String currentName,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final String? newName = await showDialog<String>(
      context: context,
      builder: (dialogContext) => _RenameGroupDialog(
        initialName: currentName,
        primaryColor: _primaryColor,
      ),
    );

    if (newName == null || newName.isEmpty || newName == currentName) return;

    try {
      await _firestore.collection('groups').doc(groupId).update({
        'name': newName,
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.myGroupsRenamedSuccess(newName))),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.myGroupsErrorRenaming(e.toString()))),
        );
      }
    }
  }

  void _showDeleteGroupConfirmation(String groupId, String groupName) {
    final l10n = AppLocalizations.of(context)!;

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.historyDeleteTitle(groupName)),
        content: Text(l10n.myGroupsDeleteConfirmContent),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.commonCancel),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              Navigator.pop(dialogContext);
              try {
                await _firestore.collection('groups').doc(groupId).delete();
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.myGroupsDeletedSuccess)),
                  );
                }
              } catch (e) {
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(l10n.myGroupsErrorDeleting(e.toString())),
                    ),
                  );
                }
              }
            },
            child: Text(
              l10n.commonDelete,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final bool isClosed = widget.isClosed;

    return StreamBuilder<QuerySnapshot>(
      stream: _firestore
          .collection('groups')
          .where('members', arrayContains: _safeUserId)
          .where('status', isEqualTo: isClosed ? 'closed' : 'open')
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(child: Text(l10n.myGroupsErrorLoading));
        }
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator(color: _primaryColor));
        }

        final groups = snapshot.data?.docs.toList() ?? [];
        groups.sort((a, b) {
          final aData = a.data() as Map<String, dynamic>;
          final bData = b.data() as Map<String, dynamic>;
          final aTime = aData['createdAt'] as Timestamp?;
          final bTime = bData['createdAt'] as Timestamp?;
          if (aTime == null || bTime == null) return 0;
          return bTime.compareTo(aTime);
        });

        if (groups.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  isClosed ? Icons.inventory_2_outlined : Icons.flight_takeoff,
                  size: 64,
                  color: Colors.grey.shade300,
                ),
                const SizedBox(height: 16),
                Text(
                  isClosed ? l10n.myGroupsArchiveEmpty : l10n.myGroupsNoActiveTrips,
                  style: TextStyle(color: Colors.grey.shade500, fontSize: 16),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: EdgeInsets.only(
            top: 16,
            left: 16,
            right: 16,
            bottom: isClosed ? 28 : 100,
          ),
          itemCount: groups.length,
          itemBuilder: (context, index) {
            final group = groups[index];
            final data = group.data() as Map<String, dynamic>;
            final groupName = data['name'] ?? l10n.myGroupsUnknownTrip;
            final pin = (data['pin'] ?? '---').toString();

            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: Colors.grey.shade200),
              ),
              elevation: 0,
              color: Colors.white,
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                leading: CircleAvatar(
                  backgroundColor: isClosed
                      ? Colors.grey.shade100
                      : _primaryColor.withValues(alpha: 0.1),
                  child: Icon(
                    isClosed ? Icons.inventory_2 : Icons.local_fire_department,
                    color: isClosed ? Colors.grey : _primaryColor,
                  ),
                ),
                title: Text(
                  groupName,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: isClosed ? Colors.grey.shade600 : Colors.black,
                  ),
                ),
                subtitle: Text(
                  l10n.myGroupsPinLabel(pin),
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: Icon(
                        Icons.edit_outlined,
                        color: Colors.grey.shade600,
                      ),
                      tooltip: l10n.myGroupsRenameTitle,
                      onPressed: () {
                        _showRenameGroupDialog(group.id, groupName);
                      },
                    ),
                    if (isClosed)
                      IconButton(
                        icon: const Icon(
                          Icons.delete_outline,
                          color: Colors.redAccent,
                        ),
                        tooltip: l10n.myGroupsDeleteTooltip,
                        onPressed: () {
                          _showDeleteGroupConfirmation(group.id, groupName);
                        },
                      )
                    else
                      const Icon(Icons.chevron_right, color: Colors.grey),
                  ],
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => GroupDashboardScreen(
                        groupId: group.id,
                        currentUserId: _safeUserId,
                      ),
                    ),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}

class _RenameGroupDialog extends StatefulWidget {
  final String initialName;
  final Color primaryColor;

  const _RenameGroupDialog({
    required this.initialName,
    required this.primaryColor,
  });

  @override
  State<_RenameGroupDialog> createState() => _RenameGroupDialogState();
}

class _RenameGroupDialogState extends State<_RenameGroupDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialName);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return AlertDialog(
      title: Text(l10n.myGroupsRenameTitle),
      content: TextField(
        controller: _controller,
        autofocus: true,
        maxLength: 40,
        textCapitalization: TextCapitalization.sentences,
        decoration: InputDecoration(
          hintText: l10n.myGroupsRenameHint,
          counterText: '',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: widget.primaryColor, width: 2),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.commonCancel),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: widget.primaryColor),
          onPressed: () {
            final newName = _controller.text.trim();
            if (newName.isEmpty) return;
            Navigator.pop(context, newName);
          },
          child: Text(
            l10n.commonSave,
            style: const TextStyle(color: Colors.white),
          ),
        ),
      ],
    );
  }
}