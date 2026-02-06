// zz_xx_guardian_ai.nss
// Replacement IP Layer (MIT) -- Guardian automaton AI/perception script
// Identical logic to zz_sw_guardian_ai.nss but uses non-SW dialog.

#include "zz_e_quest_state"
#include "zz_e_const_dera"

void main()
{
    object oPC = GetLastPerceived();

    if (!GetIsPC(oPC))
        return;

    if (!GetLastPerceptionSeen())
        return;

    // Only initiate dialog if player hasn't met the guardian yet
    int nState = zz_QuestGetState(ZZ_QUEST_DERELICT);
    if (nState < 20)
    {
        // Face the player and start conversation
        ClearAllActions();
        ActionStartConversation(oPC, "zz_xx_dlg_guard");
    }
}
