// zz_e_spawn_hostile.nss
// Engine Layer (MIT) -- Generic hostile spawn script for encounters
// Reads SELF's local variables to determine what to spawn:
//   LocalString 0 = creature template ResRef
//   LocalString 1 = waypoint tag prefix (waypoints tagged prefix_01, prefix_02, etc.)
//   LocalNumber 0 = number of creatures to spawn
// Attach to a trigger's OnEnter or a placeable's OnUsed event.
// Spawned creatures are hostile to the player by default.

#include "zz_e_util_spawn"

void main()
{
    // Only fire once -- guard against re-triggering
    if (GetLocalBoolean(OBJECT_SELF, 0) == TRUE)
        return;

    // For trigger-based spawns, ensure the entering object is the PC
    object oEntering = GetEnteringObject();
    if (GetIsObjectValid(oEntering) && !GetIsPC(oEntering))
        return;

    // Read spawn configuration from SELF's local variables
    string sTemplate = GetLocalString(OBJECT_SELF, 0);
    string sWPPrefix = GetLocalString(OBJECT_SELF, 1);
    int nCount       = GetLocalNumber(OBJECT_SELF, 0);

    // Validate parameters
    if (sTemplate == "")
    {
        SendMessageToPC(GetFirstPC(),
            "[zz_spawn_hostile] ERROR: no template set on LocalString 0.");
        return;
    }
    if (sWPPrefix == "")
    {
        SendMessageToPC(GetFirstPC(),
            "[zz_spawn_hostile] ERROR: no waypoint prefix set on LocalString 1.");
        return;
    }
    if (nCount <= 0)
    {
        // Default to 1 creature if count is not set
        nCount = 1;
    }

    // Spawn the hostile group
    zz_SpawnGroup(sTemplate, sWPPrefix, nCount, TRUE);

    // Mark as fired so we don't spawn again
    SetLocalBoolean(OBJECT_SELF, 0, TRUE);

    SendMessageToPC(GetFirstPC(),
        "[zz_spawn_hostile] Spawned " + IntToString(nCount)
        + "x '" + sTemplate + "' at '" + sWPPrefix + "'.");
}
