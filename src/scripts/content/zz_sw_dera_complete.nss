// zz_sw_dera_complete.nss
// Content Layer (Star Wars) -- Quest completion script
// Sets the Derelict quest to state 50 (complete), awards XP, and
// displays a completion message to the player.
//
// Can be called from:
//   - A dialog node action (after the player finishes the scenario)
//   - A trigger OnEnter (e.g., reaching the exit after clearing pirates)
//   - A placeable OnUsed (e.g., final objective interaction)

#include "zz_e_quest_state"
#include "zz_e_const_dera"
#include "zz_e_util_give"

void main()
{
    object oPC = GetFirstPC();

    // Only complete if we haven't already
    int nState = zz_QuestGetState(ZZ_QUEST_DERELICT);
    if (nState >= 50)
        return;

    // Force to 50 -- this handles completion from any state >= 40
    // (the quest can complete from state 40 after defeating pirates)
    SetGlobalNumber(ZZ_QUEST_DERELICT, 50);

    // Add the final journal entry
    AddJournalQuestEntry("zz_quest_dera", 50, FALSE);

    // Award 500 XP for completing the mission
    zz_GiveXP(500);

    // Completion messages
    FloatingTextStringOnCreature(
        "The derelict has been secured. Mission complete.",
        oPC, FALSE);

    SendMessageToPC(oPC,
        "[Quest Complete] The Derelict: You have secured the Republic frigate "
        + "and its cargo. (+500 XP)");
}
