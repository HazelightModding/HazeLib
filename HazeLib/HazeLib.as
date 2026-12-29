import Peanuts.Audio.HazeAudioManager.AudioManagerStatics;

namespace HazeLib {
    // LOADER

    ULoader GetLoader() {
        return Cast<ULoader>(Game::GetSingleton(ULoader::StaticClass()));
    }

    class ULoader : UHazeSingleton {
        TArray<UMod> Mods = TArray<UMod>();
        TArray<UHazeLibSingleton> Singletons = TArray<UHazeLibSingleton>();

        private FString currentLevel;

        void Init() {
            LoadSingletons(); //load singletons first in case mods use them in OnLoad
            LoadMods();
        }

        void Deinit() {
            for(UMod mod : Mods) {
                UnloadMod(mod);
            }
            for(UHazeLibSingleton singleton : Singletons) {
                UnloadSingleton(singleton);
            }
        }

        // Loads all existing mod classes.
        private void LoadMods() {
            auto ModClasses = UClass::GetAllSubclassesOf(UMod::StaticClass());
            for(auto ModClass : ModClasses) {
                if (ModClass == UMod::StaticClass()) continue; //skip UMod

                LoadMod(TSubclassOf<UMod>(ModClass));
            }
        }

        private void LoadSingletons() {
            auto SingletonClasses = UClass::GetAllSubclassesOf(UHazeLibSingleton::StaticClass());
            for(auto SingletonClass : SingletonClasses) {
                if (SingletonClass == UHazeLibSingleton::StaticClass()) continue; //skip UMod

                LoadSingleton(TSubclassOf<UHazeLibSingleton>(SingletonClass));
            }
        }

        // Takes the class of the mod.
        // Creates the mod instance and loads it.
        void LoadMod(TSubclassOf<UMod> ModClass) {
            if(!ModClass.IsValid()) return;
            
            UMod mod = Cast<UMod>(NewObject(this, ModClass));

            // Invalid mod name / version, crash the game and display message
            // To alert developer in case they forgot
            if(mod.ModName.IsEmpty() || mod.ModID.IsEmpty() || mod.Version.IsEmpty()) {
                const FString ClassName = ModClass.Get().GetName().ToString();
                Exit();
            }

            // Dont load mod if it has loading disabled
            if(mod.bDisableLoading) return;

            Mods.Add(mod);
            mod.OnLoad(); //trigger OnLoad();
        }

        // Takes the class of the singleton.
        // Creates the singleton instance and loads it.
        void LoadSingleton(TSubclassOf<UHazeLibSingleton> SingletonClass) {
            if(!SingletonClass.IsValid()) return;
            
            UHazeLibSingleton singleton = Cast<UHazeLibSingleton>(NewObject(this, SingletonClass));

            Singletons.Add(singleton);
            singleton.OnLoad(); //trigger OnLoad();
        }

        // Gets mod instance by ModId.
        UMod GetMod(FString ID) {
            for(auto mod : Mods) {
                if(mod.ModID == ID) return mod;
            }

            return nullptr;
        }

        // Gets singleton instance by class.
        UHazeLibSingleton GetSingleton(TSubclassOf<UHazeLibSingleton> SingletonClass) {
            for(auto singleton : Singletons) {
                if(singleton.IsA(Cast<UClass>(SingletonClass))) return singleton;
            }

            return nullptr;
        }

        // Takes the instance of a mod and unloads it.
        void UnloadMod(UMod Mod) {
            int idx = Mods.FindIndex(Mod);
            if(idx < 0) return; //mod is not loaded

            Mods.RemoveAt(idx);
            Mod.OnUnload();
        }

        // Takes the instance of a singleton and unloads it.
        void UnloadSingleton(UHazeLibSingleton Singleton) {
            int idx = Singletons.FindIndex(Singleton);
            if(idx < 0) return; //mod is not loaded

            Singletons.RemoveAt(idx);
            Singleton.OnUnload();
        }

        // Control functions only should be called by the injected binds
        UFUNCTION(BlueprintOverride)
        void Tick(float DeltaTime) {
            FString cp = GetCurrentLevel();

            if(currentLevel != cp) {
                if(!currentLevel.IsEmpty()) {
                    OnEnterLevel(cp);
                }
                currentLevel = cp;
            }

            for(UHazeLibSingleton singleton : Singletons) {
                if(singleton.bShouldTick) singleton.Tick(DeltaTime);
            }

            for(UMod mod : Mods) {
                if(mod.bShouldTick) mod.Tick(DeltaTime);
            }
        }
        void OnMainMenu() {
            for(UMod mod : Mods) {
                mod.OnMainMenu();
            }
        }
        void OnEnterLevel(FString LevelName) {
            for(UMod mod : Mods) {
                mod.OnEnterLevel(LevelName);
            }
        }
    }

    // UTIL

    UHazeLibSingleton GetSingleton(UClass SingletonClass) {
        return HazeLib::GetLoader().GetSingleton(TSubclassOf<UHazeLibSingleton>(SingletonClass));
    }

    FString GetCurrentLevel() {
        return GetAudioManager().CurrentInLevel;
    }

    // Proper way to close the game,
    // Triggers mod and singleton unloading
    void Exit() {
        HazeLib::GetLoader().Deinit();

        System::QuitGame(
            nullptr,
            EQuitPreference::Quit,
            false
        );
    }
}

// MOD

// Mod type meant to reduce patch collisions and make modding more ergonomic
// UMod must be in global namespace to allow for inheriting it
// Unfortunately Unreal has that issue with Actors and UObjects
class UMod : UObject {
    UPROPERTY(BlueprintProtected)
    FString ModName;
    UPROPERTY(BlueprintProtected)
    FString ModID;
    UPROPERTY(BlueprintProtected)
    FString Version;
    UPROPERTY(BlueprintProtected)
    bool bShouldTick = true;
    UPROPERTY(BlueprintProtected)
    bool bDisableLoading = false; //disables the mod being loaded.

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

// UTIL

// Singleton class that doesnt fill up singleton pool and ticks properly
// UHazeLibSingleton must be in global namespace to allow for inheriting it
// Unfortunately Unreal has that issue with Actors and UObjects
class UHazeLibSingleton : UObject {
    UPROPERTY(BlueprintProtected)
    bool bShouldTick = true;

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