import 'package:go_router/go_router.dart';

import 'screens/onboarding.dart';
import 'screens/home.dart';
import 'screens/plans.dart';
import 'screens/publish.dart';
import 'screens/account.dart';
import 'screens/contribute.dart';
import 'screens/edge.dart';
import 'screens/foundations.dart';
import 'screens/tab_shell.dart';

final appRouter = GoRouter(
  initialLocation: '/welcome1',
  routes: [
    GoRoute(path: '/welcome1', builder: (_, _) => const ScreenWelcome1()),
    GoRoute(path: '/welcome2', builder: (_, _) => const ScreenWelcome2()),
    GoRoute(path: '/welcome3', builder: (_, _) => const ScreenWelcome3()),
    GoRoute(path: '/signin', builder: (_, _) => const ScreenSignInModal()),
    GoRoute(path: '/post-signup', builder: (_, _) => const ScreenPostSignup()),

    // Tab shell with nested routes
    ShellRoute(
      builder: (ctx, state, child) =>
          TabShell(location: state.uri.path, child: child),
      routes: [
        GoRoute(path: '/home', builder: (_, _) => const ScreenHome()),
        GoRoute(path: '/plans', builder: (_, _) => const ScreenPlansList()),
        GoRoute(path: '/publish', builder: (_, _) => const ScreenMyContent()),
        GoRoute(
          path: '/account',
          builder: (_, _) => const ScreenAccountHome(),
        ),
      ],
    ),

    // Home detail
    GoRoute(
      path: '/home/search',
      builder: (_, _) => const ScreenSearchEmpty(),
    ),
    GoRoute(
      path: '/home/search/results',
      builder: (_, _) => const ScreenSearchResults(),
    ),
    GoRoute(
      path: '/home/category/sermons',
      builder: (_, _) => const ScreenCategoryBrowse(),
    ),
    GoRoute(
      path: '/home/sermon',
      builder: (_, _) => const ScreenContentSermon(),
    ),
    GoRoute(path: '/home/game', builder: (_, _) => const ScreenContentGame()),
    GoRoute(path: '/home/song', builder: (_, _) => const ScreenContentSong()),
    GoRoute(
      path: '/home/author',
      builder: (_, _) => const ScreenAuthorProfile(),
    ),
    GoRoute(
      path: '/home/add-to-plan',
      builder: (_, _) => const ScreenAddToPlanSheet(),
    ),
    GoRoute(
      path: '/home/report',
      builder: (_, _) => const ScreenReportModal(),
    ),

    // Plans flow
    GoRoute(path: '/plans/new', builder: (_, _) => const ScreenNewPlanSetup()),
    GoRoute(
      path: '/plans/new/thinking',
      builder: (_, _) => const ScreenAIThinking(),
    ),
    GoRoute(
      path: '/plans/new/proposal',
      builder: (_, _) => const ScreenStarterProposal(),
    ),
    GoRoute(path: '/plans/swap', builder: (_, _) => const ScreenSwapSheet()),
    GoRoute(
      path: '/plans/editor',
      builder: (_, _) => const ScreenPlanEditor(),
    ),
    GoRoute(
      path: '/plans/editor/element',
      builder: (_, _) => const ScreenElementEditor(),
    ),
    GoRoute(
      path: '/plans/editor/reorder',
      builder: (_, _) => const ScreenReorderMode(),
    ),
    GoRoute(
      path: '/plans/share',
      builder: (_, _) => const ScreenShareDialog(),
    ),
    GoRoute(
      path: '/plans/finalize',
      builder: (_, _) => const ScreenFinalize(),
    ),
    GoRoute(path: '/plans/live', builder: (_, _) => const ScreenLiveMode()),
    GoRoute(path: '/plans/past', builder: (_, _) => const ScreenPastArchive()),

    // Publish flow
    GoRoute(
      path: '/publish/type',
      builder: (_, _) => const ScreenTypePicker(),
    ),
    GoRoute(
      path: '/publish/sermon/start',
      builder: (_, _) => const ScreenSermonStart(),
    ),
    GoRoute(
      path: '/publish/sermon/ai',
      builder: (_, _) => const ScreenSermonAIDraft(),
    ),
    GoRoute(
      path: '/publish/sermon/editor',
      builder: (_, _) => const ScreenSermonEditor(),
    ),
    GoRoute(
      path: '/publish/sermon/voice',
      builder: (_, _) => const ScreenSermonVoice(),
    ),
    GoRoute(
      path: '/publish/sermon/preview',
      builder: (_, _) => const ScreenSermonPreview(),
    ),
    GoRoute(
      path: '/publish/sermon/publish',
      builder: (_, _) => const ScreenPublishDialog(),
    ),
    GoRoute(
      path: '/publish/game',
      builder: (_, _) => const ScreenGameEditor(),
    ),
    GoRoute(path: '/publish/song', builder: (_, _) => const ScreenSongForm()),

    // Account flow
    GoRoute(
      path: '/account/edit',
      builder: (_, _) => const ScreenEditProfile(),
    ),
    GoRoute(
      path: '/account/settings',
      builder: (_, _) => const ScreenSettings(),
    ),
    GoRoute(
      path: '/account/notifications',
      builder: (_, _) => const ScreenNotifications(),
    ),
    GoRoute(
      path: '/account/favorites',
      builder: (_, _) => const ScreenFavorites(),
    ),
    GoRoute(
      path: '/account/following',
      builder: (_, _) => const ScreenFollowing(),
    ),
    GoRoute(path: '/account/teams', builder: (_, _) => const ScreenTeams()),
    GoRoute(
      path: '/account/language',
      builder: (_, _) => const ScreenLanguage(),
    ),
    GoRoute(path: '/account/about', builder: (_, _) => const ScreenAbout()),

    // Contribute
    GoRoute(
      path: '/contribute',
      builder: (_, _) => const ScreenContributeHome(),
    ),
    GoRoute(
      path: '/contribute/flow',
      builder: (_, _) => const ScreenContributeFlow(),
    ),
    GoRoute(
      path: '/contribute/success',
      builder: (_, _) => const ScreenContributeSuccess(),
    ),
    GoRoute(
      path: '/contribute/report',
      builder: (_, _) => const ScreenTransparencyReport(),
    ),
    GoRoute(
      path: '/contribute/mine',
      builder: (_, _) => const ScreenMyContributions(),
    ),

    // Edge
    GoRoute(path: '/edge/offline', builder: (_, _) => const ScreenOffline()),
    GoRoute(
      path: '/edge/removed',
      builder: (_, _) => const ScreenContentRemoved(),
    ),
    GoRoute(
      path: '/edge/suspended',
      builder: (_, _) => const ScreenSuspended(),
    ),
    GoRoute(
      path: '/edge/ai-quota',
      builder: (_, _) => const ScreenAIQuotaModal(),
    ),
    GoRoute(
      path: '/edge/delete',
      builder: (_, _) => const ScreenDeleteAccount(),
    ),
    GoRoute(
      path: '/edge/empty-drafts',
      builder: (_, _) => const ScreenEmptyDrafts(),
    ),
    GoRoute(
      path: '/edge/admin/queue',
      builder: (_, _) => const ScreenAdminQueue(),
    ),
    GoRoute(
      path: '/edge/admin/featured',
      builder: (_, _) => const ScreenAdminFeatured(),
    ),

    // Foundations
    GoRoute(
      path: '/foundations',
      builder: (_, _) => const ScreenFoundations(),
    ),
  ],
);
