/*
Fog patches for HazeLib

Most likely wont need to be messed with much
unless you want to add binds for UMod.
*/

@open Rice/MainMenu/MainMenu.as
@import HazeLib

// Mod Loader Entry Bind
@add AMainMenu function
    UFUNCTION(BlueprintOverride)
    void BeginPlay() {
        HazeLib::GetLoader().Init();
    }
@end

// OnMainMenu() bind
@prepatch auto ShowMainMenu
    HazeLib::GetLoader().OnMainMenu();
@end