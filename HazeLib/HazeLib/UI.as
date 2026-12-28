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

        UFUNCTION(BlueprintOverride)
        void OnLoad() {
            if(RootWidget == nullptr) {
                RootWidget = Cast<URootWidget>(Widget::AddFullscreenWidget(URootWidget::StaticClass(), EHazeWidgetLayer::Dev));
                RootWidget.SetWidgetPersistent(true);
            }
        }
    }

    class URootWidget : UHazeUserWidget {
        USlateBrushAsset RenderBrushAsset;
        UTexture2D Tex;

        UFUNCTION(BlueprintOverride)
        void Construct() {
            auto dim = HazeLib::GetWindowResolution();

            Tex = Rendering::ImportFileAsTexture2D(Paths::ProjectDir() + "Mods/HazeLib/Gear.png");
            if(Tex == nullptr) HazeLib::Exit();

            FSlateBrush RenderBrush;
            RenderBrush.ResourceObject = Tex;
            RenderBrush.ImageSize = FVector2D(100, 100);
            RenderBrush.DrawAs = ESlateBrushDrawType::Image;
            RenderBrush.Tiling = ESlateBrushTileType::NoTile;

            RenderBrushAsset = Cast<USlateBrushAsset>(NewObject(this, USlateBrushAsset::StaticClass()));
            RenderBrushAsset.Brush = RenderBrush;
        }

        UFUNCTION(BlueprintOverride)
        void OnPaint(FPaintContext& Context) const {
            WidgetBlueprint::DrawBox(
                Context,
                FVector2D(0, 0),
                FVector2D(100, 100),
                RenderBrushAsset
            );
        }
    }
}