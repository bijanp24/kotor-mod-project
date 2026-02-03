// zz_e_ambush.nss
// Engine Layer (MIT) -- Generic ambush encounter script
// Spawns hostiles, locks doors to prevent escape, and plays a bark string.
// Reads configuration from SELF's local variables:
//   LocalString 0 = creature template ResRef
//   LocalString 1 = waypoint tag prefix for spawn points
//   LocalString 2 = bark string to display on the triggering PC
//   LocalNumber 0 = number of hostiles to spawn
//   LocalNumber 1 = number of doors to seal (tags: zz_ambush_door_01, etc.)
//                   OR use LocalString 3 for a custom door tag prefix
//
// Attach to a trigger's OnEnter event.

#include "zz_e_util_spawn"
#include "zz_e_util_door"

void main()
{
    // Only fire once
    if (GetLocalBoolean(OBJECT_SELF, 0) == TRUE)
        return;

    // Only trigger on the player
    object oPC = GetEnteringObject();
    if (!GetIsObjectValid(oPC) || !GetIsPC(oPC))
        return;

    // Read spawn configuration
    string sTemplate  = GetLocalString(OBJECT_SELF, 0);
    string sWPPrefix  = GetLocalString(OBJECT_SELF, 1);
    string sBark      = GetLocalString(OBJECT_SELF, 2);
    int    nCount     = GetLocalNumber(OBJECT_SELF, 0);
    int    nDoors     = GetLocalNumber(OBJECT_SELF, 1);

    // Optional custom door prefix; defaults to "zz_ambush_door"
    string sDoorPrefix = GetLocalString(OBJECT_SELF, 3);
    if (sDoorPrefix == "")
        sDoorPrefix = "zz_ambush_door";

    // Validate
    if (sTemplate == "" || sWPPrefix == "")
    {
        SendMessageToPC(oPC,
            "[zz_ambush] ERROR: missing template or waypoint prefix.");
        return;
    }
    if (nCount <= 0)
        nCount = 1;

    // Display the bark string if provided
    if (sBark != "")
    {
        FloatingTextStringOnCreature(sBark, oPC, FALSE);
    }

    // Lock/seal the doors to trap the player
    int i;
    for (i = 1; i <= nDoors; i++)
    {
        string sSuffix;
        if (i < 10)
            sSuffix = "_0" + IntToString(i);
        else
            sSuffix = "_" + IntToString(i);

        zz_SealDoor(sDoorPrefix + sSuffix);
    }

    // Spawn the hostile group
    zz_SpawnGroup(sTemplate, sWPPrefix, nCount, TRUE);

    // Mark as fired
    SetLocalBoolean(OBJECT_SELF, 0, TRUE);
}
