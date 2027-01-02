/*
HazeLib Log Related Tests.

Tests should be packaged into Mods with bDisableLoading set to true.
If you want to run a test, set bDisableLoading to false.
*/

import HazeLib;

/* LOG SPAM */
class ULogTest : UMod {
    default ModName = "Box Splat Test (HazeLib)";
    default ModID = "test.hazelightmodding.logs";
    default Version = "@{HAZELIB_VERSION}";

    default bEnabled = false; //set to true if you want to run the test
    default bHidden = true;
    
    default bShouldTick = false;

    UFUNCTION(BlueprintOverride)
    void OnLoad() {
        HazeLib::Log("Log Test Loaded!");
    }

    UFUNCTION(BlueprintOverride)
    void Tick(float DeltaTime) {
        HazeLib::Log("Log Test Tick!");
    }
}