import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../data/supabase_marketplace_service.dart';
import '../../domain/models/marketplace_book.dart';
import '../../../../core/auth/auth_middleware.dart';
import '../../../tutor/presentation/tutor_dashboard_screen.dart';
import '../../../../core/utils/error_helpers.dart';

class MarketplaceProvider extends ChangeNotifier {
  final SupabaseMarketplaceService _service = SupabaseMarketplaceService();
  
  List<MarketplaceBook> books = [];
  bool isLoading = false;
  bool isPaginating = false;
  bool hasMore = true;
  String error = '';

  int _currentPage = 0;
  final int _limit = 10;

  String searchQuery = '';
  String selectedCategory = 'All';
  String selectedSort = 'Latest';

  MarketplaceProvider() {
    loadInitialData();
  }

  Future<void> loadInitialData() async {
    isLoading = true;
    error = '';
    _currentPage = 0;
    hasMore = true;
    notifyListeners();

    try {
      print('🔄 [MarketplaceProvider] Calling loadInitialData...');
      final results = await _service.fetchBooks(
        page: _currentPage,
        limit: _limit,
        query: searchQuery,
        category: selectedCategory,
        sort: selectedSort,
      );
      print('✅ [MarketplaceProvider] Received ${results.length} books from service.');
      
      // Sync purchase and rating status
      for (var book in results) {
        final status = await _service.checkAccessStatus(book.id);
        book.isPurchased = status['full'] ?? false;
        book.isReadAllowed = status['read'] ?? false;
        book.userRating = status['rating'] as int?;
      }

      books = results;
      hasMore = results.length == _limit;
    } catch (e, stacktrace) {
      print('❌ [MarketplaceProvider] Exception in loadInitialData: $e');
      print(stacktrace);
      error = 'Failed to load books. Please try again. \nError details in console.';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadMore() async {
    if (isPaginating || !hasMore || isLoading) return;
    
    isPaginating = true;
    notifyListeners();

    try {
      _currentPage++;
      final results = await _service.fetchBooks(
        page: _currentPage,
        limit: _limit,
        query: searchQuery,
        category: selectedCategory,
        sort: selectedSort,
      );
      
      if (results.isEmpty) {
        hasMore = false;
      } else {
        // Sync purchase and rating status
        for (var book in results) {
          final status = await _service.checkAccessStatus(book.id);
          book.isPurchased = status['full'] ?? false;
          book.isReadAllowed = status['read'] ?? false;
          book.userRating = status['rating'] as int?;
        }
        books.addAll(results);
        hasMore = results.length == _limit;
      }
    } catch (e) {
      hasMore = false;
    } finally {
      isPaginating = false;
      notifyListeners();
    }
  }

  void updateSearch(String query) {
    searchQuery = query;
    loadInitialData();
  }

  void updateFilter({String? category, String? sort}) {
    if (category != null) selectedCategory = category;
    if (sort != null) selectedSort = sort;
    loadInitialData();
  }

  Future<void> handlePurchaseAction(BuildContext context, MarketplaceBook book) async {
    if (book.price == 0 || book.isPurchased || book.isReadAllowed) {
      if (book.fileUrl.isNotEmpty) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PdfViewerScreen(url: book.fileUrl),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Error: No PDF document associated with this resource.')),
        );
      }
      return;
    }

    // AUTH TRIGGER
    final isAuthenticated = await AuthMiddleware.requireAuth(context);
    if (!isAuthenticated) return;

    // ACCESS CHOICE TRIGGER (Read Online vs Full Purchase)
    final selectedAccess = await _showAccessChoice(context, book);
    if (selectedAccess == null) return;

    // PAYMENT TRIGGER
    final paymentMethod = await _showPaymentSelection(context, book, selectedAccess);
    if (paymentMethod != null) {
      final success = await _service.processPaymentAndRecordPurchase(book.id, paymentMethod, accessType: selectedAccess);
      if (success) {
        final index = books.indexWhere((b) => b.id == book.id);
        if (index != -1) {
          if (selectedAccess == 'full') {
            books[index].isPurchased = true;
            books[index].isReadAllowed = true;
          } else {
            books[index].isReadAllowed = true;
          }
          notifyListeners();
        }
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                selectedAccess == 'full' 
                  ? 'Purchase Successful! You can now download and read the book.' 
                  : 'Reading Access Unlocked! You can now read online.',
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
              ), 
              backgroundColor: Colors.green
            )
          );
        }
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text(
                'Payment verification failed. Please check your transaction or try again.',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
              ),
              backgroundColor: getErrorBackgroundColor(context),
            ),
          );
        }
      }
    }
  }

  Future<String?> _showAccessChoice(BuildContext context, MarketplaceBook book) {
    final double calculatedReadPrice = (book.price * 0.2);
    final int readPrice = calculatedReadPrice < 200 ? 200 : calculatedReadPrice.round();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return showDialog<String>(
      context: context,
      barrierDismissible: true,
      builder: (ctx) => Dialog(
        backgroundColor: isDark ? const Color(0xFF1E293B) : Colors.white,
        elevation: 20,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Choose Access Option',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Get access to "${book.title}"',
                  style: TextStyle(color: isDark ? Colors.grey[400] : Colors.grey),
                ),
                const SizedBox(height: 24),
                ListTile(
                  leading: const Icon(Icons.chrome_reader_mode_rounded, color: Colors.green, size: 32),
                  title: Text(
                    'Read Online Only',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                  ),
                  subtitle: Text(
                    'In-app reading only (low data/cost). No download.\nPay just $readPrice RWF',
                    style: TextStyle(color: isDark ? Colors.grey[400] : Colors.grey[600]),
                  ),
                  onTap: () => Navigator.pop(ctx, 'read_only'),
                ),
                Divider(color: isDark ? const Color(0xFF334155) : Colors.grey[300]),
                ListTile(
                  leading: const Icon(Icons.cloud_download_rounded, color: Colors.blue, size: 32),
                  title: Text(
                    'Full Purchase & Download',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                  ),
                  subtitle: Text(
                    'Unlimited downloads and reading.\nPay ${book.price.toInt()} RWF',
                    style: TextStyle(color: isDark ? Colors.grey[400] : Colors.grey[600]),
                  ),
                  onTap: () => Navigator.pop(ctx, 'full'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<String?> _showPaymentSelection(BuildContext context, MarketplaceBook book, String accessType) {
    final double calculatedReadPrice = (book.price * 0.2);
    final int readPrice = calculatedReadPrice < 200 ? 200 : calculatedReadPrice.round();
    final int priceToPay = accessType == 'full' ? book.price.toInt() : readPrice;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return showDialog<String>(
      context: context,
      barrierDismissible: true,
      builder: (ctx) => Dialog(
        backgroundColor: isDark ? const Color(0xFF1E293B) : Colors.white,
        elevation: 20,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Select Payment Method',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'To pay $priceToPay RWF for "${book.title}"',
                  style: TextStyle(color: isDark ? Colors.grey[400] : Colors.grey),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                ListTile(
                  leading: const Icon(Icons.phone_android, color: Colors.amber, size: 32),
                  title: Text(
                    'MTN Mobile Money',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                  ),
                  subtitle: Text(
                    'Pay quickly with Momo Pay',
                    style: TextStyle(color: isDark ? Colors.grey[400] : Colors.grey[600]),
                  ),
                  onTap: () => Navigator.pop(ctx, 'Mobile Money'),
                ),
                Divider(color: isDark ? const Color(0xFF334155) : Colors.grey[300]),
                ListTile(
                  leading: const Icon(Icons.credit_card, color: Colors.blue, size: 32),
                  title: Text(
                    'Credit/Debit Card',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                  ),
                  subtitle: Text(
                    'Secured by Stripe',
                    style: TextStyle(color: isDark ? Colors.grey[400] : Colors.grey[600]),
                  ),
                  onTap: () => Navigator.pop(ctx, 'Stripe'),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> submitRating(MarketplaceBook book, int newRating) async {
    final user = Supabase.instance.client.auth.currentUser;
    print('⭐ [MarketplaceProvider] submitRating called | User Logged In: ${user != null} | User ID: ${user?.id} | Email: ${user?.email}');
    if (user == null) {
      print('⚠️ [MarketplaceProvider] submitRating aborted because user is null.');
      return;
    }

    final double oldAvg = book.rating;
    final int oldTotal = book.totalRatings;
    final int? previousUserRating = book.userRating;

    print('📝 [MarketplaceProvider] Rating Book "${book.title}" (ID: ${book.id}) to: $newRating stars');

    if (previousUserRating == null) {
      // Brand new rating from this user
      final int newTotal = oldTotal + 1;
      final double newAvg = ((oldAvg * oldTotal) + newRating) / newTotal;
      book.totalRatings = newTotal;
      book.rating = double.parse(newAvg.toStringAsFixed(1));
    } else {
      // User is changing their existing rating
      final double newAvg = ((oldAvg * oldTotal) - previousUserRating + newRating) / oldTotal;
      book.rating = double.parse(newAvg.toStringAsFixed(1));
    }

    book.userRating = newRating;
    notifyListeners();

    final success = await _service.rateBook(book.id, newRating);
    print('✅ [MarketplaceProvider] Supabase rateBook completed: success=$success');
  }

  Future<void> removeRating(MarketplaceBook book) async {
    final user = Supabase.instance.client.auth.currentUser;
    print('⭐ [MarketplaceProvider] removeRating called | User Logged In: ${user != null} | User ID: ${user?.id} | Email: ${user?.email}');
    if (user == null) {
      print('⚠️ [MarketplaceProvider] removeRating aborted because user is null.');
      return;
    }

    final double oldAvg = book.rating;
    final int oldTotal = book.totalRatings;
    final int? previousUserRating = book.userRating;

    print('🗑️ [MarketplaceProvider] Removing rating for Book "${book.title}" (ID: ${book.id})');

    if (previousUserRating != null) {
      final int newTotal = oldTotal - 1 >= 0 ? oldTotal - 1 : 0;
      final double newAvg = newTotal > 0 ? ((oldAvg * oldTotal) - previousUserRating) / newTotal : 0.0;
      book.totalRatings = newTotal;
      book.rating = double.parse(newAvg.toStringAsFixed(1));
    }

    book.userRating = null;
    notifyListeners();

    final success = await _service.unrateBook(book.id);
    print('✅ [MarketplaceProvider] Supabase unrateBook completed: success=$success');
  }

  ThemeMode themeMode = ThemeMode.system;

  void toggleTheme(BuildContext context) {
    final currentBrightness = Theme.of(context).brightness;
    print('🌓 [MarketplaceProvider] toggleTheme called. Current Brightness: $currentBrightness');
    if (currentBrightness == Brightness.dark) {
      themeMode = ThemeMode.light;
    } else {
      themeMode = ThemeMode.dark;
    }
    notifyListeners();
    print('🌓 [MarketplaceProvider] Theme updated to: $themeMode');
  }
}
