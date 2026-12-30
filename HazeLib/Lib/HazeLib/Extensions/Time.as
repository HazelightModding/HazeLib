/*
Useful extensions to the `Time` namespace.
*/

import Lib.HazeLib.Modules.Wrappers;

namespace Time
{
	FDateTime Now() {
		return UKismetMathWrapper().Now();
	}

	FDateTime UtcNow() {
		return UKismetMathWrapper().UtcNow();
	}

	FString GetCurrentDateTimeAsString() {
		return Text::AsDateTime_DateTime(UKismetMathWrapper().Now()).ToString();
	}

	FString GetCurrentDateAsString() {
		return Text::AsDate_DateTime(UKismetMathWrapper().Now()).ToString();
	}

	FString GetCurrentTimeAsString() {
		return Text::AsTime_DateTime(UKismetMathWrapper().Now()).ToString();
	}

}