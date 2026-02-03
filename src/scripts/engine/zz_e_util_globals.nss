// zz_e_util_globals.nss
// Engine Layer (MIT) -- Global variable get/set wrappers
// Provides a clean interface over KOTOR's global/local variable system.

// ---- Global Numeric Variables (persistent across saves) ----

// Get a global number, returning nDefault if not yet set.
int zz_GetGlobal(string sName, int nDefault = 0);
int zz_GetGlobal(string sName, int nDefault = 0)
{
    int nVal = GetGlobalNumber(sName);
    // KOTOR globals default to 0 if never set, so we can't distinguish
    // "not set" from "set to 0". Caller should use nDefault = -1 sentinel
    // if 0 is a valid state.
    if (nVal == 0 && nDefault != 0)
        return nDefault;
    return nVal;
}

// Set a global number.
void zz_SetGlobal(string sName, int nValue);
void zz_SetGlobal(string sName, int nValue)
{
    SetGlobalNumber(sName, nValue);
}

// Increment a global number by nDelta (default 1). Returns new value.
int zz_IncrementGlobal(string sName, int nDelta = 1);
int zz_IncrementGlobal(string sName, int nDelta = 1)
{
    int nCur = GetGlobalNumber(sName);
    int nNew = nCur + nDelta;
    SetGlobalNumber(sName, nNew);
    return nNew;
}

// ---- Global Boolean Variables ----

int zz_GetGlobalBool(string sName);
int zz_GetGlobalBool(string sName)
{
    return GetGlobalBoolean(sName);
}

void zz_SetGlobalBool(string sName, int bValue);
void zz_SetGlobalBool(string sName, int bValue)
{
    SetGlobalBoolean(sName, bValue);
}

// ---- Local Booleans (per-object, not saved across area transitions) ----

int zz_GetLocal(object oTarget, int nIndex);
int zz_GetLocal(object oTarget, int nIndex)
{
    return GetLocalBoolean(oTarget, nIndex);
}

void zz_SetLocal(object oTarget, int nIndex, int bValue);
void zz_SetLocal(object oTarget, int nIndex, int bValue)
{
    SetLocalBoolean(oTarget, nIndex, bValue);
}

// ---- Local Numbers (per-object) ----

int zz_GetLocalNum(object oTarget, int nIndex);
int zz_GetLocalNum(object oTarget, int nIndex)
{
    return GetLocalNumber(oTarget, nIndex);
}

void zz_SetLocalNum(object oTarget, int nIndex, int nValue);
void zz_SetLocalNum(object oTarget, int nIndex, int nValue)
{
    SetLocalNumber(oTarget, nIndex, nValue);
}

// ---- Global String Variables ----

string zz_GetGlobalStr(string sName);
string zz_GetGlobalStr(string sName)
{
    return GetGlobalString(sName);
}

void zz_SetGlobalStr(string sName, string sValue);
void zz_SetGlobalStr(string sName, string sValue)
{
    SetGlobalString(sName, sValue);
}
