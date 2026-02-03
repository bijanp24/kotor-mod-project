// zz_e_cond_credits300.nss
// Engine Layer (MIT) -- Dialog conditional: Player has >= 300 credits

#include "zz_e_util_check"

int StartingConditional()
{
    return zz_CheckCredits(300);
}
