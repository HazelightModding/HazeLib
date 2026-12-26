namespace HazeLib {
    class Loader : UHazeSingleton {
        TArray<Mod> Mods = TArray<Mod>();

        // Takes the class of the mod.
        // Creates the mod instance and loads it. 
        void LoadMod(TSubclassOf<Mod> ModClass) {
            if(!ModClass.IsValid()) {
                return;
            }

            Mod mod = Cast<Mod>(NewObject(nullptr, ModClass));

            // Invalid mod name / version, crash the game and display message
            // To alert developer in case they forgot
            if(mod.ModName == NAME_None || mod.Version.IsEmpty()) {
                const FString ClassName = ModClass.Get().GetName().ToString();
                Throw("HazeLib: '" + ClassName + "' failed to load!\nName and Version must be set.");
            }

            Mods.Add(mod);
            mod.OnLoad(); //trigger OnLoad();
        }
    }

    class Mod {
        FName ModName;
        FString Version;
        bool bShouldTick = true;

        // Never run super.Tick() as this will disable your ticking.
        void Tick(float DeltaTime) {
            bShouldTick = false; //set tick to false if Tick() is not overridden.
        }

        void OnLoad() {}
        void OnUnload() {}

        void OnMainMenu() {}
        void OnEnterLevel() {}
    }
}