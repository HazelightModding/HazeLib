namespace Progress
{
	FHazeProgressPointRef GetActiveProgressPointRef()
	{
		return Progress::GetProgressPointRefFromID(Progress::DebugGetActiveProgressPoint());
	}

	FHazeProgressPointRef GetPreparedProgressPointRef()
	{
		return Progress::GetProgressPointRefFromID(Progress::DebugGetPreparedProgressPoint());
	}

	FHazeProgressPoint GetActiveProgressPoint()
	{
		return Progress::GetProgressPoint(GetActiveProgressPointRef());
	}

	FHazeProgressPoint GetPreparedProgressPoint()
	{
		return Progress::GetProgressPoint(GetPreparedProgressPointRef());
	}

}