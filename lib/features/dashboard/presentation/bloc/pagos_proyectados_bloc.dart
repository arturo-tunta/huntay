import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/dashboard_repository.dart';
import 'pagos_proyectados_event.dart';
import 'pagos_proyectados_state.dart';

class PagosProyectadosBloc
    extends Bloc<PagosProyectadosEvent, PagosProyectadosState> {
  PagosProyectadosBloc({required DashboardRepository repository})
      : _repository = repository,
        super(const PagosProyectadosInitial()) {
    on<PagosProyectadosLoadRequested>(_onLoadRequested);
  }

  final DashboardRepository _repository;

  Future<void> _onLoadRequested(
    PagosProyectadosLoadRequested event,
    Emitter<PagosProyectadosState> emit,
  ) async {
    emit(const PagosProyectadosLoading());

    try {
      final items = await _repository.getPagosProyectados();
      emit(PagosProyectadosLoaded(items: items));
    } catch (e) {
      emit(PagosProyectadosError(e.toString()));
    }
  }
}

