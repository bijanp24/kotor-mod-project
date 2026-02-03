// zz_e_act_quest_adv.nss
// Engine Layer (MIT) -- Dialog action: advance quest state
// Advances the quest to a target state read from the caller's local number.
//
// Usage in dialog (.dlg) editor:
//   Set this script as the "Script" action on a dialog node.
//   On the dialog node owner (the NPC), set:
//     LocalNumber 0 = the current (expected) quest state
//     LocalNumber 1 = the target quest state to advance to
//
// The advance is guarded: it only proceeds if the current state matches
// the expected value in LocalNumber 0, preventing accidental skips.

#include "zz_e_quest_state"

void main()
{
    int nExpected = GetLocalNumber(OBJECT_SELF, 0);
    int nTarget   = GetLocalNumber(OBJECT_SELF, 1);

    // Use the quest variable constant from zz_e_quest_state
    string sQuestVar = ZZ_QUEST_DERELICT;

    int bSuccess = zz_QuestAdvance(sQuestVar, nExpected, nTarget,
                                   "zz_quest_dera");

    if (!bSuccess)
    {
        SendMessageToPC(GetFirstPC(),
            "[zz_act_quest_adv] Quest state mismatch: expected "
            + IntToString(nExpected) + ", got "
            + IntToString(zz_QuestGetState(sQuestVar)));
    }
}
