import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/dashboard_repository.dart';
import 'buscar_operacion_ppto_event.dart';
import 'buscar_operacion_ppto_state.dart';

class BuscarOperacionPptoBloc
    extends Bloc<BuscarOperacionPptoEvent, BuscarOperacionPptoState> {
  BuscarOperacionPptoBloc({required DashboardRepository repository})
      : _repository = repository,
        super(const BuscarOperacionPptoInitial()) {
    on<BuscarOperacionPptoLoadRequested>(_onLoadRequested);
    on<BuscarOperacionPptoQueryChanged>(_onQueryChanged);
  }

  final DashboardRepository _repository;

  Future<void> _onLoadRequested(
    BuscarOperacionPptoLoadRequested event,
    Emitter<BuscarOperacionPptoState> emit,
  ) async {
    emit(const BuscarOperacionPptoLoading());

    try {
      final operaciones = await _repository.getOperaciones();
      emit(BuscarOperacionPptoLoaded(
        operaciones: operaciones,
        filtered: operaciones,
      ));
    } catch (e) {
      emit(BuscarOperacionPptoError(e.toString()));
    }
  }

  Future<void> _onQueryChanged(
    BuscarOperacionPptoQueryChanged event,
    Emitter<BuscarOperacionPptoState> emit,
  ) async {
    final query = event.query.trim();

    try {
      final operaciones = await _repository.getOperaciones(query: query);
      emit(BuscarOperacionPptoLoaded(
        operaciones: operaciones,
        filtered: operaciones,
        query: query,
      ));
    } catch (e) {
      emit(BuscarOperacionPptoError(e.toString()));
    }
  }
}

