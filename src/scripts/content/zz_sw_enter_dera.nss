// zz_sw_enter_dera.nss
// Content Layer (Star Wars) -- Module OnEnter script for the derelict
// Fires when the player enters the zz_m01aa (Derelict Frigate) module.
// Sets the quest to state 10 (Discovered) if it has not yet started,
// and displays atmospheric floating text.
//
// Attach to the module's OnEnter event in the .ifo file.

#include "zz_e_quest_state"
#include "zz_e_const_dera"

void main()
{
    object oPC = GetEnteringObject();

    // Only fire for the player character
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
            "[Quest Update] The Derelict: You have boarded an abandoned Republic frigate.");
    }
    else
    {
        // Returning to the derelict -- brief reminder
        FloatingTextStringOnCreature(
            "The derelict frigate groans around you.",
            oPC, FALSE);
    }
}
