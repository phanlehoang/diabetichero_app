import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../enum/enums.dart';
import '../0.medical/4_regimen.dart';
import '../manager/2_profile.dart';
import '../0.medical/6_procedure_state.dart';
import '../0.medical/7.1_medical_procedure_cubit.dart';
import '7_sonde_procedure.dart';

class SondeProcedureOnlineCubit extends MedicalProcedureCubit {
  StreamSubscription? regimensSubscription;
  StreamSubscription? procedureStateSubscription;

  SondeProcedureOnlineCubit({
    required Profile profile,
    required String procedureId,
  }) : super(
          profile: profile,
          procedureId: procedureId,
        ) {
    // 1. Lắng nghe danh sách Phác đồ (Regimens)
    regimensSubscription =
        procedureRef.collection('regimens').snapshots().listen((event) {
      List<Regimen> regimens = [];
      List<dynamic> list = event.docs.map((e) => e.data()).toList();

      for (dynamic x in list) {
        regimens.add(Regimen.fromMap(x));
      }

      // SỬA LỖI CHÍ MẠNG: Bắt buộc phải sắp xếp danh sách theo thời gian từ cũ đến mới
      regimens.sort((a, b) => a.beginTime.compareTo(b.beginTime));

      emit(SondeProcedure(
        beginTime: state.beginTime,
        state: state.state,
        regimens: regimens,
      ));
    });

    // 2. Lắng nghe trạng thái chung của Procedure
    procedureStateSubscription = procedureRef.snapshots().listen((event) {
      if (!event.exists || event.data() == null) {
        emit(SondeProcedure(
          beginTime: state.beginTime,
          state: ProcedureState(
            status: ProcedureStatus.firstAsk,
          ),
          regimens: state.regimens,
        ));
        return;
      }

      ProcedureState sondeState =
          ProcedureState.fromMap(event.data() as Map<String, dynamic>);
      emit(SondeProcedure(
        beginTime: state.beginTime,
        state: sondeState,
        regimens: state.regimens,
      ));
    });
  }

  @override
  Future<void> close() {
    regimensSubscription?.cancel();
    procedureStateSubscription?.cancel();
    return super.close();
  }
}

// Hàm khởi tạo trạng thái ban đầu khi chưa load xong dữ liệu
SondeProcedure SondeProcedureOnlineInitial() {
  return SondeProcedure(
    status: 'Đang tải',
    beginTime: DateTime.now(),
    state: ProcedureState(
      status: ProcedureStatus.firstAsk,
    ),
    regimens: [],
  );
}
