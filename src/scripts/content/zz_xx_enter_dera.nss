// zz_xx_enter_dera.nss
// Replacement IP Layer (MIT) -- Module OnEnter script (non-SW version)
// Identical logic to zz_sw_enter_dera.nss but with non-SW flavor text.

#include "zz_e_quest_state"

void main()
{
    object oPC = GetEnteringObject();

    if (!GetIsPC(oPC))
        return;

    // Only trigger once (when quest hasn't started)
    int nState = zz_QuestGetState(ZZ_QUEST_DERELICT);
    if (nState > 0)
        return;

    // Advance quest to state 10 (discovery)
    zz_QuestAdvance(ZZ_QUEST_DERELICT, 0, 10, "zz_quest_dera");

    // Flavor text
    FloatingTextStringOnCreature("You board the drifting vessel...", oPC, FALSE);
    SendMessageToPC(oPC, "[Quest Update] The Wreck: You've boarded a derelict supply ship adrift in The Drift.");
}
