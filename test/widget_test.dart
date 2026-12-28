import 'package:flutter_test/flutter_test.dart';

import 'package:praktikum_mobile_13/user_model.dart';

void main() {
  test('User.fromJson membaca name/title dan toJson menghasilkan field API',
      () {
    final user = User.fromJson({
      'id': 7,
      'title': 'Judul lama',
      'description': 'Deskripsi',
    });

    expect(user.id, '7');
    expect(user.name, 'Judul lama');
    expect(user.description, 'Deskripsi');
    expect(user.toJson(), {
      'name': 'Judul lama',
      'description': 'Deskripsi',
    });
  });
}
