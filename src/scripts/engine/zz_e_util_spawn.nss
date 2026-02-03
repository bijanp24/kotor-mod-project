// zz_e_util_spawn.nss
// Engine Layer (MIT) -- Creature spawning utilities
// Spawn creatures at waypoints with optional hostility, facing, and one-shot guards.

#include "zz_e_util_globals"

// Spawn a creature from a blueprint at a tagged waypoint.
// sTemplate  -- creature blueprint ResRef (e.g. "zz_e_pirate_01")
// sWaypoint  -- tag of the waypoint to spawn at
// bHostile   -- if TRUE, creature is hostile to the player
// Returns the spawned creature object, or OBJECT_INVALID on failure.
object zz_SpawnAtWaypoint(string sTemplate, string sWaypoint, int bHostile = FALSE);
object zz_SpawnAtWaypoint(string sTemplate, string sWaypoint, int bHostile = FALSE)
{
    object oWP = GetWaypointByTag(sWaypoint);
    if (!GetIsObjectValid(oWP))
    {
        SendMessageToPC(GetFirstPC(), "[zz_spawn] ERROR: waypoint '" + sWaypoint + "' not found.");
        return OBJECT_INVALID;
    }

    location lSpawn = GetLocation(oWP);
    object oCreature = CreateObject(OBJECT_TYPE_CREATURE, sTemplate, lSpawn);

    if (!GetIsObjectValid(oCreature))
    {
        SendMessageToPC(GetFirstPC(), "[zz_spawn] ERROR: failed to create '" + sTemplate + "'.");
        return OBJECT_INVALID;
    }

    if (bHostile)
    {
        ChangeToStandardFaction(oCreature, STANDARD_FACTION_HOSTILE_1);
    }

    return oCreature;
}

// Spawn multiple creatures of the same type at consecutively tagged waypoints.
// sTemplate  -- creature blueprint ResRef
// sWPPrefix  -- waypoint tag prefix; waypoints should be tagged prefix_01, prefix_02, etc.
// nCount     -- number of creatures to spawn
// bHostile   -- if TRUE, creatures are hostile
void zz_SpawnGroup(string sTemplate, string sWPPrefix, int nCount, int bHostile = TRUE);
void zz_SpawnGroup(string sTemplate, string sWPPrefix, int nCount, int bHostile = TRUE)
{
    int i;
    for (i = 1; i <= nCount; i++)
    {
        string sSuffix;
        if (i < 10)
            sSuffix = "_0" + IntToString(i);
        else
            sSuffix = "_" + IntToString(i);

        string sTag = sWPPrefix + sSuffix;
        zz_SpawnAtWaypoint(sTemplate, sTag, bHostile);
    }
}

// Spawn a creature only once -- uses a global variable as a guard.
// sGuardVar  -- global variable name to track whether spawn has occurred
// Returns the creature if spawned, OBJECT_INVALID if already spawned previously.
object zz_SpawnOnce(string sTemplate, string sWaypoint, string sGuardVar, int bHostile = FALSE);
object zz_SpawnOnce(string sTemplate, string sWaypoint, string sGuardVar, int bHostile = FALSE)
{
    if (GetGlobalNumber(sGuardVar) != 0)
        return OBJECT_INVALID;  // Already spawned

    object oCreature = zz_SpawnAtWaypoint(sTemplate, sWaypoint, bHostile);
    if (GetIsObjectValid(oCreature))
    {
        SetGlobalNumber(sGuardVar, 1);
    }
    return oCreature;
}

// Spawn a creature facing a specific object (e.g., a door or the player).
object zz_SpawnFacing(string sTemplate, string sWaypoint, object oFaceTarget, int bHostile = FALSE);
object zz_SpawnFacing(string sTemplate, string sWaypoint, object oFaceTarget, int bHostile = FALSE)
{
    object oCreature = zz_SpawnAtWaypoint(sTemplate, sWaypoint, bHostile);
    if (GetIsObjectValid(oCreature) && GetIsObjectValid(oFaceTarget))
    {
        AssignCommand(oCreature, SetFacingPoint(GetPosition(oFaceTarget)));
    }
    return oCreature;
}
