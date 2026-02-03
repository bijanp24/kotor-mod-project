// zz_e_act_quest30.nss
// Engine Layer (MIT) -- Dialog action: Set quest to state 30 (gained access)

#include "zz_e_util_journal"

void main()
{
    zz_AddJournalIfBefore("zz_quest_derelict", 30, "ZZ_DERA_STATE");
}
