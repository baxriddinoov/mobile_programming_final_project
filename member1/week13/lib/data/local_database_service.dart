import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';
import '../models/chat_message.dart';
import '../models/notification_item.dart';
import '../models/review.dart';
import '../models/service_order.dart';
import '../models/service_provider.dart';
import 'seed_data.dart';

/// SQLite persistence layer for orders, providers, chat messages, reviews, and notifications.
class LocalDatabaseService {
  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final dbPath = await getDatabasesPath();
    final fullPath = p.join(dbPath, 'homeserve_uzbekistan.db');
    return openDatabase(
      fullPath,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE providers (
            id TEXT PRIMARY KEY,
            brandName TEXT NOT NULL,
            description TEXT NOT NULL,
            services TEXT NOT NULL,
            district TEXT NOT NULL,
            phone TEXT NOT NULL,
            workingHours TEXT NOT NULL,
            basePrice REAL NOT NULL,
            isOnline INTEGER NOT NULL,
            totalProfit REAL NOT NULL,
            rating REAL NOT NULL,
            reviewCount INTEGER NOT NULL
          )
        ''');

        await db.execute('''
          CREATE TABLE orders (
            id TEXT PRIMARY KEY,
            serviceType TEXT NOT NULL,
            clientName TEXT NOT NULL,
            clientPhone TEXT NOT NULL,
            providerId TEXT NOT NULL,
            providerName TEXT NOT NULL,
            district TEXT NOT NULL,
            price REAL NOT NULL,
            description TEXT NOT NULL,
            urgency TEXT NOT NULL,
            status TEXT NOT NULL,
            createdAt TEXT NOT NULL
          )
        ''');

        await db.execute('''
          CREATE TABLE messages (
            id TEXT PRIMARY KEY,
            orderId TEXT NOT NULL,
            senderName TEXT NOT NULL,
            isProvider INTEGER NOT NULL,
            text TEXT NOT NULL,
            timestamp TEXT NOT NULL
          )
        ''');

        await db.execute('''
          CREATE TABLE reviews (
            id TEXT PRIMARY KEY,
            providerId TEXT NOT NULL,
            orderId TEXT NOT NULL,
            authorName TEXT NOT NULL,
            rating INTEGER NOT NULL,
            comment TEXT NOT NULL,
            createdAt TEXT NOT NULL
          )
        ''');

        await db.execute('''
          CREATE TABLE notifications (
            id TEXT PRIMARY KEY,
            title TEXT NOT NULL,
            body TEXT NOT NULL,
            type TEXT NOT NULL,
            isRead INTEGER NOT NULL,
            createdAt TEXT NOT NULL,
            routePath TEXT NOT NULL
          )
        ''');

        for (final prov in SeedData.initialProviders) {
          await db.insert('providers', prov.toMap());
        }
        for (final order in SeedData.initialOrders) {
          await db.insert('orders', order.toMap());
        }
        for (final msg in SeedData.initialMessages) {
          await db.insert('messages', msg.toMap());
        }
        for (final rev in SeedData.initialReviews) {
          await db.insert('reviews', rev.toMap());
        }
        for (final notif in SeedData.initialNotifications) {
          await db.insert('notifications', notif.toMap());
        }
      },
    );
  }

  Future<List<ServiceProvider>> getProviders() async {
    final db = await database;
    final rows = await db.query('providers');
    return rows.map(ServiceProvider.fromMap).toList();
  }

  Future<void> upsertProvider(ServiceProvider provider) async {
    final db = await database;
    await db.insert(
      'providers',
      provider.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<ServiceOrder>> getOrders() async {
    final db = await database;
    final rows = await db.query('orders', orderBy: 'createdAt DESC');
    return rows.map(ServiceOrder.fromMap).toList();
  }

  Future<void> upsertOrder(ServiceOrder order) async {
    final db = await database;
    await db.insert(
      'orders',
      order.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<ChatMessage>> getMessagesForOrder(String orderId) async {
    final db = await database;
    final rows = await db.query(
      'messages',
      where: 'orderId = ?',
      whereArgs: [orderId],
      orderBy: 'timestamp ASC',
    );
    return rows.map(ChatMessage.fromMap).toList();
  }

  Future<void> insertMessage(ChatMessage message) async {
    final db = await database;
    await db.insert(
      'messages',
      message.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<ProviderReview>> getReviews() async {
    final db = await database;
    final rows = await db.query('reviews', orderBy: 'createdAt DESC');
    return rows.map(ProviderReview.fromMap).toList();
  }

  Future<void> insertReview(ProviderReview review) async {
    final db = await database;
    await db.insert(
      'reviews',
      review.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<AppNotification>> getNotifications() async {
    final db = await database;
    final rows = await db.query('notifications', orderBy: 'createdAt DESC');
    return rows.map(AppNotification.fromMap).toList();
  }

  Future<void> upsertNotification(AppNotification notification) async {
    final db = await database;
    await db.insert(
      'notifications',
      notification.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> resetAllData() async {
    final db = await database;
    await db.delete('providers');
    await db.delete('orders');
    await db.delete('messages');
    await db.delete('reviews');
    await db.delete('notifications');
    for (final prov in SeedData.initialProviders) {
      await db.insert('providers', prov.toMap());
    }
    for (final order in SeedData.initialOrders) {
      await db.insert('orders', order.toMap());
    }
    for (final msg in SeedData.initialMessages) {
      await db.insert('messages', msg.toMap());
    }
    for (final rev in SeedData.initialReviews) {
      await db.insert('reviews', rev.toMap());
    }
    for (final notif in SeedData.initialNotifications) {
      await db.insert('notifications', notif.toMap());
    }
  }
}
