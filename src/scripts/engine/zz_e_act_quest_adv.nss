// zz_e_act_quest_adv.nss
// Engine Layer (MIT) -- Dialog action: advance quest state
// Advances the quest to a target state read from the caller's local variables.
//
// Usage in dialog (.dlg) editor:
//   Set this script as the "Script" action on a dialog node.
//   On the dialog node owner (the NPC), set:
//     LocalString 0 = the global variable name tracking quest state
//     LocalString 1 = the quest tag for journal entries (or "" to skip)
//     LocalNumber 0 = the current (expected) quest state
//     LocalNumber 1 = the target quest state to advance to
//
// The advance is guarded: it only proceeds if the current state matches
// the expected value in LocalNumber 0, preventing accidental skips.

#include "zz_e_quest_state"

void main()
{
    string sQuestVar = GetLocalString(OBJECT_SELF, 0);
    string sQuestTag = GetLocalString(OBJECT_SELF, 1);
    int nExpected    = GetLocalNumber(OBJECT_SELF, 0);
    int nTarget      = GetLocalNumber(OBJECT_SELF, 1);

    if (sQuestVar == "")
    {
        SendMessageToPC(GetFirstPC(),
            "[zz_act_quest_adv] ERROR: no quest variable set on LocalString 0.");
        return;
    }

    int bSuccess = zz_QuestAdvance(sQuestVar, nExpected, nTarget, sQuestTag);

    if (!bSuccess)
    {
        SendMessageToPC(GetFirstPC(),
            "[zz_act_quest_adv] Quest state mismatch: expected "
            + IntToString(nExpected) + ", got "
            + IntToString(zz_QuestGetState(sQuestVar)));
    }
}
