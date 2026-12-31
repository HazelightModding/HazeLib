/*
HazeLib module for handling UI code.
*/

import Lib.HazeLib.Modules.Loader;

import Lib.HazeLib.Modules.Extensions;
import Lib.HazeLib.Modules.Statics;

//compiled signature of the function to fix compiler jank
import void HazeLib_Log(FString, HazeLib::EModLogLevel, bool) from "Lib.HazeLib.Modules.Logs";

namespace HazeLib 
{
    // UTIL

    FVector2D GetWindowResolution() {
        return WidgetLayout::GetViewportSize() / WidgetLayout::GetViewportScale();
    }

    // UI SUBSYSTEM

    UCLASS(Config = HazeLib)
    class UUISingleton : UModSingleton {
        USlateBrushAsset NoResourceBrushAsset;
        
        UFUNCTION(BlueprintOverride)
        void OnLoad() {
            auto Brush = WidgetBlueprint::NoResourceBrush();
            Brush.DrawAs = ESlateBrushDrawType::Box;

            NoResourceBrushAsset = Cast<USlateBrushAsset>(NewObject(this, USlateBrushAsset::StaticClass()));
            NoResourceBrushAsset.Brush = Brush;
        }
    }

    UCLASS(Config = HazeLib)
    class UUISubsytem : UMod {
        default ModName = "UI Subsytem (HazeLib)";
        default ModID = "com.hazelightmodding.hazelibui";
        default Version = "1.0.0";

        URootWidget RootWidget;

        UFUNCTION(BlueprintOverride)
        void OnLoad() {
            if(RootWidget == nullptr) {
                RootWidget = Cast<URootWidget>(Widget::AddFullscreenWidget(URootWidget::StaticClass(), EHazeWidgetLayer::Dev));
                RootWidget.SetWidgetPersistent(true);
                RootWidget.SetWidgetZOrderInLayer(10000); //draw on top of all other layers
            }
        }
    }

    struct DrawableInfo {
        Drawable Object;
        FVector2D Position;
    }

    UCLASS(Config = HazeLib)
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

        if(raw == nullptr) HazeLib_Log(
            "Cannot Render Drawable: UI Subsystem Failed to Load!", 
            HazeLib::EModLogLevel::CRITICAL,
            false
        );

        auto lib = Cast<UUISubsytem>(raw);

        if(lib.RootWidget == nullptr) return;

        // Call the actual root widgets draw function
        lib.RootWidget.Draw(Object, Position);
    }

    // Drawable class for images
    // Images are center anchored
    UCLASS()
    class Image : Drawable {
        USlateBrushAsset Asset;
        FVector2D Size;

        // Creates an image from an input image file 
        Image(FString Path, FVector2D Size = FVector2D(100, 100)) {
            auto Tex = UTexture2D::LoadFromDisk(Path);
            Init(Tex, Size);
        }

        // Creates an image from an existing UTexture2D
        Image(UTexture2D Texture, FVector2D Size = FVector2D(100, 100)) {
            Init(Texture, Size);
        }
        
        private void Init(UTexture2D Texture, FVector2D Size) {
            auto lib = Cast<UUISubsytem>(HazeLib::GetLoader().GetMod("com.hazelightmodding.hazelibui"));
            if(lib == nullptr || lib.RootWidget == nullptr) return;

            FSlateBrush Brush = WidgetBlueprint::MakeBrushFromTexture(Texture, Size.X, Size.Y);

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

    // Drawable class for filled boxes
    // Boxes are center anchored
    UCLASS()
    class Box : Drawable {
        FVector2D Size;
        FLinearColor Color;

        Box(FVector2D Size, FLinearColor Color) {
            auto lib = Cast<UUISubsytem>(HazeLib::GetLoader().GetMod("com.hazelightmodding.hazelibui"));
            if(lib == nullptr || lib.RootWidget == nullptr) return;

            this.Size = Size;
            this.Color = Color;
        }

        void Draw(FPaintContext& Context, FVector2D Position) const {
            auto statics = Cast<UUISingleton>(HazeLib::GetSingleton(UUISingleton::StaticClass()));

            WidgetBlueprint::DrawBox(
                Context,
                Position - (Size / FVector2D(2, 2)),
                Size,
                statics.NoResourceBrushAsset,
                Color
            );
        }
    }

    // Drawable class for text
    UCLASS()
    class Label : Drawable {
        FString Text;
        UFont Font;

        Label(FString Text) {
            this.Text = Text;
            this.Font = UFont::GetPoppins();
        }

        void Draw(FPaintContext& Context, FVector2D Position) const {
            WidgetBlueprint::DrawTextFormatted(
                Context,
                FText::FromString(Text),
                Position,
                Font
            );
        }
    }
}

// Base drawable interface
// 
// Global namespace to allow inheriting from it to make custom drawables.
class Drawable {
    void Draw(FPaintContext& Context, FVector2D Position) const {}
}