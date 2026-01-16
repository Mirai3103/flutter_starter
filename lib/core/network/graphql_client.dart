import 'package:graphql_flutter/graphql_flutter.dart';

class GraphqlClient {
  static GraphQLClient createClient(String uri) {
    final HttpLink httpLink = HttpLink(uri);

    return GraphQLClient(
      cache: GraphQLCache(store: InMemoryStore()),
      link: httpLink,
    );
  }
}
