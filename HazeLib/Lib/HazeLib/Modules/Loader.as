/*
HazeLib Module for handling mod loading

Maintains lifetime and bindings for:
 * UMod
 * UModSingleton
*/

import Lib.HazeLib.Modules.Extensions;
import Lib.HazeLib.Modules.Statics;

import void HazeLib_Log(FString, HazeLib::EModLogLevel, bool) from "Lib.HazeLib.Modules.Logs";
import void HazeLib_LogFatal(FString, HazeLib::EModLogLevel, bool) from "Lib.HazeLib.Modules.Logs";

// Global scope to be visible without importing the entire library
// Singleton must be referenced in order to Initialize and Tick
void HookHazeLib() {
    HazeLib::GetLoader();
}

namespace HazeLib 
{
    // LOADER

    ULoader GetLoader() {
        return Cast<ULoader>(Game::GetSingleton(ULoader::StaticClass()));
    }

    UCLASS(Config = HazeLib)
    class ULoader : UHazeSingleton {
        TArray<UMod> Mods = TArray<UMod>();
        TArray<UModSingleton> Singletons = TArray<UModSingleton>();

        private FString CurrentLevel;

        private bool bInMainMenu = true;

        UFUNCTION(BlueprintOverride)
        void Initialize() {
            // Load UModLogger first since everything relies on it.
            //
            // Wildly inefficient way to do this but i cant think of anything better atm
            // please fix if you have ideas...
            auto ModClasses = UClass::GetAllSubclassesOf(UMod::StaticClass());
            for(auto ModClass : ModClasses) {
                UMod current = Cast<UMod>(NewObject(this, ModClass));
                if(current.ModID == "com.hazelightmodding.logger") {
                    LoadMod(TSubclassOf<UMod>(ModClass));
                    break;
                }
            }
            if(GetMod("com.hazelightmodding.logger") == nullptr) System::Exit(); //something went terribly wrong

            LoadSingletons(); //load singletons first in case mods use them in OnLoad()
            LoadMods();
        }

        UFUNCTION(BlueprintOverride)
        void Shutdown() {
            for(UMod mod : Mods) {
                if(mod.ModID != "com.hazelightmodding.logger") {
                    UnloadMod(mod);
                }
            }

            for(UModSingleton singleton : Singletons) {
                UnloadSingleton(singleton);
            }

            UnloadMod("com.hazelightmodding.logger");
        }

        // Loads all existing mod classes.
        private void LoadMods() {
            auto ModClasses = UClass::GetAllSubclassesOf(UMod::StaticClass());
            for(auto ModClass : ModClasses) {
                if (ModClass == UMod::StaticClass()) continue; //skip Mod

                LoadModNoEvent(TSubclassOf<UMod>(ModClass));
            }

            // Loop through each mod and trigger its OnLoad() event
            for(auto Mod : Mods) {
                if(!Mod.bIsLoaded) {
                    Mod.OnLoad();
                    Mod.bIsLoaded = true;
                }
            }

            HazeLib_Log("Mods successfully loaded!", HazeLib::EModLogLevel::INFO, true);
        }

        private void LoadSingletons() {
            auto SingletonClasses = UClass::GetAllSubclassesOf(UModSingleton::StaticClass());
            for(auto SingletonClass : SingletonClasses) {
                if (SingletonClass == UModSingleton::StaticClass()) continue; //skip Mod

                LoadSingletonNoEvent(TSubclassOf<UModSingleton>(SingletonClass));
            }

            for(auto Singleton : Singletons) {
                if(!Singleton.bIsLoaded) Singleton.OnLoad();
                Singleton.bIsLoaded = true;
            }
        }

        // Takes the class of the mod.
        // Creates the mod instance and loads it.
        //
        // DOES NOT RUN THE OnLoad() METHOD.
        void LoadModNoEvent(TSubclassOf<UMod> ModClass) {
            if(!ModClass.IsValid()) return;
            
            UMod mod = Cast<UMod>(NewObject(this, ModClass));

            // Invalid mod name / version, crash the game and display message
            // To alert developer in case they forgot
            if(mod.ModName.IsEmpty() || mod.ModID.IsEmpty() || mod.Version.IsEmpty()) {
                const FString ClassName = ModClass.Get().GetName().ToString();
                HazeLib_Log("Could not load UMod Class: [" + ClassName + "] - It does not set default values {ModName, ModID, Version}", HazeLib::EModLogLevel::ERROR, true);
                return;
            }

            if(GetMod(mod.ModID) != nullptr) return; //dont load the mod twice

            // Dont load mod if it is disabled
            if(!mod.bEnabled) return;

            Mods.Add(mod);
        }

        // Takes the class of the mod.
        // Creates the mod instance and loads it.
        void LoadMod(TSubclassOf<UMod> ModClass) {
            LoadModNoEvent(ModClass);
            auto Mod = GetMod(ModClass);

            if(!Mod.bIsLoaded) {
                Mod.OnLoad();
                Mod.bIsLoaded = true;
            }
        }

        // Takes the class of the singleton.
        // Creates the singleton instance and loads it.
        //
        // DOES NOT RUN THE OnLoad() METHOD.
        void LoadSingletonNoEvent(TSubclassOf<UModSingleton> SingletonClass) {
            if(!SingletonClass.IsValid()) return;
            
            UModSingleton singleton = Cast<UModSingleton>(NewObject(this, SingletonClass));

            Singletons.Add(singleton);
        }

        // Takes the class of the singleton.
        // Creates the singleton instance and loads it.
        void LoadSingleton(TSubclassOf<UModSingleton> SingletonClass) {
            LoadSingletonNoEvent(SingletonClass);
            auto Singleton = GetSingleton(SingletonClass);

            if(!Singleton.bIsLoaded) {
                Singleton.OnLoad();
                Singleton.bIsLoaded = true;
            }
        }

        // Gets mod instance by ModId.
        UMod GetMod(FString ID) {
            for(UMod mod : Mods) {
                if(mod.ModID == ID) return mod;
            }

            return nullptr;
        }

        // Gets UMod instance by class.
        UMod GetMod(TSubclassOf<UMod> ModClass) {
            for(auto mod : Mods) {
                if(mod.IsA(Cast<UClass>(ModClass))) return mod;
            }

            return nullptr;
        }

        // Gets UModSingleton instance by class.
        UModSingleton GetSingleton(TSubclassOf<UModSingleton> SingletonClass) {
            for(auto singleton : Singletons) {
                if(singleton.IsA(Cast<UClass>(SingletonClass))) return singleton;
            }

            return nullptr;
        }

        // Takes the ID of a mod and unloads it.
        void UnloadMod(FString ModID) {
            UnloadMod(GetMod(ModID));
        }

        // Takes the instance of a mod and unloads it.
        void UnloadMod(UMod Instance) {
            int idx = Mods.FindIndex(Instance);
            if(idx < 0) return; //mod is not loaded

            if(Instance.bIsLoaded) Instance.OnUnload();
            Mods.RemoveAt(idx);
        }

        // Takes the instance of a singleton and unloads it.
        void UnloadSingleton(UModSingleton Instance) {
            int idx = Singletons.FindIndex(Instance);
            if(idx < 0) return; //mod is not loaded

            Singletons.RemoveAt(idx);
            if(Instance.bIsLoaded) Instance.OnUnload();
        }

        UFUNCTION(BlueprintOverride)
        void Tick(float DeltaTime) {
            FString level = Progress::GetCurrentLevel();

            if(CurrentLevel != level) {
                if(!CurrentLevel.IsEmpty()) {
                    if(level == "/Game/Maps/Main/Menu_BP") {
                        OnMainMenu();
                    } else {
                        OnEnterLevel(level);
                    }
                }
                CurrentLevel = level;
            }

            for(UModSingleton singleton : Singletons) {
                if(singleton.bShouldTick) singleton.Tick(DeltaTime);
            }

            for(UMod mod : Mods) {
                if(mod.bShouldTick) mod.Tick(DeltaTime);
            }
        }

        void OnMainMenu() {
            HazeLib_Log("Returned To Main Menu!", HazeLib::EModLogLevel::INFO, true);

            for(UMod mod : Mods) {
                mod.OnMainMenu();
            }
        }

        void OnEnterLevel(FString LevelName) {
            HazeLib_Log("Entered Level: \"" + LevelName + "\"!", HazeLib::EModLogLevel::INFO, true);

            for(UMod mod : Mods) {
                mod.OnEnterLevel(LevelName);
            }
        }
    }

    //SINGLETON

    // Get singleton by class
    UModSingleton GetSingleton(UClass SingletonClass) {
        return HazeLib::GetLoader().GetSingleton(TSubclassOf<UModSingleton>(SingletonClass));
    }
}

/*
These classes have to be in global namespace because
you aren't allowed to use namespaces in inheritence specification
for some stupid reason.
*/

// Singleton class that doesnt fill up singleton pool and ticks properly
UCLASS()
class UModSingleton : UObject {
    UPROPERTY(BlueprintProtected)
    bool bShouldTick = true;

    UPROPERTY(BlueprintProtected) //set to true when the singleton has been loaded
    bool bIsLoaded = false;

    // Never run super.Tick() as this will disable your ticking.
    UFUNCTION(BlueprintEvent)
    void Tick(float DeltaTime) {
        bShouldTick = false; //set tick to false if Tick() is not overridden.
    }

    UFUNCTION(BlueprintEvent)
    void OnLoad() {}
    UFUNCTION(BlueprintEvent)
    void OnUnload() {}
}

// Mod type meant to reduce patch collisions and make modding more ergonomic
UCLASS()
class UMod : UObject {
    UPROPERTY(BlueprintProtected)
    FString ModName = "";
    UPROPERTY(BlueprintProtected)
    FString ModID = "";
    UPROPERTY(BlueprintProtected)
    FString Version = "";
    
    UPROPERTY(BlueprintProtected)
    bool bHidden = false; //hides the mod from the mod list (used for subystems and internal mods)
    UPROPERTY(BlueprintProtected)
    bool bEnabled = true; //enables the mod

    UPROPERTY(BlueprintProtected)
    bool bShouldTick = true;

    UPROPERTY(BlueprintProtected) //set to true when the mod has been loaded
    bool bIsLoaded = false;

    // Never run super.Tick() as this will disable your ticking.
    UFUNCTION(BlueprintEvent)
    void Tick(float DeltaTime) {
        bShouldTick = false; //set tick to false if Tick() is not overridden.
    }

    UFUNCTION(BlueprintEvent)
    void OnLoad() {}
    UFUNCTION(BlueprintEvent)
    void OnUnload() {}

    UFUNCTION(BlueprintEvent)
    void OnMainMenu() {}
    UFUNCTION(BlueprintEvent)
    void OnEnterLevel(FString LevelName) {}
}