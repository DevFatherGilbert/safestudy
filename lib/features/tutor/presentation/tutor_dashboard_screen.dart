import 'dart:convert';
import 'dart:typed_data';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart' as quill;
import 'package:url_launcher/url_launcher.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../../auth/presentation/views/login_view.dart';
import '../data/models/tutor_book.dart';
import '../data/services/book_service.dart';

enum BookSort { latest, highDownloads, topRated }

class TutorBookDashboardScreen extends StatefulWidget {
  const TutorBookDashboardScreen({super.key});

  @override
  State<TutorBookDashboardScreen> createState() => _TutorBookDashboardScreenState();
}

class _TutorBookDashboardScreenState extends State<TutorBookDashboardScreen> {
  final BookService _bookService = BookService();
  final TextEditingController _searchController = TextEditingController();

  List<TutorBook> _allBooks = [];
  List<TutorBook> _filteredBooks = [];
  bool _isLoading = true;
  String _errorMessage = '';
  String _searchQuery = '';
  BookSort _currentSort = BookSort.latest;
  int _totalDownloads = 0;
  int _totalReads = 0;
  double _averageRating = 0.0;

  @override
  void initState() {
    super.initState();
    _refreshDashboard();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _refreshDashboard() async {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      final books = await _bookService.fetchMyBooks();
      if (!mounted) return;
      setState(() {
        _allBooks = books;
        _applyFiltersAndSorting();
        _calculateMetrics();
      });
    } catch (error) {
      if (!mounted) return;
      setState(() => _errorMessage = error.toString().replaceAll('Exception:', '').trim());
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _calculateMetrics() {
    if (_allBooks.isEmpty) {
      _totalDownloads = 0;
      _totalReads = 0;
      _averageRating = 0.0;
      return;
    }

    _totalDownloads = _allBooks.fold(0, (sum, item) => sum + item.downloads);
    _totalReads = _allBooks.fold(0, (sum, item) => sum + item.reads);
    final totalScore = _allBooks.fold<double>(0.0, (sum, item) => sum + item.rating);
    _averageRating = totalScore / _allBooks.length;
  }

  void _updateSearchQuery(String value) {
    final query = value.trim();
    if (query == _searchQuery) return;
    setState(() {
      _searchQuery = query;
      _applyFiltersAndSorting();
    });
  }

  void _applyFiltersAndSorting() {
    final query = _searchQuery.toLowerCase();
    final results = _allBooks.where((book) {
      if (query.isEmpty) return true;
      return book.title.toLowerCase().contains(query) || book.description.toLowerCase().contains(query);
    }).toList();

    switch (_currentSort) {
      case BookSort.highDownloads:
        results.sort((a, b) => b.downloads.compareTo(a.downloads));
        break;
      case BookSort.topRated:
        results.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      case BookSort.latest:
        results.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        break;
    }

    _filteredBooks = results;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F172A) : const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: Text('Book Management', style: TextStyle(fontWeight: FontWeight.w700, color: isDark ? Colors.white : Colors.black87)),
        backgroundColor: isDark ? const Color(0xFF1E293B) : Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        actions: [
          IconButton(
            icon: Icon(Icons.refresh_rounded, color: isDark ? Colors.white : Colors.black87),
            onPressed: _refreshDashboard,
          ),
          IconButton(
            icon: Icon(Icons.logout_rounded, color: isDark ? Colors.white : Colors.black87),
            onPressed: () async {
              await Supabase.instance.client.auth.signOut();
              if (context.mounted) {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => const LoginView()),
                  (route) => false,
                );
              }
            },
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _errorMessage.isNotEmpty
              ? _buildErrorWidget()
              : CustomScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    SliverToBoxAdapter(child: _buildMetricOverviewGrid(isDark)),
                    SliverToBoxAdapter(child: _buildFilterControlRow(isDark)),
                    if (_filteredBooks.isEmpty)
                      SliverToBoxAdapter(child: _buildEmptyStateWidget(isDark))
                    else
                      SliverPadding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        sliver: SliverList(
                          delegate: SliverChildBuilderDelegate(
                            (context, index) {
                              final book = _filteredBooks[index];
                              return _BookCardItem(
                                book: book,
                                onEdit: () => _openUpsertFormBottomSheet(book: book),
                                onDelete: () => _confirmDeletion(book.id),
                                onSimulateDownload: () async {
                                  await _bookService.incrementDownloads(book.id, book.downloads);
                                  await _refreshDashboard();
                                },
                                onSimulateRead: () async {
                                  await _bookService.incrementReads(book.id, book.reads);
                                  await _refreshDashboard();
                                },
                              );
                            },
                            childCount: _filteredBooks.length,
                          ),
                        ),
                      ),
                    const SliverToBoxAdapter(child: SizedBox(height: 80)),
                  ],
                ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openUpsertFormBottomSheet(),
        backgroundColor: const Color(0xFF2563EB),
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Publish Material', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
      ),
    );
  }

  Widget _buildMetricOverviewGrid(bool isDark) {
    return Container(
      color: isDark ? const Color(0xFF1E293B) : Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
      child: Row(
        children: [
          Expanded(child: _buildStatItem('Total Downloads', _totalDownloads.toString(), Icons.file_download_outlined, const Color(0xFF2563EB), isDark)),
          const SizedBox(width: 12),
          Expanded(child: _buildStatItem('Total Reads', _totalReads.toString(), Icons.menu_book_rounded, const Color(0xFF16A34A), isDark)),
          const SizedBox(width: 12),
          Expanded(child: _buildStatItem('Avg Rating', '${_averageRating.toStringAsFixed(1)} ★', Icons.star_outline_rounded, const Color(0xFFD97706), isDark)),
        ],
      ),
    );
  }

  Widget _buildStatItem(String title, String value, IconData icon, Color color, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF0F172A) : const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: color),
              const SizedBox(width: 6),
              Expanded(child: Text(title, style: TextStyle(fontSize: 11, color: isDark ? Colors.grey[400] : const Color(0xFF64748B), fontWeight: FontWeight.w500))),
            ],
          ),
          const SizedBox(height: 8),
          Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: isDark ? Colors.white : const Color(0xFF0F172A))),
        ],
      ),
    );
  }

  Widget _buildFilterControlRow(bool isDark) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _searchController,
              onChanged: _updateSearchQuery,
              style: TextStyle(color: isDark ? Colors.white : Colors.black87),
              decoration: InputDecoration(
                hintText: 'Search publications...',
                hintStyle: TextStyle(color: isDark ? Colors.grey[500] : Colors.grey[400]),
                prefixIcon: Icon(Icons.search_rounded, size: 20, color: isDark ? Colors.grey[400] : Colors.grey[600]),
                fillColor: isDark ? const Color(0xFF1E293B) : Colors.white,
                filled: true,
                contentPadding: EdgeInsets.zero,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.blueAccent, width: 2),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1E293B) : Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0)),
            ),
            child: DropdownButton<BookSort>(
              value: _currentSort,
              underline: const SizedBox(),
              icon: Icon(Icons.tune_rounded, size: 18, color: isDark ? Colors.white : Colors.black87),
              style: TextStyle(fontSize: 13, color: isDark ? Colors.white : const Color(0xFF334155), fontWeight: FontWeight.w500),
              dropdownColor: isDark ? const Color(0xFF1E293B) : Colors.white,
              items: const [
                DropdownMenuItem(value: BookSort.latest, child: Text('Latest Uploads')),
                DropdownMenuItem(value: BookSort.highDownloads, child: Text('Most Downloaded')),
                DropdownMenuItem(value: BookSort.topRated, child: Text('Highest Rated')),
              ],
              onChanged: (sortMode) {
                if (sortMode == null) return;
                setState(() {
                  _currentSort = sortMode;
                  _applyFiltersAndSorting();
                });
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyStateWidget(bool isDark) {
    return Padding(
      padding: const EdgeInsets.all(40.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: isDark ? const Color(0xFF1E293B) : const Color(0xFFEFF6FF), shape: BoxShape.circle),
            child: Icon(Icons.auto_stories_outlined, size: 40, color: isDark ? Colors.blueAccent : const Color(0xFF2563EB)),
          ),
          const SizedBox(height: 16),
          Text('No Educational Books Found', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: isDark ? Colors.white : const Color(0xFF1E293B))),
          const SizedBox(height: 6),
          Text(
            'Get started by adding your syllabus copies, structural notes, or homework guides.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: isDark ? Colors.grey[400] : const Color(0xFF64748B)),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorWidget() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline_rounded, color: Colors.redAccent, size: 40),
            const SizedBox(height: 12),
            Text(_errorMessage, textAlign: TextAlign.center, style: TextStyle(color: isDark ? Colors.grey[300] : const Color(0xFF64748B))),
            const SizedBox(height: 16),
            FilledButton(onPressed: _refreshDashboard, child: const Text('Try Again')),
          ],
        ),
      ),
    );
  }

  void _confirmDeletion(String id) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: isDark ? const Color(0xFF1E293B) : Colors.white,
        title: Text('Delete Publication?', style: TextStyle(color: isDark ? Colors.white : Colors.black87)),
        content: Text(
          'This will permanently delete this book configuration from the client ecosystem. This action cannot be reversed.',
          style: TextStyle(color: isDark ? Colors.grey[300] : Colors.black87),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Cancel', style: TextStyle(color: isDark ? Colors.grey[400] : Colors.grey[700])),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(ctx);
              try {
                await _bookService.deleteBook(id);
                if (!mounted) return;
                await _refreshDashboard();
              } catch (error) {
                if (!mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error.toString())));
              }
            },
            child: const Text('Remove', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _openUpsertFormBottomSheet({TutorBook? book}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: isDark ? const Color(0xFF1E293B) : Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
      builder: (ctx) => _UpsertBookFormModal(
        book: book,
        onSave: () {
          Navigator.pop(ctx);
          _refreshDashboard();
        },
      ),
    );
  }
}

class _BookCardItem extends StatefulWidget {
  final TutorBook book;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onSimulateDownload;
  final VoidCallback onSimulateRead;

  const _BookCardItem({
    required this.book,
    required this.onEdit,
    required this.onDelete,
    required this.onSimulateDownload,
    required this.onSimulateRead,
  });

  @override
  State<_BookCardItem> createState() => _BookCardItemState();
}

class _BookCardItemState extends State<_BookCardItem> {
  quill.QuillController? _descriptionController;
  FocusNode? _descFocusNode;
  ScrollController? _descScrollController;

  @override
  void initState() {
    super.initState();
    _descriptionController = _createDescriptionController(widget.book.description);
    if (_descriptionController != null) {
      _descFocusNode = FocusNode();
      _descScrollController = ScrollController();
    }
  }

  @override
  void didUpdateWidget(covariant _BookCardItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.book.description != widget.book.description) {
      _descriptionController?.dispose();
      _descFocusNode?.dispose();
      _descScrollController?.dispose();
      _descriptionController = _createDescriptionController(widget.book.description);
      if (_descriptionController != null) {
        _descFocusNode = FocusNode();
        _descScrollController = ScrollController();
      } else {
        _descFocusNode = null;
        _descScrollController = null;
      }
    }
  }

  @override
  void dispose() {
    _descriptionController?.dispose();
    _descFocusNode?.dispose();
    _descScrollController?.dispose();
    super.dispose();
  }

  quill.QuillController? _createDescriptionController(String? rawDescription) {
    if (rawDescription == null || rawDescription.trim().isEmpty) {
      return null;
    }

    try {
      final decoded = jsonDecode(rawDescription);
      // quill.Document.fromJson accepts a List (delta) or a Delta-Map; handle both
      if (decoded is List || decoded is Map<String, dynamic>) {
        final document = quill.Document.fromJson(decoded);
        return quill.QuillController(document: document, selection: const TextSelection.collapsed(offset: 0), readOnly: true);
      }
    } catch (_) {
      return null;
    }
    return null;
  }

  Future<void> _openPdf() async {
    final fileUrl = widget.book.fileUrl;
    if (fileUrl == null) return;

    Uri? uri;
    try {
      uri = Uri.tryParse(fileUrl);
    } catch (_) {
      uri = null;
    }

    if (uri == null) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Invalid file URL.')));
      return;
    }

    // Prefer launching externally; if that fails for an http(s) URL, fall back to internal PDF viewer
    try {
      final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (launched) return;
    } catch (_) {
      // ignore and try fallback for http(s)
    }

    if (uri.scheme == 'http' || uri.scheme == 'https') {
      if (mounted) Navigator.of(context).push(MaterialPageRoute(builder: (_) => PdfViewerScreen(url: fileUrl)));
      return;
    }

    if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Unable to open PDF.')));
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E293B) : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0)),
        boxShadow: isDark
            ? []
            : const [
                BoxShadow(color: Color(0x050F172A), blurRadius: 8, offset: Offset(0, 4)),
              ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 72,
                  height: 96,
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF0F172A) : Colors.grey[200],
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: (widget.book.coverImageUrl != null && widget.book.coverImageUrl!.isNotEmpty)
                      ? Image.network(
                          widget.book.coverImageUrl!,
                          width: 72,
                          height: 96,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Center(
                              child: Icon(Icons.book, size: 40, color: isDark ? Colors.grey[600] : Colors.grey),
                            );
                          },
                        )
                      : Center(
                          child: Icon(Icons.book, size: 40, color: isDark ? Colors.grey[600] : Colors.grey),
                        ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              widget.book.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: isDark ? Colors.white : const Color(0xFF0F172A)),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            widget.book.price == 0 ? 'FREE' : '${widget.book.price.toStringAsFixed(0)} RWF',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              color: widget.book.price == 0 ? const Color(0xFF16A34A) : const Color(0xFF2563EB),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      _buildDescriptionSection(isDark),
                      if (widget.book.fileUrl != null) ...[
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: isDark ? const Color(0xFF0F172A) : const Color(0xFFF1F5F9),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0)),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.picture_as_pdf, color: Colors.red),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  'PDF Material Attached',
                                  style: TextStyle(fontWeight: FontWeight.w600, color: isDark ? Colors.white : Colors.black87),
                                ),
                              ),
                              TextButton.icon(
                                onPressed: _openPdf,
                                icon: const Icon(Icons.open_in_new, size: 18),
                                label: const Text('Open', style: TextStyle(fontSize: 12)),
                              ),
                            ],
                          ),
                        ),
                      ],
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          const Icon(Icons.star_rounded, size: 16, color: Color(0xFFD97706)),
                          const SizedBox(width: 4),
                          Text(widget.book.rating.toStringAsFixed(1), style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: isDark ? Colors.white : const Color(0xFF1E293B))),
                          Text(' (${widget.book.totalRatings})', style: TextStyle(fontSize: 12, color: isDark ? Colors.grey[400] : const Color(0xFF94A3B8))),
                          const SizedBox(width: 12),
                          Icon(Icons.file_download_outlined, size: 14, color: isDark ? Colors.grey[400] : const Color(0xFF64748B)),
                          const SizedBox(width: 4),
                          Text('${widget.book.downloads} dl', style: TextStyle(fontSize: 12, color: isDark ? Colors.grey[400] : const Color(0xFF64748B))),
                          const SizedBox(width: 12),
                          Icon(Icons.visibility_outlined, size: 14, color: isDark ? Colors.grey[400] : const Color(0xFF64748B)),
                          const SizedBox(width: 4),
                          Text('${widget.book.reads} reads', style: TextStyle(fontSize: 12, color: isDark ? Colors.grey[400] : const Color(0xFF64748B))),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Divider(height: 1, color: isDark ? const Color(0xFF334155) : const Color(0xFFF1F5F9)),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            color: isDark ? const Color(0xFF1E293B) : const Color(0xFFFAFAFA),
            child: Row(
              children: [
                TextButton.icon(
                  onPressed: widget.onSimulateRead,
                  icon: const Icon(Icons.menu_book, size: 14),
                  label: const Text('Read', style: TextStyle(fontSize: 12)),
                  style: TextButton.styleFrom(foregroundColor: isDark ? Colors.grey[300] : const Color(0xFF64748B)),
                ),
                TextButton.icon(
                  onPressed: widget.onSimulateDownload,
                  icon: const Icon(Icons.download, size: 14),
                  label: const Text('Download', style: TextStyle(fontSize: 12)),
                  style: TextButton.styleFrom(foregroundColor: isDark ? Colors.grey[300] : const Color(0xFF64748B)),
                ),
                const Spacer(),
                IconButton(
                  icon: Icon(Icons.edit_outlined, size: 18, color: isDark ? Colors.grey[300] : const Color(0xFF475569)),
                  onPressed: widget.onEdit,
                  tooltip: 'Modify structural settings',
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline_rounded, size: 18, color: Color(0xFFEF4444)),
                  onPressed: widget.onDelete,
                  tooltip: 'Purge item record',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDescriptionSection(bool isDark) {
    if (_descriptionController != null) {
      // Read-only, bounded quill preview with its own scroll controller
      return SizedBox(
        height: 90,
        child: quill.QuillEditor(
          controller: _descriptionController!,
          focusNode: _descFocusNode ?? FocusNode(),
          scrollController: _descScrollController ?? ScrollController(),
          config: quill.QuillEditorConfig(
            autoFocus: false,
            padding: EdgeInsets.zero,
            expands: false,
            scrollable: true,
          ),
        ),
      );
    }

    if (widget.book.description.trim().isEmpty) {
      return Text('No description available', style: TextStyle(color: isDark ? Colors.grey[500] : const Color(0xFF64748B)));
    }

    return Text(
      widget.book.description,
      maxLines: 3,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(color: isDark ? Colors.grey[300] : const Color(0xFF475569)),
    );
  }
}

class _UpsertBookFormModal extends StatefulWidget {
  final TutorBook? book;
  final VoidCallback onSave;

  const _UpsertBookFormModal({this.book, required this.onSave});

  @override
  State<_UpsertBookFormModal> createState() => _UpsertBookFormModalState();
}

class _UpsertBookFormModalState extends State<_UpsertBookFormModal> {
  final _formKey = GlobalKey<FormState>();
  final BookService _bookService = BookService();
  late final TextEditingController _titleController;
  late final quill.QuillController _quillController;
  late final FocusNode _modalFocusNode;
  late final ScrollController _modalScrollController;
  late final TextEditingController _priceController;
  Uint8List? _selectedCoverBytes;
  String? _selectedCoverName;
  Uint8List? _selectedFileBytes;
  String? _selectedFileName;
  bool _isSaving = false;
  String _selectedCategory = 'Math';

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.book?.title ?? '');
    _quillController = _createEditorController(widget.book?.description);
    _modalFocusNode = FocusNode();
    _modalScrollController = ScrollController();
    _priceController = TextEditingController(text: widget.book?.price.toStringAsFixed(0) ?? '');
    _selectedCategory = widget.book?.category ?? 'Math';
  }

  quill.QuillController _createEditorController(String? rawDescription) {
    if (rawDescription == null || rawDescription.trim().isEmpty) {
      return quill.QuillController.basic();
    }

    try {
      final decoded = jsonDecode(rawDescription);
      if (decoded is List || decoded is Map<String, dynamic>) {
        return quill.QuillController(
          document: quill.Document.fromJson(decoded),
          selection: const TextSelection.collapsed(offset: 0),
        );
      }
    } catch (_) {
      // Fall back to an empty editor if the saved description is invalid.
    }

    return quill.QuillController.basic();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _quillController.dispose();
    _modalFocusNode.dispose();
    _modalScrollController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  Future<void> _processFormSubmission() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    try {
      String? fileUrl = widget.book?.fileUrl;
      String? coverUrl = widget.book?.coverImageUrl;

      if (_selectedFileBytes != null && _selectedFileName != null) {
        final uploadedUrl = await _bookService.uploadBookFile(_selectedFileName!, _selectedFileBytes!);
        if (uploadedUrl != null) {
          fileUrl = uploadedUrl;
        } else {
          throw Exception('PDF upload failed. Please try again.');
        }
      }

      if (_selectedCoverBytes != null && _selectedCoverName != null) {
        final uploadedCover = await _bookService.uploadCoverImage(_selectedCoverName!, _selectedCoverBytes!);
        if (uploadedCover != null) {
          coverUrl = uploadedCover;
        } else {
          throw Exception('Cover image upload failed. Please try again.');
        }
      }

      final freshBookData = TutorBook(
        id: widget.book?.id ?? '',
        tutorId: widget.book?.tutorId ?? _bookService.currentUserId,
        title: _titleController.text.trim(),
        description: jsonEncode(_quillController.document.toDelta().toJson()),
        price: double.tryParse(_priceController.text.trim()) ?? 0,
        coverImageUrl: coverUrl,
        fileUrl: fileUrl,
        rating: widget.book?.rating ?? 0.0,
        totalRatings: widget.book?.totalRatings ?? 0,
        downloads: widget.book?.downloads ?? 0,
        reads: widget.book?.reads ?? 0,
        category: _selectedCategory,
        createdAt: widget.book?.createdAt ?? DateTime.now(),
      );

      if (widget.book == null) {
        await _bookService.createBook(freshBookData);
      } else {
        await _bookService.updateBook(widget.book!.id, freshBookData);
      }

      widget.onSave();
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error saving changes: $error'),
          backgroundColor: Colors.redAccent,
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final currentFileLabel = _selectedFileName ?? (widget.book?.fileUrl != null ? 'Keep existing PDF or upload a new one' : 'Choose PDF');

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 20, 16, MediaQuery.of(context).viewInsets.bottom + 24),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.book == null ? 'Publish New Material' : 'Edit Book Details',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: isDark ? Colors.white : const Color(0xFF0F172A)),
                  ),
                  if (_isSaving) const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2))
                ],
              ),
              const SizedBox(height: 20),
              Text('Book Title', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: isDark ? Colors.grey[300] : const Color(0xFF334155))),
              const SizedBox(height: 6),
              TextFormField(
                controller: _titleController,
                textCapitalization: TextCapitalization.sentences,
                enabled: !_isSaving,
                style: TextStyle(color: isDark ? Colors.white : Colors.black87),
                decoration: InputDecoration(
                  hintText: 'e.g., Physics Advanced Summary Notes',
                  hintStyle: TextStyle(color: isDark ? Colors.grey[500] : Colors.grey[400]),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0)),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.blueAccent, width: 2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().length < 3) {
                    return 'Title must be at least 3 characters long';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              Text('Description / Syllabus Coverage', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: isDark ? Colors.grey[300] : const Color(0xFF334155))),
              const SizedBox(height: 10),
              Container(
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF0F172A) : Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0)),
                ),
                child: Column(
                  children: [
                    quill.QuillSimpleToolbar(controller: _quillController),
                    const Divider(height: 1),
                    SizedBox(
                      height: 220,
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: quill.QuillEditor(
                          controller: _quillController,
                          focusNode: _modalFocusNode,
                          scrollController: _modalScrollController,
                          config: quill.QuillEditorConfig(
                            autoFocus: false,
                            padding: EdgeInsets.zero,
                            expands: false,
                            scrollable: true,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text('Cover Image', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: isDark ? Colors.grey[300] : const Color(0xFF334155))),
              const SizedBox(height: 6),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _isSaving
                          ? null
                          : () async {
                              final result = await FilePicker.platform.pickFiles(
                                type: FileType.image,
                                withData: true,
                              );
                              if (result != null && result.files.isNotEmpty && result.files.first.bytes != null) {
                                setState(() {
                                    _selectedCoverBytes = result.files.first.bytes;
                                    _selectedCoverName = result.files.first.name;
                                });
                              }
                            },
                      icon: const Icon(Icons.photo),
                      label: Text(_selectedCoverName ?? (widget.book?.coverImageUrl != null ? 'Keep existing cover or pick new' : 'Choose cover image')),
                    ),
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    width: 72,
                    height: 96,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: _selectedCoverBytes != null
                          ? Image.memory(_selectedCoverBytes!, fit: BoxFit.cover)
                          : (widget.book?.coverImageUrl != null
                              ? Image.network(widget.book!.coverImageUrl!, fit: BoxFit.cover, errorBuilder: (_, __, ___) => const ColoredBox(color: Color(0xFFE2E8F0)))
                              : ColoredBox(color: isDark ? const Color(0xFF0F172A) : const Color(0xFFF1F5F9))),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text('Book File (PDF)', style: TextStyle(fontWeight: FontWeight.w600, color: isDark ? Colors.grey[300] : Colors.black87)),
              const SizedBox(height: 6),
              ElevatedButton.icon(
                onPressed: _isSaving
                    ? null
                    : () async {
                        final result = await FilePicker.platform.pickFiles(
                          type: FileType.custom,
                          allowedExtensions: ['pdf'],
                          withData: true,
                        );
                        if (result != null && result.files.isNotEmpty) {
                          setState(() {
                            _selectedFileBytes = result.files.first.bytes;
                            _selectedFileName = result.files.first.name;
                          });
                        }
                      },
                icon: const Icon(Icons.upload_file),
                label: Text(currentFileLabel),
              ),
              const SizedBox(height: 16),
              Text('Listing Price (RWF)', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: isDark ? Colors.grey[300] : const Color(0xFF334155))),
              const SizedBox(height: 6),
              TextFormField(
                controller: _priceController,
                keyboardType: TextInputType.number,
                enabled: !_isSaving,
                style: TextStyle(color: isDark ? Colors.white : Colors.black87),
                decoration: InputDecoration(
                  hintText: 'Enter 0 to list this resource for Free',
                  hintStyle: TextStyle(color: isDark ? Colors.grey[500] : Colors.grey[400]),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0)),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.blueAccent, width: 2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) return 'Specify numeric value';
                  final parseCheck = num.tryParse(value.trim());
                  if (parseCheck == null || parseCheck < 0) return 'Enter a valid non-negative number';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              Text('Category', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: isDark ? Colors.grey[300] : const Color(0xFF334155))),
              const SizedBox(height: 6),
              DropdownButtonFormField<String>(
                value: _selectedCategory,
                dropdownColor: isDark ? const Color(0xFF1E293B) : Colors.white,
                style: TextStyle(color: isDark ? Colors.white : Colors.black87),
                items: const [
                  DropdownMenuItem(value: 'Math', child: Text('Math')),
                  DropdownMenuItem(value: 'Science', child: Text('Science')),
                  DropdownMenuItem(value: 'Languages', child: Text('Languages')),
                  DropdownMenuItem(value: 'History', child: Text('History')),
                ],
                onChanged: _isSaving
                    ? null
                    : (val) {
                        if (val != null) {
                          setState(() {
                            _selectedCategory = val;
                          });
                        }
                      },
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0)),
                  ),
                  focusedBorder: const OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blueAccent, width: 2),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: FilledButton(
                  onPressed: _isSaving ? null : _processFormSubmission,
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF2563EB),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text(widget.book == null ? 'Complete Publication' : 'Save Changes', style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PdfViewerScreen extends StatefulWidget {
  final String url;

  const PdfViewerScreen({super.key, required this.url});

  @override
  State<PdfViewerScreen> createState() => _PdfViewerScreenState();
}

class _PdfViewerScreenState extends State<PdfViewerScreen> {
  Uint8List? _pdfBytes;
  String? _errorMessage;
  bool _isLoading = true;
  double _downloadProgress = 0.0;

  @override
  void initState() {
    super.initState();
    _downloadPdf();
  }

  Future<void> _downloadPdf() async {
    if (widget.url.isEmpty) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'Invalid PDF URL.';
      });
      return;
    }

    if (kIsWeb) {
      // On Web, native HttpClient is not supported and will throw.
      // We gracefully allow SfPdfViewer.network to load the PDF directly.
      setState(() {
        _isLoading = false;
      });
      return;
    }

    try {
      setState(() {
        _isLoading = true;
        _errorMessage = null;
        _downloadProgress = 0.0;
        _pdfBytes = null;
      });

      print('🚀 [PdfViewerScreen] Downloading PDF from: ${widget.url}');
      final client = HttpClient();
      
      // Setup connection timeout
      client.connectionTimeout = const Duration(seconds: 15);
      
      final request = await client.getUrl(Uri.parse(widget.url));
      final response = await request.close();

      if (response.statusCode != 200) {
        throw Exception('Server returned status code: ${response.statusCode}');
      }

      final bytes = <int>[];
      final contentLength = response.contentLength;
      var downloadedBytes = 0;

      await for (var chunk in response) {
        bytes.addAll(chunk);
        downloadedBytes += chunk.length;
        if (contentLength > 0) {
          setState(() {
            _downloadProgress = downloadedBytes / contentLength;
          });
        }
      }

      setState(() {
        _pdfBytes = Uint8List.fromList(bytes);
        _isLoading = false;
      });
      print('✅ [PdfViewerScreen] Download completed successfully. Total bytes: ${bytes.length}');
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = e.toString();
      });
      print('❌ [PdfViewerScreen] Error downloading PDF: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F172A) : Colors.white,
      appBar: AppBar(
        title: Text('Reading Book', style: TextStyle(color: isDark ? Colors.white : Colors.black87)),
        backgroundColor: isDark ? const Color(0xFF1E293B) : Colors.white,
        iconTheme: IconThemeData(color: isDark ? Colors.white : Colors.black87),
        actions: [
          if (widget.url.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.open_in_browser_rounded),
              tooltip: 'Open in Browser',
              onPressed: () async {
                final uri = Uri.parse(widget.url);
                await launchUrl(uri, mode: LaunchMode.externalApplication);
              },
            ),
        ],
      ),
      body: Stack(
        children: [
          if (kIsWeb)
            SfPdfViewer.network(
              widget.url,
              onDocumentLoadFailed: (details) {
                setState(() {
                  _errorMessage = 'Browser CORS restriction: This server bucket restricts direct cross-origin access on Web. Please click the "Open in Browser" button to view and read it instantly!';
                });
                print('❌ [PdfViewerScreen] SfPdfViewer web load failed: ${details.description}');
              },
            )
          else if (_pdfBytes != null)
            SfPdfViewer.memory(
              _pdfBytes!,
              onDocumentLoadFailed: (details) {
                setState(() {
                  _errorMessage = details.description;
                });
                print('❌ [PdfViewerScreen] SfPdfViewer memory load failed: ${details.description}');
              },
            ),
          if (_isLoading && !kIsWeb)
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(
                      value: _downloadProgress > 0 ? _downloadProgress : null,
                      backgroundColor: isDark ? Colors.white12 : Colors.black12,
                      valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF2563EB)),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      _downloadProgress > 0 
                          ? 'Downloading publication: ${(_downloadProgress * 100).toInt()}%'
                          : 'Connecting to secure stream...',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: isDark ? Colors.grey[300] : Colors.grey[700],
                      ),
                    ),
                    if (_downloadProgress > 0) ...[
                      const SizedBox(height: 12),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: _downloadProgress,
                          backgroundColor: isDark ? Colors.white12 : Colors.black12,
                          valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF10B981)),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          if (_errorMessage != null && !_isLoading)
            Center(
              child: Padding(
                padding: const EdgeInsets.all(32.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF7F1D1D).withOpacity(0.2) : const Color(0xFFFEF2F2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.error_outline_rounded,
                        color: Colors.redAccent,
                        size: 48,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Failed to Load Document',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : const Color(0xFF0F172A),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _errorMessage ?? 'An error occurred while opening this PDF.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: isDark ? Colors.grey[400] : Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 24),
                    FilledButton.icon(
                      onPressed: () async {
                        final uri = Uri.parse(widget.url);
                        await launchUrl(uri, mode: LaunchMode.externalApplication);
                      },
                      icon: const Icon(Icons.open_in_browser_rounded),
                      label: const Text('Open in Browser / External Viewer'),
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFF2563EB),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: _downloadPdf,
                      child: const Text('Try Again'),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
