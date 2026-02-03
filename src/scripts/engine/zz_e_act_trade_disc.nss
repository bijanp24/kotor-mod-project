// zz_e_act_trade_disc.nss
// Engine Layer (MIT) -- Dialog action: Trade path (haggled price 300 credits)

#include "zz_e_util_give"
#include "zz_e_util_journal"
#include "zz_e_util_globals"

void main()
{
    // Take discounted payment
    zz_TakeCredits(300);

    // Advance quest to state 30
    zz_AddJournalIfBefore("zz_quest_derelict", 30, "ZZ_DERA_STATE");

    // Record that trade path was taken
    zz_SetGlobal("ZZ_DERA_PATH", 1);
}
