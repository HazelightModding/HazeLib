/*
Global HazeLib file.
Exposes all of HazeLib's Modules,

This file pattern is not recommended for other libraries.
Please put your library files under `Lib/`
HazeModLib bends convention since it is meant to be a universal dependency.
*/

// HazeLib macro definitions
@define HAZELIB true
@define HAZELIB_VERSION 1.0.0

// Import all Modules.
// Please keep them in alphabetical order!
import Lib.HazeLib.Modules.Extensions;
import Lib.HazeLib.Modules.Loader;
import Lib.HazeLib.Modules.Logs;
import Lib.HazeLib.Modules.Statics;
import Lib.HazeLib.Modules.UI;
import Lib.HazeLib.Modules.Wrappers;