import 'dart:async' as _i3;

import 'package:mockito/mockito.dart' as _i1;
import 'package:pinapp/core/services/api_service.dart' as _i2;
import 'package:pinapp/core/services/models/post.dart' as _i4;

class MockApiService extends _i1.Mock implements _i2.ApiService {
  MockApiService() {
    _i1.throwOnMissingStub(this);
  }

  @override
  _i3.Future<List<_i4.Post>> getPosts() =>
      (super.noSuchMethod(
            Invocation.method(#getPosts, []),
            returnValue: _i3.Future<List<_i4.Post>>.value(<_i4.Post>[]),
          )
          as _i3.Future<List<_i4.Post>>);
}
