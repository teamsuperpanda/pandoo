import 'package:flutter/widgets.dart';

/// Width at or above which the home screen keeps the lists and the opened list
/// side by side instead of pushing the detail screen over them.
const double twoPaneBreakpoint = 840;

/// Width of the list pane while the detail pane is beside it.
const double listPaneWidth = 360;

/// Width below which, or text scale above which, the home app bar pins only
/// Search and Theme beside an overflow menu. Above it the full action row
/// renders as icons: a 56 dp leading control, a centred title and six 48 dp
/// actions fit comfortably from 480 dp. The two-pane home app bar is
/// [listPaneWidth] wide, so it is always compact.
const double compactAppBarWidth = 480;
const double compactAppBarTextScale = 1.1;

/// Width at or below which the home app bar hides its centred title, so the
/// logo and the pinned Search, Theme and overflow actions stay clear on a
/// 360 dp phone. Wider phones show the title, matching Fox's 368 dp cutoff.
const double homeTitleBreakWidth = 368;

bool useCompactAppBar(BuildContext context) =>
    isTwoPane(context) ||
    MediaQuery.sizeOf(context).width < compactAppBarWidth ||
    MediaQuery.textScalerOf(context).scale(1) > compactAppBarTextScale;

/// Longest a single column of content grows. Anything wider is centred instead
/// of stretched across the screen.
const double maxContentWidth = 600;

bool isTwoPane(BuildContext context) =>
    MediaQuery.sizeOf(context).width >= twoPaneBreakpoint;
