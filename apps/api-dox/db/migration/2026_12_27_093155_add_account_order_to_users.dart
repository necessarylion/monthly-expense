// ignore_for_file: file_names
import 'package:dox_migration/dox_migration.dart';

/// The user's own order of the wallets: account ids as a JSON list. It is on
/// the user, not on the account, because a shared wallet has many users.
///
/// Many tables reference `users` with ON DELETE CASCADE. A plain nullable
/// column is an `ALTER TABLE ADD COLUMN` on SQLite, so nothing is rebuilt.
class AddAccountOrderToUsers extends Migration {
  @override
  Future<void> up(Schema schema) async {
    if (await schema.hasColumn('users', 'account_order')) return;
    await schema.table('users', (Table table) {
      table.text('account_order').nullable();
    });
  }

  /// Never drop it: a drop rebuilds the table on SQLite.
  @override
  Future<void> down(Schema schema) async {}
}
