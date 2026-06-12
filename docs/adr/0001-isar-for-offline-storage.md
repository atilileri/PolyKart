# Use Isar for Offline NoSQL Storage

We will use Isar as the local NoSQL database for PolyKart, rather than Hive or SQLite.

Because the app is strictly offline with no cloud sync or authentication, the local database is the single source of truth for all user data (Cards, Review State, Mnemonic Attachments, Topics, and review history). We considered Hive, but rejected it because Hive lacks native querying and relationship management. Our domain model requires many-to-many relationships (Cards to Topics) and complex querying (fetching due cards filtered by Topic and ordered by next review date). Isar supports relationships (IsarLinks) and indexed queries natively, which prevents us from having to write and maintain manual index management code in Dart.
