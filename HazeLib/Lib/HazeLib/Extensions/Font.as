/*
Useful extensions to the UFont related namespaces.
*/

namespace UFont
{
	const UFont GetRoboto() property {
		return Cast<UFont>(LoadObject(nullptr, "/Engine/EngineFonts/Roboto.Roboto")); 
	}

	const UFont GetPoppins() property {
		return Cast<UFont>(LoadObject(nullptr, "/Game/GUI/Fonts/Poppins.Poppins"));
	}

	const UFont GetDroidSansMono() property {
		return Cast<UFont>(LoadObject(nullptr, "/Engine/EngineFonts/DroidSansMono.DroidSansMono")); 
	}

	const UFont GetRobotoDistanceField() property {
		return Cast<UFont>(LoadObject(nullptr, "/Engine/EngineFonts/RobotoDistanceField.RobotoDistanceField")); 
	}
}

namespace FFontOutlineSettings
{
	/**
	 *	@param OutlineSize		Size of the outline in slate units (at 1.0 font scale this unit is a pixel)
	 *  @param OutlineColor		The color of the outline for any character in this font
	 *	@param OutlineMaterial	Optional material to apply to the outline
	 *	@param bApplyOutlineToDropShadows When enabled the outline will be applied to any drop shadow that uses this font
	 *	@param bSeparateFillAlpha When enabled the outline will be completely translucent where the filled area will be. This allows for a separate fill alpha value. The trade off when enabling this is slightly worse quality for completely opaque fills where the inner outline border meets the fill area
	 */
	const FFontOutlineSettings New(
		int32 OutlineSize,
		FLinearColor OutlineColor = FLinearColor::Black, 
		UObject OutlineMaterial = nullptr, 
		bool bApplyOutlineToDropShadows = false, 
		bool bSeparateFillAlpha = false
	) {
		FFontOutlineSettings Settings;
		Settings.OutlineColor = OutlineColor;
		Settings.OutlineMaterial = OutlineMaterial;
		Settings.OutlineSize = OutlineSize;
		Settings.bApplyOutlineToDropShadows = bApplyOutlineToDropShadows;
		Settings.bSeparateFillAlpha = bSeparateFillAlpha;
		return Settings; 
	}

	const FFontOutlineSettings None = New(0, FLinearColor::Transparent);
}