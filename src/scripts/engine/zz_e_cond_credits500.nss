// zz_e_cond_credits500.nss
// Engine Layer (MIT) -- Dialog conditional: Player has >= 500 credits

#include "zz_e_util_check"

int StartingConditional()
{
    return zz_CheckCredits(500);
}
