import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:aibuzz_assignment/features/home/data/models/news_model.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'news_database.db');
    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE bookmarks(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        description TEXT,
        imageUrl TEXT,
        link TEXT NOT NULL,
        pubDate TEXT NOT NULL,
        sourceName TEXT NOT NULL,
        createdAt TEXT NOT NULL
      )
    ''');
  }

  // ### CHANGE THIS #### - Add bookmark to database
  Future<int> addBookmark(NewsArticle article) async {
    try {
      final db = await database;
      final result = await db.insert('bookmarks', {
        'title': article.title,
        'description': article.description,
        'imageUrl': article.imageUrl,
        'link': article.link,
        'pubDate': article.pubDate,
        'sourceName': article.sourceName,
        'createdAt': DateTime.now().toIso8601String(),
      }, conflictAlgorithm: ConflictAlgorithm.replace);
      debugPrint('✅ Bookmark added to database: ${article.title}');
      return result;
    } catch (e) {
      debugPrint('❌ Error adding bookmark: $e');
      return -1;
    }
  }

  // ### CHANGE THIS #### - Remove bookmark from database
  Future<int> removeBookmark(String link) async {
    try {
      final db = await database;
      final result = await db.delete(
        'bookmarks',
        where: 'link = ?',
        whereArgs: [link],
      );
      debugPrint('✅ Bookmark removed from database');
      return result;
    } catch (e) {
      debugPrint('❌ Error removing bookmark: $e');
      return -1;
    }
  }

  // ### CHANGE THIS #### - Check if article is bookmarked
  Future<bool> isBookmarked(String link) async {
    try {
      final db = await database;
      final result = await db.query(
        'bookmarks',
        where: 'link = ?',
        whereArgs: [link],
      );
      return result.isNotEmpty;
    } catch (e) {
      debugPrint('❌ Error checking bookmark status: $e');
      return false;
    }
  }

  // ### CHANGE THIS #### - Get all bookmarks
  Future<List<NewsArticle>> getAllBookmarks() async {
    try {
      final db = await database;
      final result = await db.query('bookmarks', orderBy: 'createdAt DESC');

      return result
          .map(
            (map) => NewsArticle(
              articleId: '',
              keywords: [],
              creator: [],
              content: '',
              pubDateTZ: '',
              sourceId: '',
              sourcePriority: 0,
              sourceUrl: '',
              sourceIcon: '',
              language: '',
              country: [],
              category: [],
              sentiment: '',
              sentimentStats: '',
              aiTag: '',
              aiRegion: '',
              aiOrg: '',
              aiSummary: '',
              aiContent: '',
              duplicate: false,
              title: map['title'] as String,
              description: map['description'] as String,
              imageUrl: map['imageUrl'] as String?,
              link: map['link'] as String,
              pubDate: map['pubDate'] as String,
              sourceName: map['sourceName'] as String,
            ),
          )
          .toList();
    } catch (e) {
      debugPrint('❌ Error getting bookmarks: $e');
      return [];
    }
  }

  // ### CHANGE THIS #### - Clear all bookmarks
  Future<int> clearAllBookmarks() async {
    try {
      final db = await database;
      final result = await db.delete('bookmarks');
      debugPrint('✅ All bookmarks cleared');
      return result;
    } catch (e) {
      debugPrint('❌ Error clearing bookmarks: $e');
      return -1;
    }
  }
}
