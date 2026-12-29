namespace Game
{
	bool IsInCutscene()
	{
		return (Game::GetMay().bIsParticipatingInCutscene || Game::GetCody().bIsParticipatingInCutscene);
	}
}