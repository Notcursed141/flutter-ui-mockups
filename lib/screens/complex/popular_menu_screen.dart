import 'package:material_ui/material_ui.dart';

import '../../widgets/mock_status_bar.dart';
import '../../widgets/round_icon_button.dart';

/// Сложный макет №1 — каталог блюд с поиском, фильтрами и нижней навигацией.
class PopularMenuScreen extends StatefulWidget {
  const PopularMenuScreen({super.key});

  @override
  State<PopularMenuScreen> createState() => _PopularMenuScreenState();
}

class _PopularMenuScreenState extends State<PopularMenuScreen> {
  static const Color _ink = Color(0xFF2D3035);
  static const Color _coral = Color(0xFFEB6D78);
  static const Color _pink = Color(0xFFF6DDE3);
  static const Color _teal = Color(0xFF1595A3);

  final TextEditingController _searchController = TextEditingController();
  final Set<String> _favorites = <String>{};
  final List<String> _categories = const [
    'All',
    'Salads',
    'Bowls',
    'Mains',
    'Desserts',
    'Drinks',
  ];

  String _query = '';
  String _category = 'All';
  int _cartCount = 0;
  int _navIndex = 0;
  bool _sortByRating = false;
  bool _onlyFavorites = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<_MenuItem> get _filteredItems {
    final String query = _query.trim().toLowerCase();
    final List<_MenuItem> result = _menuItems.where((_MenuItem item) {
      final bool matchesCategory =
          _category == 'All' || item.category == _category;
      final bool matchesQuery =
          query.isEmpty ||
          item.name.toLowerCase().contains(query) ||
          item.place.toLowerCase().contains(query);
      final bool matchesFavorite =
          !_onlyFavorites || _favorites.contains(item.name);
      return matchesCategory && matchesQuery && matchesFavorite;
    }).toList();

    if (_sortByRating) {
      result.sort((_MenuItem a, _MenuItem b) => b.rating.compareTo(a.rating));
    }
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final List<_MenuItem> items = _filteredItems;

    return Container(
      width: 390,
      height: 844,
      color: const Color(0xFFECF0F1),
      child: Column(
        children: [
          const MockStatusBar(),
          _buildHeader(),
          const SizedBox(height: 14),
          _buildSearchBar(),
          const SizedBox(height: 12),
          _buildCategories(),
          const SizedBox(height: 8),
          Expanded(
            child: items.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(18, 4, 18, 8),
                    itemCount: items.length,
                    itemBuilder: (BuildContext context, int index) {
                      return _MenuCard(
                        item: items[index],
                        isFavorite: _favorites.contains(items[index].name),
                        onFavorite: () => _toggleFavorite(items[index].name),
                        onAdd: () => _addToCart(items[index].name),
                        onTap: () => _toast(
                          '${items[index].name} · ${items[index].place}',
                        ),
                      );
                    },
                  ),
          ),
          _buildBottomNav(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 10, 18, 0),
      child: Row(
        children: [
          RoundIconButton(
            icon: Icons.arrow_back_ios_new_rounded,
            background: Colors.white,
            size: 44,
            iconSize: 18,
            onTap: () => Navigator.maybePop(context),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Popular Menu',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: _ink,
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -1.1,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Find your favourite meal',
                  style: TextStyle(color: Color(0xFF8A8E94), fontSize: 11.5),
                ),
              ],
            ),
          ),
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [Color(0xFF1AA9B7), Color(0xFF4E5AE2)],
                  ),
                ),
                child: const Icon(
                  Icons.person_rounded,
                  color: Colors.white,
                  size: 23,
                ),
              ),
              Positioned(
                right: 1,
                bottom: 1,
                child: Container(
                  width: 11,
                  height: 11,
                  decoration: BoxDecoration(
                    color: const Color(0xFF52C47D),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 52,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(17),
              ),
              child: Row(
                children: [
                  const SizedBox(width: 15),
                  const Icon(
                    Icons.search_rounded,
                    color: Color(0xFF8A8E94),
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      onChanged: (String value) {
                        setState(() => _query = value);
                      },
                      style: const TextStyle(
                        color: _ink,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                      cursorColor: _teal,
                      decoration: const InputDecoration(
                        isDense: true,
                        border: InputBorder.none,
                        hintText: 'Search dishes or places',
                        hintStyle: TextStyle(
                          color: Color(0xFF9AA0A6),
                          fontSize: 13.5,
                          fontWeight: FontWeight.w400,
                        ),
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                  if (_query.isNotEmpty)
                    IconButton(
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _query = '');
                      },
                      icon: const Icon(
                        Icons.close_rounded,
                        color: Color(0xFF8A8E94),
                        size: 18,
                      ),
                      visualDensity: VisualDensity.compact,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints.tightFor(
                        width: 36,
                        height: 36,
                      ),
                    )
                  else
                    const SizedBox(width: 8),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          RoundIconButton(
            icon: Icons.tune_rounded,
            background: _sortByRating || _onlyFavorites ? _ink : _coral,
            foreground: Colors.white,
            size: 52,
            iconSize: 21,
            radius: 17,
            onTap: _openFilters,
          ),
        ],
      ),
    );
  }

  Widget _buildCategories() {
    return SizedBox(
      height: 32,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        itemCount: _categories.length,
        separatorBuilder: (BuildContext context, int index) =>
            const SizedBox(width: 8),
        itemBuilder: (BuildContext context, int index) {
          final String category = _categories[index];
          final bool selected = category == _category;
          return Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => setState(() => _category = category),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(horizontal: 13),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: selected ? _ink : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  category,
                  style: TextStyle(
                    color: selected ? Colors.white : const Color(0xFF777C82),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.search_off_rounded,
              color: Color(0xFF8A8E94),
              size: 32,
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            'Nothing found',
            style: TextStyle(
              color: _ink,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Try another search or category',
            style: TextStyle(color: Color(0xFF8A8E94), fontSize: 12.5),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      margin: const EdgeInsets.fromLTRB(18, 4, 18, 14),
      height: 68,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          _navItem(0, Icons.home_rounded, 'Home'),
          _navItem(1, Icons.shopping_bag_outlined, 'Cart', badge: _cartCount),
          _navItem(2, Icons.receipt_long_outlined, 'Orders'),
          _navItem(3, Icons.person_outline_rounded, 'Profile'),
        ],
      ),
    );
  }

  Widget _navItem(int index, IconData icon, String label, {int badge = 0}) {
    final bool active = _navIndex == index;
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(18),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () {
              setState(() => _navIndex = index);
              if (index == 1 && _cartCount > 0) {
                _toast('Корзина: $_cartCount поз.');
              }
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              decoration: BoxDecoration(
                color: active ? _pink : Colors.transparent,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Icon(
                        icon,
                        size: 22,
                        color: active ? _ink : const Color(0xFF8A8E94),
                      ),
                      if (badge > 0)
                        Positioned(
                          top: -5,
                          right: -8,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 4,
                              vertical: 1,
                            ),
                            constraints: const BoxConstraints(minWidth: 14),
                            decoration: BoxDecoration(
                              color: _coral,
                              borderRadius: BorderRadius.circular(7),
                            ),
                            child: Text(
                              '$badge',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 8.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    label,
                    style: TextStyle(
                      color: active ? _ink : const Color(0xFF9AA0A6),
                      fontSize: 9,
                      fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _toggleFavorite(String name) {
    setState(() {
      if (!_favorites.add(name)) {
        _favorites.remove(name);
      }
    });
  }

  void _addToCart(String name) {
    setState(() => _cartCount++);
    _toast('$name добавлено в корзину');
  }

  Future<void> _openFilters() async {
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (BuildContext sheetContext) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setSheetState) {
            return Container(
              padding: const EdgeInsets.fromLTRB(22, 12, 22, 26),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 42,
                      height: 4,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE2E5E7),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Filters',
                    style: TextStyle(
                      color: _ink,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.7,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Настройте список под себя',
                    style: TextStyle(color: Color(0xFF8A8E94), fontSize: 12.5),
                  ),
                  const SizedBox(height: 12),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    activeThumbColor: _teal,
                    title: const Text(
                      'Sort by rating',
                      style: TextStyle(
                        color: _ink,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    subtitle: const Text(
                      'Сначала блюда с высоким рейтингом',
                      style: TextStyle(
                        color: Color(0xFF8A8E94),
                        fontSize: 11.5,
                      ),
                    ),
                    value: _sortByRating,
                    onChanged: (bool value) {
                      setSheetState(() => _sortByRating = value);
                    },
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    activeThumbColor: _teal,
                    title: const Text(
                      'Only favourites',
                      style: TextStyle(
                        color: _ink,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    subtitle: const Text(
                      'Показать только избранные блюда',
                      style: TextStyle(
                        color: Color(0xFF8A8E94),
                        fontSize: 11.5,
                      ),
                    ),
                    value: _onlyFavorites,
                    onChanged: (bool value) {
                      setSheetState(() => _onlyFavorites = value);
                    },
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: FilledButton(
                      onPressed: () {
                        setState(() {});
                        Navigator.pop(sheetContext);
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: _ink,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(17),
                        ),
                      ),
                      child: const Text(
                        'Apply filters',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _toast(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}

class _MenuCard extends StatelessWidget {
  const _MenuCard({
    required this.item,
    required this.isFavorite,
    required this.onFavorite,
    required this.onAdd,
    required this.onTap,
  });

  final _MenuItem item;
  final bool isFavorite;
  final VoidCallback onFavorite;
  final VoidCallback onAdd;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                Container(
                  width: 66,
                  height: 66,
                  decoration: BoxDecoration(
                    color: item.color,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(item.icon, color: Colors.white, size: 29),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFF2D3035),
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.4,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        item.place,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFF8A8E94),
                          fontSize: 11,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Row(
                        children: [
                          const Icon(
                            Icons.star_rounded,
                            color: Color(0xFFE8A93C),
                            size: 13,
                          ),
                          const SizedBox(width: 3),
                          Text(
                            item.rating.toStringAsFixed(1),
                            style: const TextStyle(
                              color: Color(0xFF5F646A),
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            width: 3,
                            height: 3,
                            decoration: const BoxDecoration(
                              color: Color(0xFFB7BBC0),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            item.time,
                            style: const TextStyle(
                              color: Color(0xFF8A8E94),
                              fontSize: 10.5,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 6),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '\$${item.price}',
                      style: const TextStyle(
                        color: Color(0xFFEB6D78),
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 9),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        GestureDetector(
                          onTap: onFavorite,
                          behavior: HitTestBehavior.opaque,
                          child: Padding(
                            padding: const EdgeInsets.all(3),
                            child: Icon(
                              isFavorite
                                  ? Icons.favorite_rounded
                                  : Icons.favorite_border_rounded,
                              size: 17,
                              color: isFavorite
                                  ? const Color(0xFFEB6D78)
                                  : const Color(0xFFB7BBC0),
                            ),
                          ),
                        ),
                        const SizedBox(width: 5),
                        GestureDetector(
                          onTap: onAdd,
                          child: Container(
                            width: 28,
                            height: 28,
                            decoration: const BoxDecoration(
                              color: Color(0xFF2D3035),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.add_rounded,
                              color: Colors.white,
                              size: 17,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MenuItem {
  const _MenuItem({
    required this.name,
    required this.place,
    required this.price,
    required this.category,
    required this.rating,
    required this.time,
    required this.color,
    required this.icon,
  });

  final String name;
  final String place;
  final int price;
  final String category;
  final double rating;
  final String time;
  final Color color;
  final IconData icon;
}

const List<_MenuItem> _menuItems = [
  _MenuItem(
    name: 'Original Salad',
    place: 'Lovy Food',
    price: 8,
    category: 'Salads',
    rating: 4.8,
    time: '15 min',
    color: Color(0xFFF6A548),
    icon: Icons.local_dining_rounded,
  ),
  _MenuItem(
    name: 'Fresh Salad',
    place: 'Cloudy Resto',
    price: 10,
    category: 'Salads',
    rating: 4.7,
    time: '12 min',
    color: Color(0xFFD99C8A),
    icon: Icons.eco_rounded,
  ),
  _MenuItem(
    name: 'Yummie Ice Cream',
    place: 'Circlo Resto',
    price: 6,
    category: 'Desserts',
    rating: 4.9,
    time: '5 min',
    color: Color(0xFFD4B96A),
    icon: Icons.icecream_rounded,
  ),
  _MenuItem(
    name: 'Vegan Special',
    place: 'Haty Food',
    price: 11,
    category: 'Bowls',
    rating: 4.6,
    time: '18 min',
    color: Color(0xFF7DA083),
    icon: Icons.spa_rounded,
  ),
  _MenuItem(
    name: 'Mixed Pasta',
    place: 'Recto Food',
    price: 13,
    category: 'Mains',
    rating: 4.8,
    time: '20 min',
    color: Color(0xFFC9A87C),
    icon: Icons.ramen_dining_rounded,
  ),
  _MenuItem(
    name: 'Berry Smoothie',
    place: 'Sip Bar',
    price: 5,
    category: 'Drinks',
    rating: 4.7,
    time: '7 min',
    color: Color(0xFF9A83C4),
    icon: Icons.local_drink_rounded,
  ),
];
