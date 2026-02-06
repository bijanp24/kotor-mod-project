// zz_xx_enter_dera.nss
// Replacement IP Layer (MIT) -- Module OnEnter script (non-SW version)
// Identical logic to zz_sw_enter_dera.nss but with non-SW flavor text.

#include "zz_e_quest_state"
#include "zz_e_const_dera"

void main()
{
    object oPC = GetEnteringObject();

    if (!GetIsPC(oPC))
        return;

    // Advance quest from 0 (not started) to 10 (discovered / boarded)
    int nState = zz_QuestGetState(ZZ_QUEST_DERELICT);
    if (nState == 0)
    {
        zz_QuestAdvance(ZZ_QUEST_DERELICT, 0, 10, "zz_quest_dera");

        // Atmospheric text -- the player has boarded the drifting vessel
        FloatingTextStringOnCreature(
            "You board the drifting vessel... emergency lighting flickers overhead.",
            oPC, FALSE);

        SendMessageToPC(oPC,
            "[Quest Update] The Wreck: You've boarded a derelict supply ship adrift in The Drift.");
    }
    else
    {
        // Returning to the wreck -- brief reminder
        FloatingTextStringOnCreature(
            "The derelict vessel groans around you.",
            oPC, FALSE);
    }
}
