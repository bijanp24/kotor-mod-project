// zz_e_cond_quest.nss
// Engine Layer (MIT) -- Dialog conditional: quest state check
// Returns TRUE if the quest state matches a value read from the dialog
// node owner's local number.
//
// Usage in dialog (.dlg) editor:
//   Set this script as the "Active" conditional on a dialog node.
//   On the dialog node owner (the NPC), set:
//     LocalNumber 0 = the expected quest state value to match
//
// This is a generic StartingConditional pattern -- the same script can be
// reused across multiple dialog nodes by varying the local number on each
// NPC or dialog owner object.

#include "zz_e_util_globals"

int StartingConditional()
{
    // Read the expected quest state from the caller's local number
    int nExpected = GetLocalNumber(OBJECT_SELF, 0);

    // Get the current quest state
    int nCurrent = GetGlobalNumber("ZZ_DERA_STATE");

    return (nCurrent == nExpected);
}
