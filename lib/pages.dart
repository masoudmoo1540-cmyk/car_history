import 'package:flutter/material.dart';
import 'data.dart';
import 'main.dart';
import 'wiki.dart';

Widget photo(String? url) => url == null
    ? const ColoredBox(color: green, child: Icon(Icons.directions_car, size: 48, color: brass))
    : Image.network(url,
        headers: headers,
        fit: BoxFit.cover,
        alignment: Alignment.topCenter,
        errorBuilder: (_, __, ___) => photo(null));

void open(BuildContext c, Item i) =>
    Navigator.push(c, MaterialPageRoute(builder: (_) => Detail(i)));

class Gallery extends StatefulWidget {
  final String title;
  final Map<String, List<Item>> sections;
  final int columns;
  const Gallery({super.key, required this.title, required this.sections, this.columns = 1});
  @override
  State<Gallery> createState() => _GalleryState();
}

class _GalleryState extends State<Gallery> {
  late Future<Map<String, String>> images = load();
  Future<Map<String, String>> load() =>
      thumbs(widget.sections.values.expand((e) => e).toList());

  @override
  Widget build(BuildContext context) => FutureBuilder(
        future: images,
        builder: (context, snap) => CustomScrollView(slivers: [
          SliverPadding(
            padding: const EdgeInsets.all(20),
            sliver: SliverToBoxAdapter(
              child: Text(widget.title,
                  style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900)),
            ),
          ),
          if (snap.hasError)
            SliverToBoxAdapter(
              child: TextButton(
                  onPressed: () => setState(() {
                        images = load();
                      }),
                  child: const Text('عکس‌ها بارگیری نشد. اینترنت را بررسی و دوباره تلاش کنید')),
            ),
          for (final s in widget.sections.entries) ...[
            if (s.key.isNotEmpty)
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
                sliver: SliverToBoxAdapter(
                  child: Text(s.key, style: const TextStyle(fontSize: 18, color: brass)),
                ),
              ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverGrid.count(
                crossAxisCount: widget.columns,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: widget.columns == 1 ? 1.6 : 0.72,
                children: [for (final i in s.value) card(i, snap.data?[i.title])],
              ),
            ),
          ],
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ]),
      );

  Widget card(Item i, String? url) => GestureDetector(
        onTap: () => open(context, i),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: Stack(fit: StackFit.expand, children: [
            Hero(tag: i.title, child: photo(url)),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                    begin: Alignment.center,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Color(0xF208201A)]),
              ),
            ),
            Positioned(
              right: 14,
              left: 14,
              bottom: 12,
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(i.name,
                    style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: ivory)),
                Text(i.note, style: const TextStyle(color: brass)),
              ]),
            ),
          ]),
        ),
      );
}

class Detail extends StatefulWidget {
  final Item item;
  const Detail(this.item, {super.key});
  @override
  State<Detail> createState() => _DetailState();
}

class _DetailState extends State<Detail> {
  late var data = article(widget.item);

  @override
  Widget build(BuildContext context) => Scaffold(
        body: FutureBuilder(
          future: data,
          builder: (context, snap) {
            final lines = (snap.data?.text ?? '')
                .split('\n')
                .where((l) => l.trim().isNotEmpty)
                .toList();
            return CustomScrollView(slivers: [
              SliverAppBar(
                expandedHeight: 320,
                pinned: true,
                backgroundColor: green,
                flexibleSpace: FlexibleSpaceBar(
                    background: Hero(tag: widget.item.title, child: photo(snap.data?.image))),
              ),
              SliverPadding(
                padding: const EdgeInsets.all(20),
                sliver: SliverList.list(children: [
                  Text(widget.item.name,
                      style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
                  Text(widget.item.note, style: const TextStyle(color: brass, fontSize: 16)),
                  const SizedBox(height: 16),
                  if (snap.hasError)
                    TextButton(
                        onPressed: () => setState(() {
                              data = article(widget.item);
                            }),
                        child: const Text('متن بارگیری نشد. دوباره تلاش کنید'))
                  else if (!snap.hasData)
                    const Center(child: CircularProgressIndicator()),
                ]),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
                sliver: SliverList.builder(
                  itemCount: lines.length,
                  itemBuilder: (_, n) {
                    final line = lines[n];
                    final head = line.startsWith('==');
                    final text = line.replaceAll('=', '').trim();
                    // متن انگلیسی باید چپ‌چین نمایش داده شود
                    final rtl = RegExp(r'[\u0600-\u06FF]').hasMatch(text);
                    return Padding(
                      padding: EdgeInsets.only(top: head ? 16 : 0, bottom: 10),
                      child: Text(head ? text : line,
                          textDirection: rtl ? TextDirection.rtl : TextDirection.ltr,
                          style: TextStyle(
                              fontSize: head ? 20 : 16,
                              height: 1.9,
                              color: head ? brass : ivory)),
                    );
                  },
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Text('متن و تصویر: ویکی‌پدیا',
                      style: TextStyle(color: ivory.withAlpha(150))),
                ),
              ),
            ]);
          },
        ),
      );
}

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});
  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  Future<List<Item>>? results;

  @override
  Widget build(BuildContext context) => Column(children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            textInputAction: TextInputAction.search,
            decoration: const InputDecoration(
                hintText: 'نام هر خودرو یا راننده', prefixIcon: Icon(Icons.search)),
            onSubmitted: (t) {
              if (t.trim().isNotEmpty) {
                setState(() {
                  results = search(t.trim());
                });
              }
            },
          ),
        ),
        Expanded(
          child: FutureBuilder(
            future: results,
            builder: (context, snap) {
              if (results == null) return const Center(child: Text('مثلاً Peugeot 504 یا پراید'));
              if (snap.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snap.hasError) return const Center(child: Text('اینترنت را بررسی و دوباره جستجو کنید'));
              final list = snap.data!;
              if (list.isEmpty) return const Center(child: Text('چیزی پیدا نشد. نام دیگری را امتحان کنید'));
              return ListView(children: [
                for (final i in list)
                  ListTile(title: Text(i.name), onTap: () => open(context, i))
              ]);
            },
          ),
        ),
      ]);
}
