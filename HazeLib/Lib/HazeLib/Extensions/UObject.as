/*
Useful extensions to the `UObject` namespace.
*/

namespace UObject
{
	FString GetAddressAsString(UObject Object) {
		// UObject.ToString() returns this: { UObject.Name (UObject.Class.Name) at Hex_Address }
		// For example: { WBP_HazeDebugInfo_C_2147482207 (WBP_HazeDebugInfo_C) at 0xe9bda880 }

		FString ObjString = Object.ToString();
		int AddressIndex = ObjString.Find("0x", ESearchCase::IgnoreCase, ESearchDir::FromEnd );

		ObjString = ObjString.RightChop(AddressIndex);
		ObjString = ObjString.LeftChop(2); 

		return ObjString;
	}
}