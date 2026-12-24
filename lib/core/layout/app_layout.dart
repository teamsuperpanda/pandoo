import 'package:flutter/widgets.dart';

/// Width at or above which the home screen keeps the lists and the opened list
/// side by side instead of pushing the detail screen over them.
const double twoPaneBreakpoint = 840;

/// Width of the list pane while the detail pane is beside it.
const double listPaneWidth = 360;

/// Width below which, or text scale above which, the home app bar moves the
/// quick-add, agenda and What's new actions into an overflow menu so the
/// title and the pinned settings action keep their room. The two-pane home
/// app bar is [listPaneWidth] wide, so it is always compact.
const double compactAppBarWidth = 480;
const double compactAppBarTextScale = 1.1;

bool useCompactAppBar(BuildContext context) =>
    isTwoPane(context) ||
    MediaQuery.sizeOf(context).width < compactAppBarWidth ||
    MediaQuery.textScalerOf(context).scale(1) > compactAppBarTextScale;

/// Longest a single column of content grows. Anything wider is centred instead
/// of stretched across the screen.
const double maxContentWidth = 600;

bool isTwoPane(BuildContext context) =>
    MediaQuery.sizeOf(context).width >= twoPaneBreakpoint;
