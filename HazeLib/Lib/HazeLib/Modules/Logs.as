/*
HazeLib module for logging things.

Currently only logs to file although it will eventually
log to a console in game.

WARNING: Since UModLogger gets loaded before any UModSingletons or UMods
You cannot rely on them existing or you will break something.
*/

import Lib.HazeLib.Modules.Loader;
import Lib.HazeLib.Modules.Extensions;
import Lib.HazeLib.Modules.Statics;

namespace HazeLib 
{
    class UModLogEntry : UObject
    {
        FString Timestamp;
        FString Message;
        HazeLib::EModLogLevel Level;
        FLinearColor Color = FLinearColor::Transparent;
        FName TypefaceFontName = n"Regular";
        FString LogFile;
        float Seconds = -1.f;
        float ElapsedSeconds = -1.f;
        UTextBlock TextBlock = nullptr;

        FString GetRawMessage(){ return Message; }
        FString GetTimestampedMessage(){ return "[" + Timestamp + "] " + Message; }
    }

    UCLASS(Config = HazeLib)
    class UModLogger : UMod
    {
        default ModName = "Logging Subsystem (HazeLib)";
        default ModID = "com.hazelightmodding.logger";
        default Version = "@{HAZELIB_VERSION}";

        default bHidden = true;

        TArray<UModLogEntry> Output;

        // Change these to INFO at launch
        UPROPERTY(Config)
        HazeLib::EModLogLevel LogLevel = HazeLib::EModLogLevel::TRACE;
        UPROPERTY(Config)
        HazeLib::EModLogLevel PrintLevel = HazeLib::EModLogLevel::TRACE;

        UFUNCTION(BlueprintOverride)
        void OnLoad() {
            // Clear default log file
            FFileHelper::SaveStringToFile("", HazeLib::GetDefaultLogFilePath());

            Log("NEW SESSION!");
            LoadConfig();
            SaveConfig();
        }

        UFUNCTION(BlueprintOverride)
        void OnUnload() {
            Log("SESSION EXIT!");
            SaveConfig();
        }

        void LogToFile(FString Log, FString InFileName = "") {
            FString FileName = InFileName;
            if (FileName == "")
                FileName = GetDefaultLogFileName();

            FString File = Paths::ProjectLogDir() + FileName + ".log";
            FFileHelper::AppendStringToFile(Log + "\n", File); 
        }

        void Log(UModLogEntry LogEntry) {
            if (LogEntry.Level < LogLevel)
                return;

            FString LevelAsString = ("[" + LevelToString(LogEntry.Level) + "]").LeftPad(12);		
            FString CurrentTimeAsString = Time::GetCurrentDateTimeAsString().RightPad(26);
            FString Message = CurrentTimeAsString + " " + LevelAsString + " | " + LogEntry.GetRawMessage();

            LogToFile(Message, LogEntry.LogFile);
        }

        void Log(FString Message, HazeLib::EModLogLevel Level = HazeLib::EModLogLevel::INFO, bool bLogToFile = true) {
            UModLogEntry Entry = UModLogEntry();

            Entry.Level = Level;
            Entry.Message = Message;

            if(bLogToFile) {
                Entry.LogFile = ""; //allow the Log function to decide the path
            }

            Log(Entry);
        }

        FString LevelToString(HazeLib::EModLogLevel Level) {
            return LevelToName(Level).ToString();
        }

        FName LevelToName(HazeLib::EModLogLevel Level) {
            switch (Level)
            {
                case HazeLib::EModLogLevel::TRACE: 		return n"TRACE";
                case HazeLib::EModLogLevel::DEBUG: 		return n"DEBUG";
                case HazeLib::EModLogLevel::INFO: 		return n"INFO";
                case HazeLib::EModLogLevel::WARNING: 	return n"WARNING";
                case HazeLib::EModLogLevel::ERROR:		return n"ERROR";
                case HazeLib::EModLogLevel::CRITICAL: 	return n"CRITICAL";
            }

            return n"NONE";
        }

        HazeLib::EModLogLevel NameToLevel(FName Level) {
            return(StringToLevel(Level.ToString()));
        }

        HazeLib::EModLogLevel StringToLevel(FString Level) {
            if (Level == "TRACE")		return HazeLib::EModLogLevel::TRACE;
            if (Level == "DEBUG") 		return HazeLib::EModLogLevel::DEBUG;
            if (Level == "INFO") 		return HazeLib::EModLogLevel::INFO;
            if (Level == "WARNING") 	return HazeLib::EModLogLevel::WARNING;
            if (Level == "ERROR")		return HazeLib::EModLogLevel::ERROR;
            if (Level == "CRITICAL") 	return HazeLib::EModLogLevel::CRITICAL;

            return HazeLib::EModLogLevel::NONE;
        }

        bool AddToOutput(UModLogEntry Entry) {
            if (Entry.Level < PrintLevel)
                return false;

            return Output.AddUnique(Entry);
        }

        bool RemoveFromOutput(UModLogEntry Entry) {
            return Output.Remove(Entry);
        }

        void Print(FString Message, float Seconds = 4.0f, HazeLib::EModLogLevel Level = HazeLib::EModLogLevel::INFO) {
            UModLogEntry Entry = UModLogEntry();

            Entry.Level = Level;
            Entry.Message = Message;
            Entry.Seconds = Seconds;

            Log(Entry);
            AddToOutput(Entry);
        }
    }

	void LogToFile(FString Log, FString InFileName = "") {
        HazeLib::GetLogger().LogToFile(Log, InFileName);
	}

	void Log(FString Message, HazeLib::EModLogLevel Level = HazeLib::EModLogLevel::INFO, bool bLogToFile = true) {
		HazeLib::GetLogger().Log(Message, Level, bLogToFile);
	}

    void LogFatal(FString Message, HazeLib::EModLogLevel Level = HazeLib::EModLogLevel::CRITICAL, bool bLogToFile = true) {
		Log(Message, Level, bLogToFile);
        System::Exit();
	}

    FString GetDefaultLogFileName() {
        return "ItTakesTwo_Mod";
    }

    FString GetDefaultLogFilePath() {
        return Paths::ProjectLogDir() + GetDefaultLogFileName() + ".log";
    }

    UModLogger GetLogger() {
        return Cast<UModLogger>(HazeLib::GetLoader().GetMod("com.hazelightmodding.logger"));
    }
}

// Wrapper to HazeLib::Log put in global space to be imported by itself
// This is used in modules that are imported by Logs.as that still need Logging functionality.
void HazeLib_Log(FString Message, HazeLib::EModLogLevel Level, bool bLogToFile) {
    HazeLib::Log(Message, Level, bLogToFile);
}

// Wrapper to HazeLib::LogFatal put in global space to be imported by itself
// This is used in modules that are imported by Logs.as that still need Logging functionality.
void HazeLib_LogFatal(FString Message, HazeLib::EModLogLevel Level, bool bLogToFile) {
    HazeLib::LogFatal(Message, Level, bLogToFile);
}