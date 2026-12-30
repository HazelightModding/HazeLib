/*
Useful extensions to the `Progress` namespace.
*/

import Peanuts.Audio.HazeAudioManager.AudioManagerStatics;

namespace Progress
{
	FHazeProgressPointRef GetActiveProgressPointRef() {
		return Progress::GetProgressPointRefFromID(Progress::DebugGetActiveProgressPoint());
	}

	FHazeProgressPointRef GetPreparedProgressPointRef() {
		return Progress::GetProgressPointRefFromID(Progress::DebugGetPreparedProgressPoint());
	}

	FHazeProgressPoint GetActiveProgressPoint() {
		return Progress::GetProgressPoint(GetActiveProgressPointRef());
	}

	FHazeProgressPoint GetPreparedProgressPoint() {
		return Progress::GetProgressPoint(GetPreparedProgressPointRef());
	}

    FString GetCurrentLevel() {
        return GetAudioManager().CurrentInLevel;
    }
}