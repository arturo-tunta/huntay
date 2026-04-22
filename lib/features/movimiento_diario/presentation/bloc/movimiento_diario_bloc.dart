import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:huntay/features/movimiento_diario/domain/entities/movimiento_diario_snapshot_entity.dart';
import 'package:huntay/features/movimiento_diario/domain/usecases/delete_movimiento_diario_usecase.dart';
import 'package:huntay/features/movimiento_diario/domain/usecases/get_periodos_movimiento_usecase.dart';

import 'movimiento_diario_event.dart';
import 'movimiento_diario_state.dart';

typedef SnapshotLoader = Future<MovimientoDiarioSnapshotEntity> Function({
  required String idPeriodo,
});

class MovimientoDiarioBloc
    extends Bloc<MovimientoDiarioEvent, MovimientoDiarioState> {
  MovimientoDiarioBloc({
    required GetPeriodosMovimientoUsecase getPeriodos,
    required SnapshotLoader getSnapshot,
    required DeleteMovimientoDiarioUsecase deleteMovimiento,
  })  : _getPeriodos = getPeriodos,
        _getSnapshot = getSnapshot,
        _deleteMovimiento = deleteMovimiento,
        super(const MovimientoDiarioInitial()) {
    on<MovimientoDiarioLoadRequested>(_onLoadRequested);
    on<MovimientoDiarioPeriodoChanged>(_onPeriodoChanged);
    on<MovimientoDiarioDeleteRequested>(_onDeleteRequested);
  }

  final GetPeriodosMovimientoUsecase _getPeriodos;
  final SnapshotLoader _getSnapshot;
  final DeleteMovimientoDiarioUsecase _deleteMovimiento;

  Future<void> _onLoadRequested(
    MovimientoDiarioLoadRequested event,
    Emitter<MovimientoDiarioState> emit,
  ) async {
    emit(const MovimientoDiarioLoading());

    try {
      final periodos = await _getPeriodos();
      if (periodos.isEmpty) {
        emit(const MovimientoDiarioError('No hay periodos disponibles.'));
        return;
      }

      final firstPeriodoId = periodos.first.idPeriodo;
      final snapshot = await _getSnapshot(idPeriodo: firstPeriodoId);

      emit(MovimientoDiarioLoaded(
        periodos: periodos,
        periodoSeleccionadoId: firstPeriodoId,
        resumen: snapshot.resumen,
        movimientos: snapshot.movimientos,
      ));
    } catch (e) {
      emit(MovimientoDiarioError(e.toString()));
    }
  }

  Future<void> _onPeriodoChanged(
    MovimientoDiarioPeriodoChanged event,
    Emitter<MovimientoDiarioState> emit,
  ) async {
    final current = state;
    if (current is! MovimientoDiarioLoaded) return;

    try {
      emit(current.copyWith(periodoSeleccionadoId: event.idPeriodo));
      final snapshot = await _getSnapshot(idPeriodo: event.idPeriodo);

      emit(current.copyWith(
        periodoSeleccionadoId: event.idPeriodo,
        resumen: snapshot.resumen,
        movimientos: snapshot.movimientos,
      ));
    } catch (e) {
      emit(MovimientoDiarioError(e.toString()));
    }
  }

  Future<void> _onDeleteRequested(
    MovimientoDiarioDeleteRequested event,
    Emitter<MovimientoDiarioState> emit,
  ) async {
    final current = state;
    if (current is! MovimientoDiarioLoaded) return;

    try {
      emit(current.copyWith(processingDelete: true));
      await _deleteMovimiento(idMovimientoFinanciero: event.idMovimientoFinanciero);
      final snapshot = await _getSnapshot(idPeriodo: current.periodoSeleccionadoId);

      emit(current.copyWith(
        processingDelete: false,
        resumen: snapshot.resumen,
        movimientos: snapshot.movimientos,
      ));
    } catch (e) {
      emit(MovimientoDiarioError(e.toString()));
    }
  }
}
