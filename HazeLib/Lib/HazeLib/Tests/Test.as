/*
HazeLib module for running tests.

Tests should be packaged into Mods with bDisableLoading set to true.
If you want to run a test, set bDisableLoading to false.
*/

import HazeLib;

// IMAGE SPLATTING - 10,000 IMAGES
class USplatTestIMG : UMod {
    default ModName = "Image Splat Test (HazeLib)";
    default ModID = "test.hazelightmodding.splat.img";
    default Version = "1.0.0";

    default bDisableLoading = true; //set to false if you want to run the test
    default bShouldTick = false;

    private HazeLib::Image CodyGear;
    private HazeLib::Image MayGear;
    private FVector2D Resolution;

    UFUNCTION(BlueprintOverride)
    void OnLoad() {
        CodyGear = HazeLib::Image("Mods/HazeLib/CodyGear.png");
        MayGear = HazeLib::Image("Mods/HazeLib/MayGear.png");

        Resolution = HazeLib::GetWindowResolution();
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
            auto pos = FVector2D(FMath::RandRange(0.f, Resolution.X), FMath::RandRange(0.f, Resolution.Y));
            
            if(FMath::RandRange(0, 1) < 1) {
                HazeLib::Draw(CodyGear, pos);
            } else {
                HazeLib::Draw(MayGear, pos);
            }
        }
    }
}

// BOX SPLATTING - 10,000 BOXES
class USplatTestBox : UMod {
    default ModName = "Box Splat Test (HazeLib)";
    default ModID = "test.hazelightmodding.splat.box";
    default Version = "1.0.0";

    default bDisableLoading = true; //set to false if you want to run the test
    default bShouldTick = false;

    private FVector2D Resolution;
    private TArray<HazeLib::Box> Boxes;

    UFUNCTION(BlueprintOverride)
    void OnLoad() {
        Resolution = HazeLib::GetWindowResolution();
        for(int i = 0; i < 10000; i++) {
            auto size = FVector2D(100, 100);
            auto color = FLinearColor::MakeRandomColor();

            Boxes.Add(HazeLib::Box(size, color));
        }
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
        for(auto box : Boxes) {
            auto pos = FVector2D(FMath::RandRange(0.f, Resolution.X), FMath::RandRange(0.f, Resolution.Y));

            HazeLib::Draw(box, pos);
        }
    }
}

// LOG SPAM
class ULogTest : UMod {
    default ModName = "Box Splat Test (HazeLib)";
    default ModID = "test.hazelightmodding.logs";
    default Version = "1.0.0";

    default bDisableLoading = true; //set to false if you want to run the test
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