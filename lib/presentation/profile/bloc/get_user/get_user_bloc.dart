import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../data/datasources/auth_local_datasource.dart';
import '../../../../data/datasources/user_remote_datasource.dart';
import '../../../../data/models/response/auth_response_model.dart';

part 'get_user_bloc.freezed.dart';
part 'get_user_event.dart';
part 'get_user_state.dart';

class GetUserBloc extends Bloc<GetUserEvent, GetUserState> {
  final UserRemoteDatasource datasource;
  final AuthLocalDatasource localDatasource;
  GetUserBloc(
    this.datasource,
    this.localDatasource,
  ) : super(_Initial()) {
    on<_GetUser>(
      (event, emit) async {
        emit(_Loading());

        final result = await datasource.getUser();
        result.fold(
          (l) => emit(_Error(l)),
          (r) async {
            // Update local storage dengan data user yang baru
            final authData = await localDatasource.getAuthData();
            if (authData != null) {
              final updatedAuthData = authData.copyWith(user: r);
              await localDatasource.saveAuthData(updatedAuthData);
            }
            emit(_Success(r));
          },
        );
      },
    );
  }
}
