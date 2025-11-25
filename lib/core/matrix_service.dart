import 'package:matrix/matrix.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart' as sqlite;
import 'package:voice_to_talk/core/call_service.dart';

class MatrixService {
  late Client client;
  late CallService callService;
  late VoIP voip;

  Future<MatrixService> init() async {
    final dbDirectory = await getApplicationSupportDirectory();

    client = Client(
      'Arman Chat',
      database: await MatrixSdkDatabase.init(
        'arman_test',
        database: await sqlite.openDatabase('$dbDirectory/database.sqlite'),
      ),
    );
    client.checkHomeserver(Uri.parse('https://synapse.gettalk.id'));
    await client.init();
    callService = CallService(client);
    voip = VoIP(client, callService);
    return this;
  }
}
