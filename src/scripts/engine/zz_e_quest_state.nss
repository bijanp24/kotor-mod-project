// zz_e_quest_state.nss
// Engine Layer (MIT) -- Quest state machine utility
// Provides functions for managing quest progression through numbered states.
// Quest states follow the convention: 0, 10, 20, 30, 40, 50.
// This is an #include file -- do not compile directly.

#include "zz_e_util_globals"
#include "zz_e_util_journal"

// The global variable name for the Derelict quest.
// Content scripts should use this constant rather than hardcoding the string.
string ZZ_QUEST_DERELICT = "ZZ_DERA_STATE";

// Get the current state of a quest.
// sQuestVar -- global variable name tracking quest state
// Returns the current quest state integer.
int zz_QuestGetState(string sQuestVar);
int zz_QuestGetState(string sQuestVar)
{
    return GetGlobalNumber(sQuestVar);
}

// Advance the quest to the next state, but only if the current state matches
// the expected value. This prevents skipping states or double-advancing.
// sQuestVar   -- global variable name tracking quest state
// nExpected   -- the state the quest must currently be at
// nNextState  -- the state to advance to
// sQuestTag   -- (optional) quest tag for journal entry; if provided, a
//                journal entry matching nNextState is added
// Returns TRUE if the advance succeeded, FALSE if current state did not match.
int zz_QuestAdvance(string sQuestVar, int nExpected, int nNextState,
                    string sQuestTag = "");
int zz_QuestAdvance(string sQuestVar, int nExpected, int nNextState,
                    string sQuestTag = "")
{
    int nCurrent = GetGlobalNumber(sQuestVar);
    if (nCurrent != nExpected)
        return FALSE;

    SetGlobalNumber(sQuestVar, nNextState);

    // If a quest tag is supplied, add the corresponding journal entry
    if (sQuestTag != "")
    {
        AddJournalQuestEntry(sQuestTag, nNextState, FALSE);
    }

    return TRUE;
}

// Force-set a quest state regardless of current value.
// Intended for debug and testing purposes only.
// sQuestVar  -- global variable name tracking quest state
// nState     -- the state to force
void zz_QuestForceState(string sQuestVar, int nState);
void zz_QuestForceState(string sQuestVar, int nState)
{
    SetGlobalNumber(sQuestVar, nState);
    SendMessageToPC(GetFirstPC(),
        "[zz_quest_state] DEBUG: '" + sQuestVar
        + "' forced to " + IntToString(nState));
}
