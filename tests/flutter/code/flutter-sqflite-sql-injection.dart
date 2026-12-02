Future<void> unsafe1(dynamic request, dynamic db) async {
  final input = request.queryParameters['value'];
  // ruleid: flutter-sqflite-sql-injection
  await db.rawQuery('SELECT * FROM users WHERE id=' + input);
}

Future<void> unsafe2(String name, String email, dynamic db) async {
  // ruleid: flutter-sqflite-sql-injection
  await db.rawInsert('INSERT INTO users(name, email) VALUES("' + name + '", "' + email + '")');
}

Future<void> unsafe3(String newName, int userId, dynamic db) async {
  // ruleid: flutter-sqflite-sql-injection
  await db.rawUpdate('UPDATE users SET name="' + newName + '" WHERE id=' + userId.toString());
}

Future<void> unsafe4(String userId, dynamic db) async {
  // ruleid: flutter-sqflite-sql-injection
  await db.rawDelete('DELETE FROM users WHERE id=' + userId);
}

Future<void> unsafe5(String table, dynamic db) async {
  // ruleid: flutter-sqflite-sql-injection
  await db.execute('CREATE TABLE ' + table + ' (id INTEGER PRIMARY KEY)');
}

Future<void> unsafe6(String orderBy, dynamic db) async {
  final table = 'users';
  // ruleid: flutter-sqflite-sql-injection
  await db.rawQuery('SELECT * FROM ' + table + ' ORDER BY ' + orderBy);
}

Future<void> unsafe7(String column, String value, dynamic db) async {
  final base = 'SELECT * FROM users WHERE ';
  // ruleid: flutter-sqflite-sql-injection
  await db.rawQuery(base + column + '="' + value + '"');
}

Future<void> safe1(String input, dynamic db) async {
  // ok: flutter-sqflite-sql-injection
  await db.rawQuery('SELECT * FROM users WHERE id = ?', [input]);
}

Future<void> safe2(String input, dynamic db) async {
  // ok: flutter-sqflite-sql-injection
  await db.rawQuery('SELECT * FROM users WHERE id = @id', {'id': input});
}

Future<void> safe3(String name, String email, dynamic db) async {
  // ok: flutter-sqflite-sql-injection
  await db.rawInsert(
    'INSERT INTO users(name, email) VALUES(?, ?)',
    [name, email],
  );
}