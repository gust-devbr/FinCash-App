import 'dart:async';

import 'package:flutter_query/flutter_query.dart';

/// Hook genérico para consultas.
QuerySnapshot<TData, Object> useAppQuery<TData>({
  required List<Object?> queryKey,
  required Future<TData> Function() queryFn,
  bool enabled = true,
  StaleDuration? staleDuration,
}) {
  return useQuery<TData, Object>(
    queryKey,
    (_) => queryFn(),
    enabled: enabled,
    staleDuration: staleDuration,
  );
}

/// Hook genérico para mutations.
MutationSnapshot<TData, Object, TVariables> useAppMutation<TData, TVariables>({
  required Future<TData> Function(TVariables variables) mutationFn,
  List<Object?>? mutationKey,
  List<List<Object?>> invalidateQueries = const [],
  FutureOr<void> Function(TData data, TVariables variables)? onSuccess,
  bool clearCache = false,
  List<(List<Object?>, Object?)> setQueryData = const [],
}) {
  final queryClient = useQueryClient();

  return useMutation<TData, Object, TVariables, void>(
    (variables, _) => mutationFn(variables),

    mutationKey: mutationKey,

    onSuccess: (data, variables, _, _) async {
      // Limpa todo o cache.
      if (clearCache) {
        queryClient.clear();
        return;
      }

      // Atualiza diretamente o cache.
      for (final (queryKey, data) in setQueryData) {
        queryClient.setQueryData(queryKey, (_) => data);
      }

      // Invalida consultas relacionadas.
      for (final queryKey in invalidateQueries) {
        await queryClient.invalidateQueries(queryKey: queryKey);
      }

      // Executa callback personalizado.
      await onSuccess?.call(data, variables);
    },
  );
}
