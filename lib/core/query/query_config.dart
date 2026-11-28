import 'package:flutter_query/flutter_query.dart';

class QueryConfig {
  static QueryClient create() {
    return QueryClient(
      defaultQueryOptions: DefaultQueryOptions(
        staleDuration: StaleDuration(
          minutes: 5,
        ),
      ),
    );
  }
}