import HazeLib;

class ULevelDisplay : UMod {
    default ModName = "Level Display (HazeLib)";
    default ModID = "com.hazelightmodding.leveldisplay";
    default Version = "@{HAZELIB_VERSION}";

    default bEnabled = true; // Set to true if you are debugging level

    HazeLib::Label Label;

    UFUNCTION(BlueprintOverride)
    void OnLoad() {
        Label = HazeLib::Label(Progress::GetCurrentLevel());
    }

    UFUNCTION(BlueprintOverride)
    void Tick(float DeltaTime) {
        Label.Text = Progress::GetCurrentLevel();
        HazeLib::Draw(Label, HazeLib::GetWindowResolution() - FVector2D(600, 35));
    }
}