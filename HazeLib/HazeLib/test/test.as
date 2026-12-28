import HazeLib;
import HazeLib.UI;

class USplatTest : UMod {
    default ModName = "Test (HazeLib)";
    default ModID = "com.hazelightmodding.splattest";
    default Version = "1.0.0";

    default bDisableLoading = true; //set to false if you want to run the test
    default bShouldTick = false;

    HazeLib::Image CodyGear;
    HazeLib::Image MayGear;

    UFUNCTION(BlueprintOverride)
    void OnLoad() {
        CodyGear = HazeLib::Image("Mods/HazeLib/CodyGear.png");
        MayGear = HazeLib::Image("Mods/HazeLib/MayGear.png");
    }

    UFUNCTION(BlueprintOverride)
    void OnEnterLevel(FString LevelName) {
        bShouldTick = true;
    }

    UFUNCTION(BlueprintOverride)
    void OnMainMenu() {
        bShouldTick = false;
    }

    UFUNCTION(BlueprintOverride)
    void Tick(float DeltaTime) {
        for(int i = 0; i < 10000; i++) {
            auto res = HazeLib::GetWindowResolution();
            auto pos = FVector2D(FMath::RandRange(0.f, res.X), FMath::RandRange(0.f, res.Y));
            
            if(FMath::RandRange(0, 1) < 1) {
                HazeLib::Draw(CodyGear, pos);
            } else {
                HazeLib::Draw(MayGear, pos);
            }
        }
    }
}