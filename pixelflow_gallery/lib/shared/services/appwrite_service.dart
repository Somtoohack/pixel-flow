import 'package:appwrite/appwrite.dart';

class AppwriteService {
  AppwriteService._();
  static final AppwriteService I = AppwriteService._();

  late final Client client;
  late final Account account;
  late final Databases databases;
  late final Storage storage;
  late final Realtime realtime;

  void init({required String endpoint, required String projectId}) {
    client = Client()
        .setEndpoint(endpoint)
        .setProject(projectId);
    account = Account(client);
    databases = Databases(client);
    storage = Storage(client);
    realtime = Realtime(client);
  }
}

