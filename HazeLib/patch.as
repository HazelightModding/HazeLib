@open Rice/MainMenu/MainMenu.as
@import HazeLib

// Mod Loader Entry Bind (Loads Mods)
@add AMainMenu function
    UFUNCTION(BlueprintOverride)
    void BeginPlay() {
        HazeLib::GetLoader().LoadMods();
    }
@end

// OnMainMenu() bind
@prepatch auto ShowMainMenu
    HazeLib::GetLoader().OnMainMenu();
@end

// Tick() Bind
@prepatch auto Tick
    HazeLib::GetLoader().Tick(DeltaTime);
@end