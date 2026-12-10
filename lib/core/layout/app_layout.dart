import 'package:flutter/widgets.dart';

/// Width at or above which the home screen keeps the lists and the opened list
/// side by side instead of pushing the detail screen over them.
const double twoPaneBreakpoint = 840;

/// Width of the list pane while the detail pane is beside it.
const double listPaneWidth = 360;

/// Longest a single column of content grows. Anything wider is centred instead
/// of stretched across the screen.
const double maxContentWidth = 600;

bool isTwoPane(BuildContext context) =>
    MediaQuery.sizeOf(context).width >= twoPaneBreakpoint;
