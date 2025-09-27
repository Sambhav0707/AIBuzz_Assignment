class NewsModel {
  final String status;
  final int totalResults;
  final List<NewsArticle> results;
  final String nextPage;

  NewsModel({
    required this.status,
    required this.totalResults,
    required this.results,
    required this.nextPage,
  });

  factory NewsModel.fromJson(Map<String, dynamic> json) {
    return NewsModel(
      status: json['status'] ?? '',
      totalResults: json['totalResults'] ?? 0,
      results:
          (json['results'] as List<dynamic>?)
              ?.map((item) => NewsArticle.fromJson(item))
              .toList() ??
          [],
      nextPage: json['nextPage'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'totalResults': totalResults,
      'results': results.map((item) => item.toJson()).toList(),
      'nextPage': nextPage,
    };
  }
}

class NewsArticle {
  final String articleId;
  final String title;
  final String link;
  final List<String> keywords;
  final List<String> creator;
  final String description;
  final String content;
  final String pubDate;
  final String pubDateTZ;
  final String? imageUrl;
  final String? videoUrl;
  final String sourceId;
  final String sourceName;
  final int sourcePriority;
  final String sourceUrl;
  final String sourceIcon;
  final String language;
  final List<String> country;
  final List<String> category;
  final String sentiment;
  final String sentimentStats;
  final String aiTag;
  final String aiRegion;
  final String aiOrg;
  final String aiSummary;
  final String aiContent;
  final bool duplicate;

  NewsArticle({
    required this.articleId,
    required this.title,
    required this.link,
    required this.keywords,
    required this.creator,
    required this.description,
    required this.content,
    required this.pubDate,
    required this.pubDateTZ,
    this.imageUrl,
    this.videoUrl,
    required this.sourceId,
    required this.sourceName,
    required this.sourcePriority,
    required this.sourceUrl,
    required this.sourceIcon,
    required this.language,
    required this.country,
    required this.category,
    required this.sentiment,
    required this.sentimentStats,
    required this.aiTag,
    required this.aiRegion,
    required this.aiOrg,
    required this.aiSummary,
    required this.aiContent,
    required this.duplicate,
  });

  factory NewsArticle.fromJson(Map<String, dynamic> json) {
    return NewsArticle(
      articleId: json['article_id'] ?? '',
      title: json['title'] ?? '',
      link: json['link'] ?? '',
      keywords:
          (json['keywords'] as List<dynamic>?)
              ?.map((item) => item.toString())
              .toList() ??
          [],
      creator:
          (json['creator'] as List<dynamic>?)
              ?.map((item) => item.toString())
              .toList() ??
          [],
      description: json['description'] ?? '',
      content: json['content'] ?? '',
      pubDate: json['pubDate'] ?? '',
      pubDateTZ: json['pubDateTZ'] ?? '',
      imageUrl: json['image_url'],
      videoUrl: json['video_url'],
      sourceId: json['source_id'] ?? '',
      sourceName: json['source_name'] ?? '',
      sourcePriority: json['source_priority'] ?? 0,
      sourceUrl: json['source_url'] ?? '',
      sourceIcon: json['source_icon'] ?? '',
      language: json['language'] ?? '',
      country:
          (json['country'] as List<dynamic>?)
              ?.map((item) => item.toString())
              .toList() ??
          [],
      category:
          (json['category'] as List<dynamic>?)
              ?.map((item) => item.toString())
              .toList() ??
          [],
      sentiment: json['sentiment'] ?? '',
      sentimentStats: json['sentiment_stats'] ?? '',
      aiTag: json['ai_tag'] ?? '',
      aiRegion: json['ai_region'] ?? '',
      aiOrg: json['ai_org'] ?? '',
      aiSummary: json['ai_summary'] ?? '',
      aiContent: json['ai_content'] ?? '',
      duplicate: json['duplicate'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'article_id': articleId,
      'title': title,
      'link': link,
      'keywords': keywords,
      'creator': creator,
      'description': description,
      'content': content,
      'pubDate': pubDate,
      'pubDateTZ': pubDateTZ,
      'image_url': imageUrl,
      'video_url': videoUrl,
      'source_id': sourceId,
      'source_name': sourceName,
      'source_priority': sourcePriority,
      'source_url': sourceUrl,
      'source_icon': sourceIcon,
      'language': language,
      'country': country,
      'category': category,
      'sentiment': sentiment,
      'sentiment_stats': sentimentStats,
      'ai_tag': aiTag,
      'ai_region': aiRegion,
      'ai_org': aiOrg,
      'ai_summary': aiSummary,
      'ai_content': aiContent,
      'duplicate': duplicate,
    };
  }
}
