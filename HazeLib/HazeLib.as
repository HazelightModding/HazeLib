namespace HazeLib {
    public TArray<Mod> Mods = new TArray<Mod>();

    // Takes the class of the mod.
    // Creates the mod instance and loads it. 
    public void LoadMod(TSubclassOf<Mod> ModClass) {
        if(!ModClass.IsValid()) {
            return;
        }

        Mod mod = Cast<Mod>(NewObject(this, ModClass));

        // Invalid mod name / version, crash the game and display message
        // To alert developer in case they forgot
        if(mod.Name == NAME_None || mod.Version == null) {
            const FString ClassName = ModClass.Get().GetName().ToString();
            Throw(f"
                HazeLib: '{ClassName}' failed to load!\n
                Name and Version must be set.
            ");
        }

        Mods.Add(mod);
        mod.OnLoad(); //trigger OnLoad();
    }

    public class Mod {
        public FName Name;
        public FString Version;
        public bool bShouldTick = true;

        // Never run super.Tick() as this will disable your ticking.
        public void Tick(float DeltaTime) {
            bShouldTick = false; //set tick to false if Tick() is not overridden.
        };

        public void OnLoad() {};
        public void OnUnload() {};

        public void OnMainMenu() {};
        public void OnEnterLevel() {};
    }
}