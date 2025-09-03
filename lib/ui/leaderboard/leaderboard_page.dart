import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sport_app/common/background_lines.dart';
import 'package:sport_app/bloc/leaderboard_bloc.dart';
import 'package:sport_app/bloc/leaderboard_event.dart';
import 'package:sport_app/bloc/leaderboard_state.dart';
import 'package:sport_app/di/service_locator.dart';
import 'package:sport_app/models/leaderboard_player.dart';
import 'package:sport_app/models/podium_player.dart';
import 'package:sport_app/repository/leaderboard_repositorya_interface.dart';
import 'package:sport_app/ui/leaderboard/category_filter_widget.dart';
import 'package:sport_app/ui/leaderboard/info_widget.dart';
import 'package:sport_app/ui/leaderboard/period_filter_widget.dart';
import 'package:sport_app/ui/leaderboard/region_filter_widget.dart';
import 'package:sport_app/ui/leaderboard/sport_filter_widget.dart';

class LeaderboardPage extends StatefulWidget {
  const LeaderboardPage({super.key});

  @override
  State<LeaderboardPage> createState() => _LeaderboardPageState();
}

class _LeaderboardPageState extends State<LeaderboardPage> {
  final GlobalKey _key = GlobalKey();
  final GlobalKey _cardKey = GlobalKey();
  final GlobalKey _filterKey = GlobalKey();
  final GlobalKey _podiumKey = GlobalKey();

  double _minChildSize = 0.1;
  double _maxChildSize = 0.9;

  void _calculateSizes() {
    final RenderBox? screenBox =
        _key.currentContext?.findRenderObject() as RenderBox?;
    final RenderBox? cardBox =
        _cardKey.currentContext?.findRenderObject() as RenderBox?;
    final RenderBox? filterBox =
        _filterKey.currentContext?.findRenderObject() as RenderBox?;
    final RenderBox? podiumBox =
        _podiumKey.currentContext?.findRenderObject() as RenderBox?;

    if (screenBox != null &&
        cardBox != null &&
        filterBox != null &&
        podiumBox != null) {
      final screenHeight = screenBox.size.height;
      final cardHeight = cardBox.size.height;
      final filterHeight = filterBox.size.height;
      final podiumHeight = podiumBox.size.height;

      setState(() {
        _minChildSize = (screenHeight - (cardHeight + filterHeight + podiumHeight) ) / screenHeight;
        _maxChildSize = (screenHeight - filterHeight) / screenHeight;

        if (_maxChildSize > 0.95) _maxChildSize = 0.95;
        if (_minChildSize < 0.1) _minChildSize = 0.1;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LeaderboardBloc(
        repository: ServiceLocator().get<LeaderboardRepositoryInterface>(),
      )
        ..add(const LoadLeaderboard())
        ..add(const LoadCurrentUser()),
      child: BlocBuilder<LeaderboardBloc, LeaderboardState>(
        builder: (context, state) {
          WidgetsBinding.instance.addPostFrameCallback((_) => _calculateSizes());          
          return Scaffold(
            appBar: _buildAppBar(context, state),
            backgroundColor: Theme.of(context).colorScheme.primary,
            body: Stack(
              children: [
                CustomPaint(
                  size: Size(MediaQuery.of(context).size.width, 200),
                  painter: BackgroundLinesPainter(),
                ),
                Stack(
                  children: [
                    Column(
                      key: _key,
                      children: [
                        _buildFiltersSection(context, state),
                        _buildUserProfileSection(context, state),
                        const SizedBox(height: 16),
                        _buildPodiumSection(context, state),
                      ],
                    ),
                  ],
                ),
                _buildDraggableScrollableSheet(context, state),
              ],
            ),
          );
        },
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, LeaderboardState state) {
    return AppBar(
      centerTitle: true,
      leading: IconButton(
        onPressed: () => Navigator.pop(context),
        icon: Icon(
          Icons.arrow_back_ios_new_sharp,
          color: Theme.of(context).colorScheme.onPrimary,
          size: 20,
        ),
      ),
      backgroundColor: const Color(0xFF7A5AF8),
      title: InkWell(
        onTap: () async {
          final result = await PeriodFilterWidget.show(
            context: context,
            title: 'Periode',
            items: state.periodItems,
            selectedValue: state.selectedPeriod,
          );

          if (result != null && context.mounted) {
            context.read<LeaderboardBloc>().add(FilterChanged(
                  sport: state.selectedSport,
                  category: state.selectedCategory,
                  region: state.selectedRegion,
                  period: result,
                ));
          }
        },
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              state.selectedPeriod?.label ?? 'Current Season',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
            ),
            const SizedBox(width: 4),
            Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.onPrimary,
                borderRadius: BorderRadius.circular(100),
              ),
              child: Icon(
                Icons.arrow_drop_down_rounded,
                size: 16,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ],
        ),
      ),
      actions: [
        InkWell(
          onTap: () {
            InfoWidget().show(
              context: context,
              title: 'Cara Mendapatkan Point',
            );
          },
          child: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Theme.of(context).colorScheme.onPrimaryContainer,
            ),
            child: SvgPicture.asset('assets/icons/info.svg'),
          ),
        ),
        const SizedBox(width: 16),
      ],
    );
  }

  Widget _buildFiltersSection(BuildContext context, LeaderboardState state) {
    return Container(
      key: _filterKey,
      margin: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: SportFilterWidget(
              title: 'Cabang Olahraga',
              preferensiItems: state.sportsItems,
              semuaItems: state.sportsItems,
              selectedValue: state.selectedSport,
              hint: 'Cabor',
              onChanged: (value) {
                context.read<LeaderboardBloc>().add(FilterChanged(
                      sport: value,
                      category: state.selectedCategory,
                      region: state.selectedRegion,
                      period: state.selectedPeriod,
                    ));
              },
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: CategoryFilterWidget(
              title: 'Kategori',
              groups: state.categoryGroups,
              simpleItems: state.sportsItems,
              selectedValue: state.selectedCategory,
              hint: 'Kategori',
              onChanged: (value) {
                context.read<LeaderboardBloc>().add(FilterChanged(
                      sport: state.selectedSport,
                      category: value,
                      region: state.selectedRegion,
                      period: state.selectedPeriod,
                    ));
              },
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: RegionFilterWidget(
              title: 'Pilih Region',
              popularCities: state.popularCities,
              allCities: state.allCities,
              selectedValue: state.selectedRegion,
              hint: 'Pilih kota',
              onChanged: (value) {
                context.read<LeaderboardBloc>().add(FilterChanged(
                      sport: state.selectedSport,
                      category: state.selectedCategory,
                      region: value,
                      period: state.selectedPeriod,
                    ));
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserProfileSection(BuildContext context, LeaderboardState state) {
    return Stack(
      key: _cardKey,
      children: [
        Container(
          height: 110,
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFF6D28D9),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Text(
                  state.currentUser != null
                      ? 'Kamu ada di peringkat #${state.currentUser!.rank}, bagikan yuk!'
                      : 'Loading profile...',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.white,
                      ),
                ),
              ),
              const Icon(Icons.share, color: Colors.white, size: 20),
            ],
          ),
        ),
        if (state.currentUser != null)
          Container(
            height: 70,
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundImage: NetworkImage(state.currentUser!.avatarUrl),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        state.currentUser!.name,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      Text(
                        state.currentUser!.username,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Colors.grey[600],
                            ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF8B5CF6),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    '${state.currentUser!.points} Pts',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildPodiumSection(BuildContext context, LeaderboardState state) {
    if (state.isLoading) {
      return const SizedBox(
        height: 200,
        child: Center(child: CircularProgressIndicator(color: Colors.white)),
      );
    }

    if (state.leaderboardData.podiumPlayers.isEmpty) {
      return Container(height: 200);
    }

    final podiumPlayers = state.leaderboardData.podiumPlayers;
    final firstPlace = podiumPlayers.firstWhere((p) => p.position == 1);
    final secondPlace = podiumPlayers.firstWhere((p) => p.position == 2);
    final thirdPlace = podiumPlayers.firstWhere((p) => p.position == 3);

    return Row(
      key: _podiumKey,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(child: _buildPodiumPosition(context, secondPlace, 130)),
        Expanded(child: _buildPodiumPosition(context, firstPlace, 180)),
        Expanded(child: _buildPodiumPosition(context, thirdPlace, 80)),
      ],
    );
  }

  Widget _buildPodiumPosition(
    BuildContext context,
    PodiumPlayer player,
    double height,
  ) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        SizedBox(
          height: player.position == 1 ? 66 : 56,
          child: Stack(
            children: [
              SizedBox(
                height: 56,
                width: 56,
                child: CircleAvatar(
                  radius: 30,
                  backgroundImage: NetworkImage(player.avatarUrl),
                ),
              ),
              player.position == 1 
                ? Positioned(
                    bottom: 0,
                    left: 20,
                    child: Container(
                      padding: const  EdgeInsets.symmetric(vertical: 6, horizontal: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFCB145),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Theme.of(context).colorScheme.primary, width: 2)
                      ),
                      child: SvgPicture.asset('assets/icons/crown.svg', width: 12)),
                )
                : const SizedBox()
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          player.name,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Theme.of(context).colorScheme.onPrimary,
            fontWeight: FontWeight.w600,
          ),
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.onPrimary,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            '${player.points} Pts',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.w700
                ),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: 80,
          height: height,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.onPrimaryContainer,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
          ),
          child: Center(
            child: Text(
              player.position.toString(),
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDraggableScrollableSheet(
    BuildContext context,
    LeaderboardState state,
  ) {
    return DraggableScrollableSheet(
      initialChildSize: _minChildSize,
      minChildSize: _minChildSize,
      maxChildSize: _maxChildSize,
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            boxShadow: [BoxShadow(blurRadius: 8, color: Colors.black26)],
          ),
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Theme.of(context)
                      .colorScheme
                      .onSurface
                      .withOpacity(0.8),
                  borderRadius: BorderRadius.circular(8),
                ),
                height: 2,
                width: 30,
              ),
              Expanded(
                child: _buildLeaderboardList(state, scrollController),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLeaderboardList(
    LeaderboardState state,
    ScrollController scrollController,
  ) {
    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Error: ${state.error}'),
            ElevatedButton(
              onPressed: () {
                context.read<LeaderboardBloc>().add(const RefreshLeaderboard());
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (state.leaderboardData.players.isEmpty) {
      return const Center(
        child: Text('No players found'),
      );
    }

    return ListView.builder(
      controller: scrollController,
      itemCount: state.leaderboardData.players.length,
      itemBuilder: (context, index) {
        final player = state.leaderboardData.players[index];
        return _buildRankingItem(context, player);
      },
    );
  }

  Widget _buildRankingItem(BuildContext context, LeaderboardPlayer player) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Text(
            player.rank.toString(),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[600],
                ),
          ),
          const SizedBox(width: 16),
          CircleAvatar(
            radius: 20,
            backgroundImage: NetworkImage(player.avatarUrl),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  player.name,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                Text(
                  player.username,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.grey[600],
                      ),
                ),
              ],
            ),
          ),
          Column(
            children: [
              Icon(
                player.isRankUp
                    ? Icons.keyboard_arrow_up
                    : Icons.keyboard_arrow_down,
                color: player.isRankUp ? Colors.green : Colors.red,
                size: 16,
              ),
              Text(
                player.points.toString(),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}