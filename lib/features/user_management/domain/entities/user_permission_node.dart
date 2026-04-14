import 'package:equatable/equatable.dart';

class UserPermissionNode extends Equatable {
  const UserPermissionNode({
    required this.id,
    required this.label,
    this.children = const <UserPermissionNode>[],
  });

  final String id;
  final String label;
  final List<UserPermissionNode> children;

  bool get hasChildren => children.isNotEmpty;

  @override
  List<Object?> get props => [id, label, children];
}

