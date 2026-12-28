import Peanuts.Audio.HazeAudioManager.AudioManagerStatics;

namespace HazeLib {
    // LOADER

    ULoader GetLoader() {
        return Cast<ULoader>(Game::GetSingleton(ULoader::StaticClass()));
    }

    class ULoader : UHazeSingleton {
        TArray<UMod> Mods = TArray<UMod>();

        private FString currentLevel;

        // Loads all existing mod classes.
        void LoadMods() {
            auto ModClasses = UClass::GetAllSubclassesOf(UMod::StaticClass());
            for(auto ModClass : ModClasses) {
                if (ModClass == UMod::StaticClass()) continue; //skip UMod

                LoadMod(TSubclassOf<UMod>(ModClass));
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

        // Gets mod instance by ModId.
        UMod GetMod(FString id) {
            for(auto mod : Mods) {
                if(mod.ModID == id) return mod;
            }

            return nullptr;
        }

        // Takes the instance of a mod and unloads it.
        void UnloadMod(UMod mod) {
            int idx = Mods.FindIndex(mod);
            if(idx < 0) return; //mod is not loaded

            Mods.RemoveAt(idx);
            mod.OnUnload();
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

    FString GetCurrentLevel() {
        return GetAudioManager().CurrentInLevel;
    }

    void Exit() {
        System::QuitGame(
            nullptr,
            EQuitPreference::Quit,
            false
        );
    }
}

// MOD

// UMod must be in global namespace to allow for inheriting it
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