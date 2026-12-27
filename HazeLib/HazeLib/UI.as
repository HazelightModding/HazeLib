import Rice.Debug.DebugInfoWidget;

import HazeLib;

namespace HazeLib {
    // UTIL

    FVector2D GetWindowResolution() {
        return WidgetLayout::GetViewportSize() / WidgetLayout::GetViewportScale();
    }

    // UI SUBSYSTEM

    class UUISubsytem : UMod {
        default ModName = "UI Subsytem (HazeLib)";
        default ModID = "com.hazelightmodding.hazelibui";
        default Version = "1.0.0";

        URootWidget RootWidget = nullptr;

        private int ticknum = 0;

        UFUNCTION(BlueprintOverride)
        void OnLoad() {
            if(RootWidget == nullptr) {
                RootWidget = Cast<URootWidget>(Widget::AddFullscreenWidget(URootWidget::StaticClass(), EHazeWidgetLayer::Dev));
                RootWidget.SetWidgetPersistent(true);
            }
        }

        void SetDebugText(FString text) {
            if(RootWidget == nullptr) return;

            RootWidget.Text = text;
        }
    }

    class URootWidget : UHazeUserWidget {
        FString Text = "TEST";

        USlateBrushAsset BRUSH = nullptr;
        UFont ROBOTO = nullptr;

        UFUNCTION(BlueprintOverride)
        void Construct() {
            ROBOTO = Cast<UFont>(LoadObject(nullptr, "/Engine/EngineFonts/Roboto.Roboto"));
            BRUSH = Cast<USlateBrushAsset>(LoadObject(nullptr, "/Game/Mods/HazeLib/GearBrush.GearBrush"));
        }

        UFUNCTION(BlueprintOverride)
        void OnPaint(FPaintContext& Context) const {            
            const auto res = GetWindowResolution();
            const FVector2D textpos = res - FVector2D(75, 35);

            const FVector2D imgsize = FVector2D(200, 200);
            const FVector2D imgpos = (res - imgsize) / FVector2D(2, 2);

            if(ROBOTO == nullptr) HazeLib::Exit();

            // Render image
            WidgetBlueprint::DrawBox(Context, imgpos, imgsize, BRUSH);

            // Render text
            WidgetBlueprint::DrawTextFormatted(
                Context, 
                FText::FromString(Text), 
                textpos,
                ROBOTO
            );
        }
    }
}