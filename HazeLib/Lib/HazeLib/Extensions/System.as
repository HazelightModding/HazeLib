/*
Useful extensions to the `System` namespace.
*/

namespace System 
{
    // Wrapper for QuitGame that doesnt need parameters.
    void Exit() {
        System::QuitGame(
            nullptr,
            EQuitPreference::Quit,
            false
        );
    }
}