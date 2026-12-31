// Fog patches for HazeLib
// 
// Most likely wont need to be messed with much
// unless you want to add hooks to UMod.
//
// If at all possible please add hooks through new code
// rather than patching existing Hazelight code, it can
// be very fragile if you arent careful.

@open Rice/MainMenu/MainMenu.as

// This is jank as heck but theres no way to @import a function currently :/
@add global class
    import void HookHazeLib() from "Lib.Hazelib.Modules.Loader";
@end

// Mod Loader Entry Hook
@add AMainMenu function
    UFUNCTION(BlueprintOverride)
    void BeginPlay() {
        HookHazeLib();
    }
@end