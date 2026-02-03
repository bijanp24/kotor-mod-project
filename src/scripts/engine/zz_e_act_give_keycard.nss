// zz_e_act_give_keycard.nss
// Engine Layer (MIT) -- Dialog action: Give keycard to player (help path reward)

#include "zz_e_util_give"
#include "zz_e_util_journal"
#include "zz_e_util_globals"

void main()
{
    // Give the security bypass keycard
    zz_GiveItemOnce("zz_e_keycard_01", "ZZ_DERA_KEYCARD");

    // Advance quest to state 30
    zz_AddJournalIfBefore("zz_quest_derelict", 30, "ZZ_DERA_STATE");

    // Record that help path was taken (light side)
    zz_SetGlobal("ZZ_DERA_PATH", 2);

    // Unlock the hidden chamber
    zz_SetGlobal("ZZ_DERA_HIDDEN", 1);
}
