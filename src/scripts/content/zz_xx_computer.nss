// zz_xx_computer.nss
// Replacement IP Layer (MIT) -- Computer terminal interaction (non-SW version)

#include "zz_e_util_check"
#include "zz_e_util_door"
#include "zz_e_util_globals"
#include "zz_e_util_journal"

void main()
{
    object oPC = GetLastUsedBy();
    if (!GetIsPC(oPC))
        oPC = GetFirstPC();

    // Check Computer Use skill
    if (zz_CheckComputer(10))
    {
        // Unlock the hidden chamber
        zz_UnlockDoor("zz_door_hidden", TRUE);
        zz_SetGlobal("ZZ_DERA_HIDDEN", 1);

        SendMessageToPC(oPC, "[Computer] Security override successful. The sealed compartment is now accessible.");
        FloatingTextStringOnCreature("Security Override: Access Granted", oPC, FALSE);

        // Update quest if appropriate
        zz_AddJournalIfBefore("zz_quest_derelict", 30, "ZZ_DERA_STATE");
        zz_SetGlobal("ZZ_DERA_PATH", 5);
    }
    else
    {
        SendMessageToPC(oPC, "[Computer] Access Denied -- insufficient technical knowledge to bypass this system.");
        FloatingTextStringOnCreature("Access Denied", oPC, FALSE);
    }
}
