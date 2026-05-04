import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_movimiento_detalle_usecase.dart';
import 'detalle_movimiento_event.dart';
import 'detalle_movimiento_state.dart';

class DetalleMovimientoBloc
    extends Bloc<DetalleMovimientoEvent, DetalleMovimientoState> {
  DetalleMovimientoBloc({
    required GetMovimientoDetalleUsecase getMovimientoDetalle,
  })  : _getMovimientoDetalle = getMovimientoDetalle,
        super(const DetalleMovimientoInitial()) {
    on<DetalleMovimientoLoadRequested>(_onLoadRequested);
  }

  final GetMovimientoDetalleUsecase _getMovimientoDetalle;

  Future<void> _onLoadRequested(
    DetalleMovimientoLoadRequested event,
    Emitter<DetalleMovimientoState> emit,
  ) async {
    emit(const DetalleMovimientoLoading());

    try {
      final detalle = await _getMovimientoDetalle(
        idMovimientoFinanciero: event.idMovimientoFinanciero,
      );
      emit(DetalleMovimientoLoaded(detalle));
    } catch (e) {
      emit(DetalleMovimientoError(e.toString()));
    }
  }
}

