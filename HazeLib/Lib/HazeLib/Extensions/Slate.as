/*
Useful extensions to the Slate related namespaces.
*/

namespace FMargin
{
	const FMargin New(float InLeft, float InTop, float InRight, float InBottom) {
		FMargin Margin;
		Margin.Left = InLeft;
		Margin.Top = InTop;
		Margin.Right = InRight;
		Margin.Bottom = InBottom;
		return Margin;
	}

	const FMargin New(float UniformMargin) {
		return New(UniformMargin, UniformMargin, UniformMargin, UniformMargin);
	}

	const FMargin New(float Horizontal, float Vertical) {
		return New(Horizontal, Vertical, Horizontal, Vertical);
	}

	const FMargin New(const FVector2D& InVector) {
		return New(InVector.X, InVector.Y);
	}

	const FMargin New(const FVector4& InVector) {
		return New(InVector.X, InVector.Y, InVector.Z, InVector.W);
	}

	const FMargin Top(float Top)				{ return New(0.f, Top, 0.f, 0.f); }
	const FMargin Bottom(float Bottom)			{ return New(0.f, 0.f, 0.f, Bottom); }
	const FMargin Left(float Left)				{ return New(Left, 0.f, 0.f, 0.f); }
	const FMargin Right(float Right)			{ return New(0.f, 0.f, Right, 0.f); }
	
	const FMargin Zero = New(0.f, 0.f, 0.f, 0.f);
}

namespace FLinearColor
{
	const FLinearColor Orange = FLinearColor(1.00, 0.50, 0.00);
	const FLinearColor HazeRed = FLinearColor(0.098958, 0.011377, 0.001515, 1.0);
}

namespace FSlateColor
{
	/**
	* Creates a new Slate color with the specified values.
	*
	* @param InColor The color value to assign.
	*/
	const FSlateColor New(FLinearColor InColor, ESlateColorStylingMode ColorUseRule = ESlateColorStylingMode::UseColor_Specified) {
		FSlateColor Color;
		Color.ColorUseRule = ColorUseRule;
		Color.SpecifiedColor = InColor;
		return Color;
	}

	const FSlateColor Black 		= New(FLinearColor::Black);
	const FSlateColor Blue 			= New(FLinearColor::Blue);
	const FSlateColor DPink 		= New(FLinearColor::DPink);
	const FSlateColor Gray 			= New(FLinearColor::Gray);
	const FSlateColor Green 		= New(FLinearColor::Green);
	const FSlateColor LucBlue 		= New(FLinearColor::LucBlue);
	const FSlateColor Purple 		= New(FLinearColor::Purple);
	const FSlateColor Red 			= New(FLinearColor::Red);
	const FSlateColor Teal 			= New(FLinearColor::Teal);
	const FSlateColor Transparent 	= New(FLinearColor::Transparent);
	const FSlateColor White 		= New(FLinearColor::White);
	const FSlateColor Yellow 		= New(FLinearColor::Yellow);
	
	const FSlateColor MakeFromColorTemperature(float Temp) { return New(FLinearColor::MakeFromColorTemperature(Temp)); }
	const FSlateColor MakeRandomColor() { return New(FLinearColor::MakeRandomColor()); }
}

namespace FSlateBrush
{
	/**
	 *	@param TintColor		Tinting applied to the image.
	 *	@param ResourceObject	The image to render for this brush, can be a UTexture or UMaterialInterface or an object implementing the AtlasedTextureInterface.
	 *	@param ImageSize		Size of the resource in Slate Units
	 *	@param Margin			The margin to use in Box and Border modes
	 *	@param DrawType			How to draw the image
	 *	@param MirrorType		How to mirror the image in Image mode. This is normally only used for dynamic image brushes where the source texture comes from a hardware device such as a web camera.
	 *	@param TileType			How to tile the image in Image mode
	 */
	const FSlateBrush New(
		UObject ResourceObject = nullptr,
		FVector2D ImageSize = FVector2D(32.f, 32.f),
		FMargin Margin = FMargin::New(0.25f),
		FSlateColor TintColor = FSlateColor::White,
		ESlateBrushDrawType DrawType = ESlateBrushDrawType::Box, 
		ESlateBrushMirrorType MirrorType = ESlateBrushMirrorType::NoMirror,
		ESlateBrushTileType TileType = ESlateBrushTileType::NoTile
	) {
		FSlateBrush Brush;
		Brush.DrawAs = DrawType;
		Brush.ImageSize = ImageSize;
		Brush.Margin = Margin;
		Brush.Mirroring = MirrorType;
		Brush.ResourceObject = ResourceObject;
		Brush.Tiling = TileType;
		Brush.TintColor = TintColor;
		return Brush; 
	}

    FSlateBrush GetNoResourceBrush() property {
        return WidgetBlueprint::NoResourceBrush();
    }
}

namespace USlateBrushAsset
{
    USlateBrushAsset GetNoResourceBrush() property {
        auto Brush = FSlateBrush::NoResourceBrush;
        Brush.DrawAs = ESlateBrushDrawType::Box;

        auto NoResourceBrush = Cast<USlateBrushAsset>(NewObject(nullptr, USlateBrushAsset::StaticClass()));
        NoResourceBrush.Brush = Brush;

        return NoResourceBrush;
    }
}

namespace FSlateFontInfo
{
	/*
		@param FontMaterial 	The material to use when rendering this font
		@param FontObject    	The font object (valid when used from UMG or a Slate widget style asset)
		@param LetterSpacing 	The uniform spacing (or tracking) between all characters in the text.
		@param Size          	The font size is a measure in point values. The conversion of points to Slate Units is done at 96 dpi. So if
						you're using a tool like Photoshop to prototype layouts and UI mock ups, be sure to change the default dpi
						measurements from 72 dpi to 96 dpi.
		@param OutlineSettings 	Settings for applying an outline to a font
		@param TypefaceFontName The name of the font to use from the default typeface (None will use the first entry)
	
	 */
	const FSlateFontInfo New(
		UObject FontMaterial, 
		const UObject FontObject, 
		int LetterSpacing, 
		int Size, 
		FFontOutlineSettings OutlineSettings,
		FName TypefaceFontName
	) {
		FSlateFontInfo FontInfo;
		FontInfo.FontMaterial = FontMaterial;
		FontInfo.FontObject = FontObject;
		FontInfo.LetterSpacing = LetterSpacing;
		FontInfo.Size = Size;
		FontInfo.OutlineSettings = OutlineSettings;
		FontInfo.TypefaceFontName = TypefaceFontName;
		return FontInfo; 
	}
}

namespace FAnchors
{
	/**
	 * 	@param Minimum	Holds the left + top anchors.
	 * 	@param Maximum 	Holds the right + bottom anchors.
	 */
	const FAnchors New(FVector2D Minimum, FVector2D Maximum) {
		FAnchors Anchor; 
		Anchor.Minimum = Minimum; 
		Anchor.Maximum = Maximum;
		return Anchor;
	}

	/** Construct Anchors where the spacing on each side is individually specified. */
	const FAnchors New(float MinX, float MinY, float MaxX, float MaxY) {
		return New(FVector2D(MinX, MinY), FVector2D(MaxX, MaxY)); 
	}

	/** Construct a Anchors with uniform space on all sides */
	const FAnchors New(float UnifromAnchors) {
		return New(UnifromAnchors, UnifromAnchors, UnifromAnchors, UnifromAnchors);
	}

	/** Construct a Anchors where Horizontal describes Left and Right spacing while Vertical describes Top and Bottom spacing */
	const FAnchors New(float Horizontal, float Vertical) {
		return New(Horizontal, Vertical, Horizontal, Vertical);
	}

	const FAnchors TopLeft         	= New(0.f, 0.f, 0.f, 0.f);
	const FAnchors Top				= New(0.5f, 0.f, 0.5f, 0.f);
	const FAnchors TopRight			= New(1.f, 0.f, 1.f, 0.f);
	const FAnchors TopHorizontal	= New(0.f, 0.f, 1.f, 0.f);
	const FAnchors Left				= New(0.f, 0.5f, 0.f, 0.5f);
	const FAnchors Center          	= New(0.5f, 0.5f, 0.5f, 0.5f);
	const FAnchors Right			= New(1.f, 0.5f, 1.f, 0.5f);
	const FAnchors Horizontal		= New(0.f, 0.5f, 1.f, 0.5f);
	const FAnchors BottomLeft		= New(0.f, 1.f, 0.f, 1.f);
	const FAnchors Bottom			= New(0.5, 1.f, 0.5, 1.f);
	const FAnchors BottomRight		= New(1.f, 1.f, 1.f, 1.f);
	const FAnchors BottomHorizontal	= New(0.f, 1.f, 1.f, 1.f);
	const FAnchors LeftVertical		= New(0.f, 0.f, 0.f, 1.f);
	const FAnchors Vertical			= New(0.5f, 0.f, 0.5f, 1.f);
	const FAnchors RightVertical	= New(1.f, 0.f, 1.f, 1.f);
	const FAnchors FullStretch     	= New(0.f, 0.f, 1.f, 1.f);
}