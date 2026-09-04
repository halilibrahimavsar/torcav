// Geçmiş sekmesi ve tarihsel en iyi kanal kartı.
//
// `part of` ile bölündü: sınıflar private kalsın diye — depodaki
// heatmap_canvas bölünmesiyle aynı kalıp (051239a).
part of 'spectrum_optimization_page.dart';

class _HistoryTab extends StatefulWidget {
  final String? connectedBssid;

  const _HistoryTab({this.connectedBssid});

  @override
  State<_HistoryTab> createState() => _HistoryTabState();
}

class _HistoryTabState extends State<_HistoryTab> {
  List<ChannelRatingSample>? _samples;
  bool _loading = true;

  int? _resolveConnectedChannel(BuildContext context) {
    final bssid = widget.connectedBssid?.toUpperCase();
    if (bssid == null) return null;
    final scanState = context.read<WifiScanBloc>().state;
    if (scanState is! WifiScanLoaded) return null;
    for (final n in scanState.snapshot.networks) {
      if (n.bssid.toUpperCase() == bssid) return n.channel;
    }
    return null;
  }

  @override
  void initState() {
    super.initState();
    _reload();
  }

  Future<void> _reload() async {
    final result = await getIt<ChannelRatingRepository>().getHistory(
      limit: const Duration(days: 7),
    );
    if (mounted) {
      setState(() {
        _samples = result.getOrElse(() => []);
        _loading = false;
      });
    }
  }

  Future<void> _clearHistory() async {
    final l10n = context.l10n;
    final confirm = await showDialog<bool>(
      context: context,
      builder:
          (ctx) => AlertDialog(
            backgroundColor: Theme.of(ctx).colorScheme.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            title: Text(
              l10n.clearChannelHistoryTitle,
              style: GoogleFonts.orbitron(
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
            content: Text(
              l10n.clearChannelHistoryConfirmBody,
              style: GoogleFonts.rajdhani(fontSize: 14),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text(
                  l10n.cancel.toUpperCase(),
                  style: context.type.label,
                ),
              ),
              TextButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(
                  l10n.deleteAllLabel,
                  style: context.type.label.copyWith(
                    color: Theme.of(ctx).colorScheme.error,
                  ),
                ),
              ),
            ],
          ),
    );
    if (confirm == true) {
      await getIt<ChannelRatingRepository>().clearHistory();
      unawaited(_reload());
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    return RefreshIndicator(
      onRefresh: _reload,
      color: Theme.of(context).colorScheme.primary,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AboutSpectrumPanel(),
            if (_samples != null && _samples!.isNotEmpty)
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: _clearHistory,
                  icon: Icon(
                    Icons.delete_sweep_rounded,
                    size: 16,
                    color: Theme.of(context).colorScheme.error,
                  ),
                  label: Text(
                    context.l10n.clearHistoryAction,
                    style: context.type.label.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                ),
              ),
            const SizedBox(height: 8),
            StaggeredEntry(
              child: ChannelHistoryChart(
                samples: _samples ?? [],
                connectedChannel: _resolveConnectedChannel(context),
              ),
            ),
            if (_samples != null && _samples!.isNotEmpty) ...[
              const SizedBox(height: 24),
              Row(
                children: [
                  Icon(
                    Icons.access_time_rounded,
                    color: Theme.of(context).colorScheme.primary,
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    context.l10n.hourlyHeatmapTitle,
                    style: GoogleFonts.orbitron(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              HourOfDayHeatmap(samples: _samples!),
            ],
          ],
        ),
      ),
    );
  }
}

// ── Band view (per-band content rendered inside each tab) ─────────────
