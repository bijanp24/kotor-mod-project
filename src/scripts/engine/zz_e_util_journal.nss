// zz_e_util_journal.nss
// Engine Layer (MIT) -- Journal/quest entry wrappers
// Manages quest journal progression and state queries.

#include "zz_e_util_globals"

// Add a journal entry for a quest. Each quest has entries at standard IDs:
//   10 = Discovery, 20 = Investigation, 30 = Midpoint,
//   40 = Climax, 50 = Resolution
// sQuestTag  -- quest tag in global.jrl (e.g., "zz_quest_01")
// nEntryID   -- journal entry ID (10, 20, 30, 40, or 50)
void zz_AddJournalEntry(string sQuestTag, int nEntryID);
void zz_AddJournalEntry(string sQuestTag, int nEntryID)
{
    AddJournalQuestEntry(sQuestTag, nEntryID, FALSE);
}

// Add a journal entry only if the player hasn't already reached this stage.
// Prevents re-triggering earlier journal states.
void zz_AddJournalIfBefore(string sQuestTag, int nEntryID, string sGlobalVar);
void zz_AddJournalIfBefore(string sQuestTag, int nEntryID, string sGlobalVar)
{
    int nCurrent = GetGlobalNumber(sGlobalVar);
    if (nCurrent < nEntryID)
    {
        AddJournalQuestEntry(sQuestTag, nEntryID, FALSE);
        SetGlobalNumber(sGlobalVar, nEntryID);
    }
}

// Check if a quest has reached a specific entry ID or beyond.
// Returns TRUE if current quest state >= nEntryID.
int zz_IsQuestAtLeast(string sGlobalVar, int nEntryID);
int zz_IsQuestAtLeast(string sGlobalVar, int nEntryID)
{
    return (GetGlobalNumber(sGlobalVar) >= nEntryID);
}

// Check if a quest is at exactly a specific entry ID.
int zz_IsQuestAt(string sGlobalVar, int nEntryID);
int zz_IsQuestAt(string sGlobalVar, int nEntryID)
{
    return (GetGlobalNumber(sGlobalVar) == nEntryID);
}

// Mark a quest as completed (sets to entry 50 and adds final journal entry).
void zz_CompleteQuest(string sQuestTag, string sGlobalVar);
void zz_CompleteQuest(string sQuestTag, string sGlobalVar)
{
    AddJournalQuestEntry(sQuestTag, 50, FALSE);
    SetGlobalNumber(sGlobalVar, 50);
}

// Reset a quest state (for testing/debug purposes).
void zz_ResetQuest(string sGlobalVar);
void zz_ResetQuest(string sGlobalVar)
{
    SetGlobalNumber(sGlobalVar, 0);
}
