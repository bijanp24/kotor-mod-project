// zz_e_pirate_death.nss
// Engine Layer (MIT) -- Pirate OnDeath script
// Checks if all pirates are dead; if so, advances quest and unlocks doors.

#include "zz_e_util_globals"
#include "zz_e_util_door"
#include "zz_e_util_journal"

void main()
{
    // Check if any pirates remain alive
    int bAllDead = TRUE;
    object oPirate;

    // Check for pirate_01 tagged creatures
    int i;
    for (i = 0; i < 3; i++)
    {
        oPirate = GetObjectByTag("zz_e_pirate_01", i);
        if (GetIsObjectValid(oPirate) && !GetIsDead(oPirate) && oPirate != OBJECT_SELF)
        {
            bAllDead = FALSE;
            break;
        }
    }

    // Also check pirate leader
    if (bAllDead)
    {
        oPirate = GetObjectByTag("zz_e_pirate_02");
        if (GetIsObjectValid(oPirate) && !GetIsDead(oPirate) && oPirate != OBJECT_SELF)
        {
            bAllDead = FALSE;
        }
    }

    if (bAllDead)
    {
        // All pirates eliminated
        zz_SetGlobal("ZZ_DERA_PIRATES", 2);

        // Unlock doors that were sealed during ambush
        zz_UnlockDoor("zz_door_cargo", TRUE);
        zz_UnlockDoor("zz_door_exit_seal", TRUE);

        // Advance quest to complete if already past state 40
        if (GetGlobalNumber("ZZ_DERA_STATE") >= 40)
        {
            zz_AddJournalIfBefore("zz_quest_derelict", 50, "ZZ_DERA_STATE");

            // Give XP reward
            object oPC = GetFirstPC();
            GiveXPToCreature(oPC, 500);

            // Floating text confirmation
            FloatingTextStringOnCreature("Quest Updated: The Derelict", oPC, FALSE);
        }
    }
}
