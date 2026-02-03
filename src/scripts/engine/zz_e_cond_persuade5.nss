// zz_e_cond_persuade5.nss
// Engine Layer (MIT) -- Dialog conditional: Persuade >= 5
// Used in dialog nodes to show/hide persuade options.

#include "zz_e_util_check"

int StartingConditional()
{
    return zz_CheckPersuade(5);
}
