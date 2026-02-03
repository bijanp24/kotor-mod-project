// zz_e_act_trade.nss
// Engine Layer (MIT) -- Dialog action: Trade path (full price 500 credits)
// Takes credits, advances quest, records path taken.

#include "zz_e_util_give"
#include "zz_e_util_journal"
#include "zz_e_util_globals"

void main()
{
    // Take payment
    zz_TakeCredits(500);

    // Advance quest to state 30
    zz_AddJournalIfBefore("zz_quest_derelict", 30, "ZZ_DERA_STATE");

    // Record that trade path was taken
    zz_SetGlobal("ZZ_DERA_PATH", 1);
}
