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

    struct DrawableInfo {
        Drawable Object;
        FVector2D Position;
    }

    class URootWidget : UHazeUserWidget {
        private TArray<DrawableInfo> Front;
        private TArray<DrawableInfo> Back;

        void Draw(Drawable Object, FVector2D Position) {
            DrawableInfo info;
            info.Object = Object;
            info.Position = Position;

            Back.Add(info);
        }

        UFUNCTION(BlueprintOverride)
        void Tick(FGeometry Geometry, float InDeltaTime) {
            Front = Back;
            Back.Empty();
        }

        UFUNCTION(BlueprintOverride)
        void OnPaint(FPaintContext& Context) const {
            for(DrawableInfo Current : Front) {
                Current.Object.Draw(Context, Current.Position);
            }
        }
    }

    // RENDERING

    // Draw an object this frame
    void Draw(Drawable Object, FVector2D Position) {
        auto raw = HazeLib::GetLoader().GetMod("com.hazelightmodding.hazelibui");
        if(raw == nullptr) HazeLib::Exit(); //Shut down game from lack of UI Subsytem

        auto lib = Cast<UUISubsytem>(raw);

        if(lib.RootWidget == nullptr) return;

        // Call the actual root widgets draw function
        lib.RootWidget.Draw(Object, Position);
    }

    //base drawable interface
    class Drawable {
        void Draw(FPaintContext& Context, FVector2D Position) const {}
    }

    class Image : Drawable {
        USlateBrushAsset Asset;
        FVector2D Size;

        // Creates an image from an input image file 
        Image(FString Path, FVector2D Size = FVector2D(100, 100)) {
            auto Tex = Rendering::ImportFileAsTexture2D(Paths::ProjectDir() + Path);
            Init(Tex, Size);
        }

        // Creates an image from an existing UTexture2D
        Image(UTexture2D Texture, FVector2D Size = FVector2D(100, 100)) {
            Init(Texture, Size);
        }
        
        private void Init(UTexture2D Texture, FVector2D Size) {
            auto lib = Cast<UUISubsytem>(HazeLib::GetLoader().GetMod("com.hazelightmodding.hazelibui"));
            if(lib == nullptr || lib.RootWidget == nullptr) return;

            FSlateBrush Brush;
            Brush.ResourceObject = Texture;
            Brush.ImageSize = Size;
            Brush.DrawAs = ESlateBrushDrawType::Image;
            Brush.Tiling = ESlateBrushTileType::NoTile;

            Asset = Cast<USlateBrushAsset>(NewObject(lib.RootWidget, USlateBrushAsset::StaticClass()));
            if(Asset != nullptr) Asset.Brush = Brush;

            this.Size = Size;
        }

        void Draw(FPaintContext& Context, FVector2D Position) const {
            WidgetBlueprint::DrawBox(
                Context,
                Position - (Size / FVector2D(2, 2)),
                Size,
                Asset
            );
        }
    }
}