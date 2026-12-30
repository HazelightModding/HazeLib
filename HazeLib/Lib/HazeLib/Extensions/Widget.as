/*
Useful extensions to the Widget related namespaces.
*/

namespace Widget
{
	UUserWidget GetWidgetFromClass(UClass Class) {
		TArray<UUserWidget> FoundWidgets;
		WidgetBlueprint::GetAllWidgetsOfClass(FoundWidgets, Class);

		for (auto Widget : FoundWidgets) {
			return Widget;
		}

		return nullptr;
	}

	UClass GetClassFromWidgetName(FName InName) {
		TArray<UClass> AllClasses = UClass::GetAllSubclassesOf(UUserWidget::StaticClass());
		for (UClass UserWidget : AllClasses) {
			if (UserWidget.Name == InName) return UserWidget;
		}

		return nullptr;
	}
}

namespace UBorder
{
	UBorder New(UObject Outer = nullptr) {
		return Cast<UBorder>(NewObject(Outer, UBorder::StaticClass()));
	}
}

namespace UPanelWidget
{
	UPanelWidget New(UObject Outer = nullptr) {
		return Cast<UPanelWidget>(NewObject(Outer, UPanelWidget::StaticClass()));
	}
}

namespace USizeBox
{
	USizeBox New(UObject Outer = nullptr) {
		return Cast<USizeBox>(NewObject(Outer, USizeBox::StaticClass()));
	}
}

namespace UScaleBox
{
	UScaleBox New(UObject Outer = nullptr) {
		return Cast<UScaleBox>(NewObject(Outer, UScaleBox::StaticClass()));
	}
}

namespace UOverlay
{
	UOverlay New(UObject Outer = nullptr) {
		return Cast<UOverlay>(NewObject(Outer, UOverlay::StaticClass()));
	}
}

namespace UImage
{
	UImage New(UObject Outer = nullptr) {
		return Cast<UImage>(NewObject(Outer, UImage::StaticClass()));
	}
}

namespace URichTextBlock
{
	URichTextBlock New(UObject Outer = nullptr) {
		return Cast<URichTextBlock>(NewObject(Outer, URichTextBlock::StaticClass()));
	}
}

namespace UTextBlock
{
	UTextBlock New(UObject Outer = nullptr) {
		return Cast<UTextBlock>(NewObject(Outer, UTextBlock::StaticClass()));
	}
}

namespace UVerticalBox
{
	UVerticalBox New(UObject Outer = nullptr) {
		return Cast<UVerticalBox>(NewObject(Outer, UVerticalBox::StaticClass()));
	}
}


namespace UHorizontalBox
{
	UHorizontalBox New(UObject Outer = nullptr) {
		return Cast<UHorizontalBox>(NewObject(Outer, UHorizontalBox::StaticClass()));
	}
}


namespace USpacer
{
	USpacer New(UObject Outer = nullptr) {
		return Cast<USpacer>(NewObject(Outer, USpacer::StaticClass()));
	}
}

namespace UScrollBox
{
	UScrollBox New(UObject Outer = nullptr) {
		return Cast<UScrollBox>(NewObject(Outer, UScrollBox::StaticClass()));
	}
}


namespace FWidgetTransform
{
	/*
		@param InTranslation 	The amount to translate the widget in slate units
		@param InScale    		The scale to apply to the widget
		@param InShear 			The amount to shear the widget in slate units
		@param InAngle          The angle in degrees to rotate
	 */
	const FWidgetTransform New(const FVector2D& InTranslation, const FVector2D& InScale, const FVector2D& InShear, float InAngle) {
		FWidgetTransform Transform;
		Transform.Angle = InAngle;
		Transform.Scale = InScale;
		Transform.Shear = InShear;
		Transform.Translation = InTranslation;
		return Transform;
	}
}