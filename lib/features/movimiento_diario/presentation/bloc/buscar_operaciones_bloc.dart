import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/operacion_caja_entity.dart';
import 'buscar_operaciones_event.dart';
import 'buscar_operaciones_state.dart';

class BuscarOperacionesBloc
    extends Bloc<BuscarOperacionesEvent, BuscarOperacionesState> {
  BuscarOperacionesBloc({
    required List<OperacionCajaEntity> operaciones,
    String? selectedOperacionId,
  }) : super(
          BuscarOperacionesState(
            source: operaciones,
            filtered: operaciones,
            selectedOperacionId: selectedOperacionId,
          ),
        ) {
    on<BuscarOperacionesQueryChanged>(_onQueryChanged);
  }

  void _onQueryChanged(
    BuscarOperacionesQueryChanged event,
    Emitter<BuscarOperacionesState> emit,
  ) {
    final normalized = event.query.trim().toLowerCase();
    final filtered = normalized.isEmpty
        ? state.source
        : state.source
            .where(
              (item) => item.nombreOperacionCaja.toLowerCase().contains(normalized),
            )
            .toList(growable: false);

    emit(
      state.copyWith(
        query: event.query,
        filtered: filtered,
      ),
    );
  }
}

