import 'package:equatable/equatable.dart';

import '../../domain/entities/operacion_caja_entity.dart';

class BuscarOperacionesState extends Equatable {
  const BuscarOperacionesState({
    required this.source,
    required this.filtered,
    this.query = '',
    this.selectedOperacionId,
  });

  final List<OperacionCajaEntity> source;
  final List<OperacionCajaEntity> filtered;
  final String query;
  final String? selectedOperacionId;

  BuscarOperacionesState copyWith({
    List<OperacionCajaEntity>? source,
    List<OperacionCajaEntity>? filtered,
    String? query,
    String? selectedOperacionId,
  }) {
    return BuscarOperacionesState(
      source: source ?? this.source,
      filtered: filtered ?? this.filtered,
      query: query ?? this.query,
      selectedOperacionId: selectedOperacionId ?? this.selectedOperacionId,
    );
  }

  @override
  List<Object?> get props => [source, filtered, query, selectedOperacionId];
}

