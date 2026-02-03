// zz_e_cond_persuade8.nss
// Engine Layer (MIT) -- Dialog conditional: Persuade >= 8
// Higher persuade check for the direct "Republic agent" bluff.

#include "zz_e_util_check"

int StartingConditional()
{
    return zz_CheckPersuade(8);
}
