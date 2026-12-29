import HazeLib;
import HazeLib.Utility.Extensions.FFileHelper;
import HazeLib.Utility.Extensions.Time;

enum EModLogLevel
{
	TRACE,
	DEBUG,
	INFO,
	WARNING,
	ERROR,
	CRITICAL,
	NONE
};

class UModLogEntry : UObject
{
	FString Timestamp;
	FString Message;
	EModLogLevel Level;
	FLinearColor Color = FLinearColor::Transparent;
	FName TypefaceFontName = n"Regular";
	FString LogFile;
	float Seconds = -1.f;
	float ElapsedSeconds = -1.f;
	UTextBlock TextBlock = nullptr;

	FString GetRawMessage(){ return Message; }
	FString GetTimestampedMessage(){ return "[" + Timestamp + "] " + Message; }
}

UCLASS(Config = ModCore)
class UModLogger : UMod
{
	default ModName = "File Logger (HazeLib)";
    default ModID = "com.hazelightmodding.logger";
    default Version = "1.0.0";

	TArray<UModLogEntry> Output;

	// Change these to INFO at launch
	UPROPERTY(Config)
	EModLogLevel LogLevel = EModLogLevel::TRACE;
	UPROPERTY(Config)
	EModLogLevel PrintLevel = EModLogLevel::TRACE;

	UFUNCTION(BlueprintOverride)
	void OnLoad()
	{
		Log("\n\nNEW SESSION\n");
		LoadConfig();
		SaveConfig();
	}

	FString GetDefaultLogFileName()
	{
		return "ItTakesTwo_Mod";
	}

	void LogToFile(FString Log, FString InFileName = "")
	{
		FString FileName = InFileName;
		if (FileName == "")
			FileName = GetDefaultLogFileName();

		FString File = Paths::ProjectLogDir() + FileName + ".log";
		FFileHelper::AppendStringToFile(Log + "\n", File); 
	}

	void Log(UModLogEntry LogEntry)
	{
		if (LogEntry.Level < LogLevel)
			return;

		FString LevelAsString = ("[" + LevelToString(LogEntry.Level) + "]").LeftPad(12);		
		FString CurrentTimeAsString = Time::GetCurrentDateTimeAsString().RightPad(26);
		FString Message = CurrentTimeAsString + " " + LevelAsString + " | " + LogEntry.GetRawMessage();

		LogToFile(Message, LogEntry.LogFile);
	}

	void Log(FString Message, EModLogLevel Level = EModLogLevel::INFO)
	{
		UModLogEntry Entry = UModLogEntry();

		Entry.Level = Level;
		Entry.Message = Message;

		Log(Entry);
	}

	FString LevelToString(EModLogLevel Level)
	{
		switch (Level)
		{
			case EModLogLevel::TRACE: 		return "TRACE";
			case EModLogLevel::DEBUG: 		return "DEBUG";
			case EModLogLevel::INFO: 		return "INFO";
			case EModLogLevel::WARNING: 	return "WARNING";
			case EModLogLevel::ERROR:		return "ERROR";
			case EModLogLevel::CRITICAL: 	return "CRITICAL";
		}

		return "NONE";
	}

	FName LevelToName(EModLogLevel Level)
	{
		switch (Level)
		{
			case EModLogLevel::TRACE: 		return n"TRACE";
			case EModLogLevel::DEBUG: 		return n"DEBUG";
			case EModLogLevel::INFO: 		return n"INFO";
			case EModLogLevel::WARNING: 	return n"WARNING";
			case EModLogLevel::ERROR:		return n"ERROR";
			case EModLogLevel::CRITICAL: 	return n"CRITICAL";
		}

		return n"NONE";
	}

	EModLogLevel StringToLevel(FString Level)
	{
		if (Level == "TRACE")		return EModLogLevel::TRACE;
		if (Level == "DEBUG") 		return EModLogLevel::DEBUG;
		if (Level == "INFO") 		return EModLogLevel::INFO;
		if (Level == "WARNING") 	return EModLogLevel::WARNING;
		if (Level == "ERROR")		return EModLogLevel::ERROR;
		if (Level == "CRITICAL") 	return EModLogLevel::CRITICAL;

		return EModLogLevel::NONE;
	}

	bool AddToOutput(UModLogEntry Entry)
	{
		if (Entry.Level < PrintLevel)
			return false;

		return Output.AddUnique(Entry);
	}

	bool RemoveFromOutput(UModLogEntry Entry)
	{
		return Output.Remove(Entry);
	}

	void Print(FString Message, float Seconds = 4.0f, EModLogLevel Level = EModLogLevel::INFO)
	{
		UModLogEntry Entry = UModLogEntry();

		Entry.Level = Level;
		Entry.Message = Message;
		Entry.Seconds = Seconds;

		Log(Entry);
		AddToOutput(Entry);
	}
}


namespace HazeLib 
{
	FString GetLogFilePath()
	{
		return Paths::ProjectLogDir() + "ItTakesTwo_Mod.log";
	}
	void LogToFile(FString Log)
	{
		FFileHelper::AppendStringToFile(Log + "\n", GetLogFilePath()); 
	}

}