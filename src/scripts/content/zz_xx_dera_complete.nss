// zz_xx_dera_complete.nss
// Replacement IP Layer (MIT) -- Quest completion script (non-SW version)

#include "zz_e_quest_state"
#include "zz_e_const_dera"

void main()
{
    object oPC = GetFirstPC();

    // Set quest to state 50 (complete)
    zz_QuestForceState(ZZ_QUEST_DERELICT, 50);
    AddJournalQuestEntry("zz_quest_dera", 50, FALSE);

    // XP reward
    GiveXPToCreature(oPC, 500);

    // Confirmation
    FloatingTextStringOnCreature("The Wreck: Quest Complete", oPC, FALSE);
    SendMessageToPC(oPC, "[Quest Complete] The Wreck: You've fully explored and secured the derelict vessel.");
}
