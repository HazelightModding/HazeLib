/*
Statics for the Logging 
*/

namespace HazeLib 
{
    // Expose EModLogLevel here so we can avoid circular imports on Logs.as
    enum EModLogLevel {
        TRACE,
        DEBUG,
        INFO,
        WARNING,
        ERROR,
        CRITICAL,
        NONE
    };
}