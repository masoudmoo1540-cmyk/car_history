import 'dart:convert';
import 'package:http/http.dart' as http;
import 'data.dart';

const headers = {'User-Agent': 'CarHistoryApp/1.0 (Flutter student project)'};

Future<Map<String, dynamic>> _query(String lang, Map<String, String> p) async {
  final uri = Uri.https('$lang.wikipedia.org', '/w/api.php',
      {'action': 'query', 'format': 'json', 'formatversion': '2', 'redirects': '1', ...p});
  final r = await http.get(uri, headers: headers).timeout(const Duration(seconds: 20));
  if (r.statusCode != 200) throw Exception('HTTP ${r.statusCode}');
  return (jsonDecode(r.body)['query'] ?? <String, dynamic>{}) as Map<String, dynamic>;
}

/// عکس چند صفحه با یک درخواست
Future<Map<String, String>> thumbs(List<Item> items) async {
  final q = await _query('en', {
    'prop': 'pageimages', 'piprop': 'thumbnail', 'pithumbsize': '960',
    'titles': items.map((e) => e.title).join('|'),
  });
  final out = <String, String>{
    for (final p in (q['pages'] ?? []))
      if (p['thumbnail'] != null) p['title']: p['thumbnail']['source']
  };
  for (final r in (q['redirects'] ?? [])) {
    if (out[r['to']] != null) out[r['from']] = out[r['to']]!;
  }
  return out;
}

/// متن کامل مقاله؛ اگر نسخه فارسی داشته باشد همان را می‌آورد
Future<({String text, String? image})> article(Item item) async {
  final p = (await _query(item.lang, {
    'prop': 'extracts|pageimages|langlinks', 'explaintext': '1',
    'piprop': 'thumbnail', 'pithumbsize': '960', 'lllang': 'fa',
    'titles': item.title,
  }))['pages'][0];
  String text = p['extract'] ?? '';
  final links = p['langlinks'] as List?;
  if (item.lang == 'en' && links != null && links.isNotEmpty) {
    final fa = (await _query('fa', {
      'prop': 'extracts', 'explaintext': '1', 'titles': links[0]['title'],
    }))['pages'][0];
    text = fa['extract'] ?? text;
  }
  return (text: text, image: p['thumbnail']?['source'] as String?);
}

Future<List<Item>> search(String term) async {
  final lang = RegExp(r'[\u0600-\u06FF]').hasMatch(term) ? 'fa' : 'en';
  final q = await _query(lang, {'list': 'search', 'srsearch': term, 'srlimit': '20'});
  return [for (final s in (q['search'] ?? [])) Item(s['title'], s['title'], '', lang)];
}
