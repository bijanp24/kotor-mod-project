// zz_sw_guardian_ai.nss
// Content Layer (Star Wars) -- Guardian droid AI / perception script
// Assigned to the guardian war droid in the cargo bay (rm_cargo).
// OnPerception: when the droid sees the PC and the quest state is below 20
// (has not yet met the guardian), it initiates dialog.
//
// Attach to the guardian droid creature's OnPerception event.

#include "zz_e_quest_state"
#include "zz_e_const_dera"

void main()
{
    object oPerceived = GetLastPerceived();

    // Only react to the player character
    if (!GetIsPC(oPerceived))
        return;

    // Only react when we actually SEE the PC (not just hear)
    if (!GetLastPerceptionSeen())
        return;

    // Check quest state -- only initiate dialog if we haven't met yet
    int nState = zz_QuestGetState(ZZ_QUEST_DERELICT);
    if (nState < 20)
    {
        // Stop any patrol or idle behavior
        ClearAllActions();

        // Face the player
        ActionDoCommand(SetFacingPoint(GetPosition(oPerceived)));

        // Brief delay for the turn animation, then start conversation
        ActionWait(0.5);
        ActionStartConversation(oPerceived, "zz_sw_dlg_guard");
    }
    else if (nState >= 30)
    {
        // After the player has gained cargo access, the droid is passive.
        // If the player resolved through combat, this creature would be
        // dead and this script would not fire.
        // If resolved through trade or persuade, remain friendly.
        return;
    }
}
