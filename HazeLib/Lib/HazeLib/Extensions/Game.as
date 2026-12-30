/*
Useful extensions to the `Game` namespace.
*/

namespace Game
{
	bool IsInCutscene() {
		return (Game::GetMay().bIsParticipatingInCutscene || Game::GetCody().bIsParticipatingInCutscene);
	}
}