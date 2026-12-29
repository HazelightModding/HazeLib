delegate FDateTime FAdd_DateTimeDateTime(FDateTime& A, FDateTime& B);
delegate FDateTime FAdd_DateTimeTimespan(FDateTime& A, FTimespan& B);
//delegate void FBreakDateTime(FDateTime InDateTime, int32 Year, int32 Month, int32 Day, int32 Hour, int32 Minute, int32 Second, int32 Millisecond);
delegate FDateTime FNow();
delegate FDateTime FUtcNow();
//delegate int32 FGetYear(const FDateTime A);
//delegate int32 FGetHour(const FDateTime A);
delegate int32 FDaysInYear(int32 Year);
delegate int32 FDaysInMonth(int32 Year, int32 Month);

class UKismetMathWrapper : UObject
{
	UObject Object;

	UKismetMathWrapper()
	{
		TArray<UClass> AllClasses = UClass::GetAllSubclassesOf(UBlueprintFunctionLibrary::StaticClass());
		for (UClass BPFL : AllClasses)
		{
			if (BPFL.Name == n"KismetMathLibrary")
			{
				Object = BPFL.DefaultObject; // Maybe shouldn't use the default object but it works?
				break;
			}
				
		}
	}

	/**
	 * DATE TIME FUNCTIONS
	 */

	private FNow _Now;
	// Gets the current time.
	// To display it atm, use together with Text::AsDateTime_DateTime(), as the Get functions here doesn't work.
	UFUNCTION()
	FDateTime Now()
	{
		if (!_Now.IsBound())
		{
			_Now.BindUFunction(Object, n"Now");

			if (!_Now.IsBound())
			{
				return FDateTime();
			}
		}

		return _Now.Execute();
	}

	private FUtcNow _UtcNow;
	// Gets the current time.
	// To display it atm, use together with Text::AsDateTime_DateTime(), as the Get functions here doesn't work.
	UFUNCTION()
	FDateTime UtcNow()
	{
		if (!_UtcNow.IsBound())
		{
			_UtcNow.BindUFunction(Object, n"UtcNow");

			if (!_UtcNow.IsBound())
			{
				return FDateTime();
			}
		}

		return _UtcNow.Execute();
	}

	private FAdd_DateTimeDateTime _Add_DateTimeDateTime;
	UFUNCTION()
	FDateTime Add_DateTimeDateTime(FDateTime& A, FDateTime& B)
	{
		if (!_Add_DateTimeDateTime.IsBound())
		{
			_Add_DateTimeDateTime.BindUFunction(Object, n"Add_DateTimeDateTime");

			if (!_Add_DateTimeDateTime.IsBound())
			{
				return FDateTime();
			}
		}

		return _Add_DateTimeDateTime.Execute(A, B);
	}

	private FAdd_DateTimeTimespan _Add_DateTimeTimespan;
	UFUNCTION()
	FDateTime Add_DateTimeTimespan(FDateTime& A, FTimespan& B)
	{
		if (!_Add_DateTimeTimespan.IsBound())
		{
			_Add_DateTimeTimespan.BindUFunction(Object, n"Add_DateTimeTimespan");

			if (!_Add_DateTimeTimespan.IsBound())
			{
				return FDateTime();
			}
		}

		return _Add_DateTimeTimespan.Execute(A, B);
	}

    /*
	private FBreakDateTime _BreakDateTime;
	UFUNCTION()
	// Doesn't work. Probably some signature mismatch. Only returns 0.
	void BreakDateTime(FDateTime& InDateTime, int32& Year, int32& Month, int32& Day, int32& Hour, int32& Minute, int32& Second, int32& Millisecond)
	{
		if (!_BreakDateTime.IsBound())
		{
			_BreakDateTime.BindUFunction(Object, n"BreakDateTime");

			if (!_BreakDateTime.IsBound())
			{
				return;
			}
		}

		_BreakDateTime.Execute(InDateTime, Year, Month, Day, Hour, Minute, Second, Millisecond);
	}

	private FGetYear _GetYear;
	UFUNCTION()
	// Doesn't work. Probably some signature mismatch. Only returns 0.
	int32 GetYear(const FDateTime& A)
	{
		if (!_GetYear.IsBound())
		{
			_GetYear.BindUFunction(Object, n"GetYear");

			if (!_GetYear.IsBound())
			{
				return -1;
			}
		}

		return _GetYear.Execute(A);
	}

	private FGetHour _GetHour;
	// Doesn't work. Probably some signature mismatch. Only returns 0.
	UFUNCTION()
	int32 GetHour(const FDateTime& A)
	{
		if (!_GetHour.IsBound())
		{
			_GetHour.BindUFunction(Object, n"GetHour");

			if (!_GetHour.IsBound())
			{
				return -1;
			}
		}

		return _GetHour.Execute(A);
	}*/

	private FDaysInMonth _DaysInMonth;
	UFUNCTION()
	int32 DaysInMonth(int32 Year, int32 Month)
	{
		if (!_DaysInMonth.IsBound())
		{
			_DaysInMonth.BindUFunction(Object, n"DaysInMonth");

			if (!_DaysInMonth.IsBound())
			{
				return -1;
			}
		}		

		return _DaysInMonth.Execute(Year, Month);
	}

	private FDaysInYear _DaysInYear;
	UFUNCTION()
	int32 DaysInYear(int32 Year)
	{
		if (!_DaysInYear.IsBound())
		{
			_DaysInYear.BindUFunction(Object, n"DaysInYear");

			if (!_DaysInYear.IsBound())
			{
				return -1;
			}
		}		

		return _DaysInYear.Execute(Year);
	}


}
