/*
Useful extensions to the `UTexture2D` namespace.

Most functions here are Getters for common built-in textures.
*/

namespace UTexture2D 
{
    UTexture2D LoadFromDisk(FString Path) {
		return Rendering::ImportFileAsTexture2D(Paths::ProjectDir() + Path);
	}

	UTexture2D Load(FString Path, UObject Outer = nullptr) {
		return Cast<UTexture2D>(LoadObject(Outer, Path));
	}

	UTexture2D GetHeaderBox() property {
		return Load("/Game/GUI/Common/HeaderBox.HeaderBox"); 
	}

	UTexture2D GetHeaderBox_Wide() property {
		return Load("/Game/GUI/Common/HeaderBox_Wide.HeaderBox_Wide"); 
	}

	UTexture2D GetHoldingDeviceNoise() property {
		return Load("/Game/GUI/Common/HoldingDeviceNoise.HoldingDeviceNoise"); 
	}

	UTexture2D GetMenuRowBox() property {
		return Load("/Game/GUI/Common/MenuRowBox.MenuRowBox"); 
	}

	UTexture2D GetBorder_Rounded() property {
		return Load("/Game/GUI/Common/Border_Rounded.Border_Rounded"); 
	}

	UTexture2D GetBorder_Rounded_Shadow() property {
		return Load("/Game/GUI/Common/Border_Rounded_Shadow.Border_Rounded_Shadow"); 
	}

	UTexture2D GetBorder_Banner_Texture() property {
		return Load("/Game/GUI/Common/Border_Banner_Texture.Border_Banner_Texture"); 
	}

	UTexture2D GetHeart() property {
		return Load("/Game/GUI/HUD/Lives/Heart.Heart"); 
	}

	UTexture2D GetBrokenHeart() property {
		return Load("/Game/GUI/HUD/Lives/BrokenHeart.BrokenHeart"); 
	}

	UTexture2D GetIndicator_Triangle() property {
		return Load("/Game/GUI/HUD/Indicator/Indicator_Triangle.Indicator_Triangle"); 
	}

	UTexture2D GetStealthBar() property {
		return Load("/Game/GUI/HUD/Indicator/StealthBar.StealthBar"); 
	}

	UTexture2D GetStealthBar_Icon() property {
		return Load("/Game/GUI/HUD/Indicator/StealthBar_Icon.StealthBar_Icon"); 
	}

	UTexture2D GetAmmo_Bracket() property {
		return Load("/Game/GUI/HUD/Crosshair/Textures/Ammo_Bracket.Ammo_Bracket"); 
	}

	UTexture2D GetAmmo_Nail() property {
		return Load("/Game/GUI/HUD/Crosshair/Textures/Ammo_Nail.Ammo_Nail"); 
	}

	UTexture2D GetAmmo_Snowball() property {
		return Load("/Game/GUI/HUD/Crosshair/Textures/Ammo_Snowball.Ammo_Snowball"); 
	}

	UTexture2D GetCrosshair_Arrow() property {
		return Load("/Game/GUI/HUD/Crosshair/Textures/Crosshair_Arrow.Crosshair_Arrow"); 
	}

	UTexture2D GetCrosshair_Circle_Small() property {
		return Load("/Game/GUI/HUD/Crosshair/Textures/Crosshair_Circle_Small.Crosshair_Circle_Small"); 
	}

	UTexture2D GetCrosshair_Circle() property {
		return Load("/Game/GUI/HUD/Crosshair/Textures/Crosshair_Circle.Crosshair_Circle"); 
	}

	UTexture2D GetCrosshair_Cross() property {
		return Load("/Game/GUI/HUD/Crosshair/Textures/Crosshair_Cross.Crosshair_Cross"); 
	}

	UTexture2D GetCrosshair_Disabled() property {
		return Load("/Game/GUI/HUD/Crosshair/Textures/Crosshair_Disabled.Crosshair_Disabled"); 
	}

	UTexture2D GetCrosshair_Dot() property {
		return Load("/Game/GUI/HUD/Crosshair/Textures/Crosshair_Dot.Crosshair_Dot"); 
	}

	UTexture2D GetCrosshair_Tri() property {
		return Load( "/Game/GUI/HUD/Crosshair/Textures/Crosshair_Tri.Crosshair_Tri"); 
	}

	UTexture2D GetDunger_Line() property {
		return Load("/Game/GUI/HUD/Crosshair/Textures/Dunger_Line.Dunger_Line"); 
	}

	UTexture2D GetPlungerDunger_Crosshair() property {
		return Load("/Game/GUI/HUD/Crosshair/Textures/PlungerDunger_Crosshair.PlungerDunger_Crosshair"); 
	}

	UTexture2D GetAbilityBorder_Texture() property {
		return Load("/Game/GUI/HUD/Castle/AbilityBorder_Texture.AbilityBorder_Texture"); 
	}

	UTexture2D GetUltimateAbilityProgressBarTexture() property {
		return Load("/Game/GUI/HUD/Castle/UltimateAbilityProgressBarTexture.UltimateAbilityProgressBarTexture"); 
	}

	UTexture2D Get2dFight_HealthBar() property {
		return Load("/Game/GUI/2dFight/2dFight_HealthBar.2dFight_HealthBar"); 
	}

	UTexture2D Get2dFight_Ko_Bg() property {
		return Load("/Game/GUI/2dFight/2dFight_Ko_Bg.2dFight_Ko_Bg"); 
	}

	UTexture2D Get2dFight_Ko() property {
		return Load("/Game/GUI/2dFight/2dFight_Ko.2dFight_Ko"); 
	}

	UTexture2D Get2dFight_Portrait_May() property {
		return Load("/Game/GUI/2dFight/2dFight_Portrait_May.2dFight_Portrait_May"); 
	}

	UTexture2D Get2dFight_Portrait_Rascal() property {
		return Load("/Game/GUI/2dFight/2dFight_Portrait_Rascal.2dFight_Portrait_Rascal"); 
	}

	UTexture2D Get2dFight_TimeSlot() property {
		return Load("/Game/GUI/2dFight/2dFight_TimeSlot.2dFight_TimeSlot"); 
	}

	UTexture2D GetClockwork_Couple_Marker_Flower() property {
		return Load("/Game/GUI/ActorMarker/MarkerIcons/Textures/Clockwork_Couple_Marker_Flower.Clockwork_Couple_Marker_Flower"); 
	}

	UTexture2D GetClockwork_Couple_Marker_Heart() property {
		return Load("/Game/GUI/ActorMarker/MarkerIcons/Textures/Clockwork_Couple_Marker_Heart.Clockwork_Couple_Marker_Heart"); 
	}

	UTexture2D GetFuseCrab_Marker() property {
		return Load("/Game/GUI/ActorMarker/MarkerIcons/Textures/FuseCrab_Marker.FuseCrab_Marker"); 
	}

	UTexture2D GetPlayerMarker() property {
		return Load("/Game/GUI/ActorMarker/MarkerIcons/Textures/PlayerMarker.PlayerMarker"); 
	}

	UTexture2D GetWaypoint_Marker() property {
		return Load("/Game/GUI/ActorMarker/MarkerIcons/Textures/Waypoint_Marker.Waypoint_Marker"); 
	}

	UTexture2D GetBirdStar_Backdrop() property {
		return Load("/Game/GUI/BirdStar/BirdStar_Backdrop.BirdStar_Backdrop"); 
	}

	UTexture2D GetBirdStar_StartScreen() property {
		return Load("/Game/GUI/BirdStar/BirdStar_StartScreen.BirdStar_StartScreen"); 
	}

	UTexture2D GetButtonMashIndicator() property {
		return Load("/Game/GUI/ButtonMash/Textures/ButtonMashIndicator.ButtonMashIndicator"); 
	}

	UTexture2D GetContextIcon_DinoSlam() property {
		return Load("/Game/GUI/ContextIcons/Textures/ContextIcon_DinoSlam.ContextIcon_DinoSlam"); 
	}

	UTexture2D GetContextIcon_Explodable() property {
		return Load("/Game/GUI/ContextIcons/Textures/ContextIcon_Explodable.ContextIcon_Explodable"); 
	}

	UTexture2D GetContextIcon_Garden_VineWhip() property {
		return Load("/Game/GUI/ContextIcons/Textures/ContextIcon_Garden_VineWhip.ContextIcon_Garden_VineWhip"); 
	}

	UTexture2D GetContextIcon_Garden_Water() property {
		return Load("/Game/GUI/ContextIcons/Textures/ContextIcon_Garden_Water.ContextIcon_Garden_Water"); 
	}

	UTexture2D GetContextIcon_GroundPound() property {
		return Load("/Game/GUI/ContextIcons/Textures/ContextIcon_GroundPound.ContextIcon_GroundPound"); 
	}

	UTexture2D GetContextIcon_Magnet() property {
		return Load("/Game/GUI/ContextIcons/Textures/ContextIcon_Magnet.ContextIcon_Magnet"); 
	}

	UTexture2D GetContextIcon_Music_Cymbal() property {
		return Load("/Game/GUI/ContextIcons/Textures/ContextIcon_Music_Cymbal.ContextIcon_Music_Cymbal"); 
	}

	UTexture2D GetContextIcon_Music_Shout() property {
		return Load("/Game/GUI/ContextIcons/Textures/ContextIcon_Music_Shout.ContextIcon_Music_Shout"); 
	}

	UTexture2D GetContextIcon_Music_Song() property {
		return Load("/Game/GUI/ContextIcons/Textures/ContextIcon_Music_Song.ContextIcon_Music_Song"); 
	}

	UTexture2D GetContextIcon_NailRecall() property {
		return Load("/Game/GUI/ContextIcons/Textures/ContextIcon_NailRecall.ContextIcon_NailRecall"); 
	}

	UTexture2D GetContextIcon_NailSwing() property {
		return Load("/Game/GUI/ContextIcons/Textures/ContextIcon_NailSwing.ContextIcon_NailSwing"); 
	}

	UTexture2D GetContextIcon_NailThrowTarget() property {
		return Load("/Game/GUI/ContextIcons/Textures/ContextIcon_NailThrowTarget.ContextIcon_NailThrowTarget"); 
	}

	UTexture2D GetContextIcon_SwingPoint() property {
		return Load("/Game/GUI/ContextIcons/Textures/ContextIcon_SwingPoint.ContextIcon_SwingPoint"); 
	}

	UTexture2D GetContextIcon_Time_TimeControl() property {
		return Load("/Game/GUI/ContextIcons/Textures/ContextIcon_Time_TimeControl.ContextIcon_Time_TimeControl"); 
	}

	UTexture2D GetArrowkeys_Fill() property {
		return Load("/Game/GUI/InputIcon/Textures/Arrowkeys_Fill.Arrowkeys_Fill"); 
	}

	UTexture2D GetArrowkeys_Outline() property {
		return Load("/Game/GUI/InputIcon/Textures/Arrowkeys_Outline.Arrowkeys_Outline"); 
	}

	UTexture2D GetDot() property {
		return Load("/Game/GUI/InputIcon/Textures/Dot.Dot"); 
	}

	UTexture2D GetFrame_Circle() property {
		return Load("/Game/GUI/InputIcon/Textures/Frame_Circle.Frame_Circle"); 
	}

	UTexture2D GetFrame_Rect() property {
		return Load("/Game/GUI/InputIcon/Textures/Frame_Rect.Frame_Rect"); 
	}

	UTexture2D GetFrame_Square() property {
		return Load("/Game/GUI/InputIcon/Textures/Frame_Square.Frame_Square"); 
	}

	UTexture2D GetPC_Enter() property {
		return Load("/Game/GUI/InputIcon/Textures/PC_Enter.PC_Enter"); 
	}

	UTexture2D GetPC_Mouse_Buttons() property {
		return Load("/Game/GUI/InputIcon/Textures/PC_Mouse_Buttons.PC_Mouse_Buttons"); 
	}

	UTexture2D GetPC_Mouse_LMB() property {
		return Load("/Game/GUI/InputIcon/Textures/PC_Mouse_LMB.PC_Mouse_LMB"); 
	}

	UTexture2D GetPC_Mouse_MMB() property {
		return Load("/Game/GUI/InputIcon/Textures/PC_Mouse_MMB.PC_Mouse_MMB"); 
	}

	UTexture2D GetPC_Mouse_RMB() property {
		return Load("/Game/GUI/InputIcon/Textures/PC_Mouse_RMB.PC_Mouse_RMB"); 
	}

	UTexture2D GetPC_Mouse() property {
		return Load("/Game/GUI/InputIcon/Textures/PC_Mouse.PC_Mouse"); 
	}

	UTexture2D GetPC_Spacebar() property {
		return Load("/Game/GUI/InputIcon/Textures/PC_Spacebar.PC_Spacebar"); 
	}

	UTexture2D GetStickIcon_Arrows() property {
		return Load("/Game/GUI/InputIcon/Textures/StickIcon_Arrows.StickIcon_Arrows"); 
	}

	UTexture2D GetStickIcon() property {
		return Load("/Game/GUI/InputIcon/Textures/StickIcon.StickIcon"); 
	}

	UTexture2D GetFrame_PS4_L1() property {
		return Load("/Game/GUI/InputIcon/Textures/PS4/Frame_PS4_L1.Frame_PS4_L1"); 
	}

	UTexture2D GetFrame_PS4_L2() property {
		return Load("/Game/GUI/InputIcon/Textures/PS4/Frame_PS4_L2.Frame_PS4_L2"); 
	}

	UTexture2D GetFrame_PS4_R1() property {
		return Load("/Game/GUI/InputIcon/Textures/PS4/Frame_PS4_R1.Frame_PS4_R1"); 
	}

	UTexture2D GetFrame_PS4_R2() property {
		return Load("/Game/GUI/InputIcon/Textures/PS4/Frame_PS4_R2.Frame_PS4_R2"); 
	}

	UTexture2D GetPS4_Circle() property {
		return Load("/Game/GUI/InputIcon/Textures/PS4/PS4_Circle.PS4_Circle"); 
	}

	UTexture2D GetPS4_L1() property {
		return Load("/Game/GUI/InputIcon/Textures/PS4/PS4_L1.PS4_L1"); 
	}

	UTexture2D GetPS4_L2() property {
		return Load("/Game/GUI/InputIcon/Textures/PS4/PS4_L2.PS4_L2"); 
	}

	UTexture2D GetPS4_Menu() property {
		return Load("/Game/GUI/InputIcon/Textures/PS4/PS4_Menu.PS4_Menu"); 
	}

	UTexture2D GetPS4_R1() property {
		return Load("/Game/GUI/InputIcon/Textures/PS4/PS4_R1.PS4_R1"); 
	}

	UTexture2D GetPS4_R2() property {
		return Load("/Game/GUI/InputIcon/Textures/PS4/PS4_R2.PS4_R2"); 
	}

	UTexture2D GetPS4_Square() property {
		return Load("/Game/GUI/InputIcon/Textures/PS4/PS4_Square.PS4_Square"); 
	}

	UTexture2D GetPS4_Triangle() property {
		return Load("/Game/GUI/InputIcon/Textures/PS4/PS4_Triangle.PS4_Triangle"); 
	}

	UTexture2D GetPS4_X() property {
		return Load("/Game/GUI/InputIcon/Textures/PS4/PS4_X.PS4_X"); 
	}

	UTexture2D GetFrame_Xbox_LB() property {
		return Load("/Game/GUI/InputIcon/Textures/XboxOne/Frame_Xbox_LB.Frame_Xbox_LB"); 
	}

	UTexture2D GetFrame_Xbox_LT() property {
		return Load("/Game/GUI/InputIcon/Textures/XboxOne/Frame_Xbox_LT.Frame_Xbox_LT"); 
	}

	UTexture2D GetFrame_Xbox_RB() property {
		return Load("/Game/GUI/InputIcon/Textures/XboxOne/Frame_Xbox_RB.Frame_Xbox_RB"); 
	}

	UTexture2D GetFrame_Xbox_RT() property {
		return Load("/Game/GUI/InputIcon/Textures/XboxOne/Frame_Xbox_RT.Frame_Xbox_RT"); 
	}

	UTexture2D GetXbox_A() property {
		return Load("/Game/GUI/InputIcon/Textures/XboxOne/Xbox_A.Xbox_A"); 
	}

	UTexture2D GetXbox_B() property {
		return Load("/Game/GUI/InputIcon/Textures/XboxOne/Xbox_B.Xbox_B"); 
	}

	UTexture2D GetXbox_LB() property {
		return Load("/Game/GUI/InputIcon/Textures/XboxOne/Xbox_LB.Xbox_LB"); 
	}

	UTexture2D GetXbox_LT() property {
		return Load("/Game/GUI/InputIcon/Textures/XboxOne/Xbox_LT.Xbox_LT"); 
	}

	UTexture2D GetXbox_Menu() property {
		return Load("/Game/GUI/InputIcon/Textures/XboxOne/Xbox_Menu.Xbox_Menu"); 
	}

	UTexture2D GetXbox_RB() property {
		return Load("/Game/GUI/InputIcon/Textures/XboxOne/Xbox_RB.Xbox_RB"); 
	}

	UTexture2D GetXbox_RT() property {
		return Load("/Game/GUI/InputIcon/Textures/XboxOne/Xbox_RT.Xbox_RT"); 
	}

	UTexture2D GetXbox_X() property {
		return Load("/Game/GUI/InputIcon/Textures/XboxOne/Xbox_X.Xbox_X"); 
	}

	UTexture2D GetXbox_Y() property {
		return Load("/Game/GUI/InputIcon/Textures/XboxOne/Xbox_Y.Xbox_Y"); 
	}
}