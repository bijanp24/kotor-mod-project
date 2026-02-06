// zz_e_pirate_death.nss
// Engine Layer (MIT) -- Pirate OnDeath script
// Checks if any hostile creatures remain; if none, advances quest and unlocks
// doors. Uses faction/hostility checks instead of hardcoded tags so this works
// regardless of which content layer (SW or XX) spawned the pirates.

#include "zz_e_util_globals"
#include "zz_e_util_door"
#include "zz_e_util_journal"

void main()
{
    object oPC = GetFirstPC();

    // Check if any hostile creatures remain alive in the area.
    // GetNearestCreature searches outward from the PC; we check up to 10
    // nearby hostiles to be safe.
    int bHostilesRemain = FALSE;
    int i;
    for (i = 1; i <= 10; i++)
    {
        object oHostile = GetNearestCreature(
            CREATURE_TYPE_REPUTATION, REPUTATION_TYPE_ENEMY,
            oPC, i);
        if (!GetIsObjectValid(oHostile))
            break;  // No more hostiles found
        if (!GetIsDead(oHostile))
        {
            bHostilesRemain = TRUE;
            break;
        }
    }

    if (!bHostilesRemain)
    {
        // All hostiles eliminated
        zz_SetGlobal("ZZ_DERA_PIRATES", 2);

        // Unlock the doors that were sealed during the ambush.
        // These tags must match zz_m01aa_git.json and the ambush scripts.
        zz_UnlockDoor("zz_door_cargo", TRUE);
        zz_UnlockDoor("zz_door_exit", TRUE);

        // Advance quest to complete if already past state 40
        if (GetGlobalNumber("ZZ_DERA_STATE") >= 40)
        {
            zz_AddJournalIfBefore("zz_quest_derelict", 50, "ZZ_DERA_STATE");

            // Give XP reward
            GiveXPToCreature(oPC, 500);

            // Floating text confirmation
            FloatingTextStringOnCreature("Quest Complete", oPC, FALSE);
        }
    }
}
