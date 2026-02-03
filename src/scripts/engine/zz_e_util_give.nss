// zz_e_util_give.nss
// Engine Layer (MIT) -- Item grant utilities
// Give items to the player with optional checks and safeguards.

#include "zz_e_util_globals"

// Give an item to the player by ResRef.
// sResRef    -- item blueprint ResRef (e.g., "zz_e_sword_01")
// nStackSize -- number of items (for stackable items like medpacs)
void zz_GiveItem(string sResRef, int nStackSize = 1);
void zz_GiveItem(string sResRef, int nStackSize = 1)
{
    object oPC = GetFirstPC();
    CreateItemOnObject(sResRef, oPC, nStackSize);
}

// Give an item only once -- uses a global variable as a guard.
// sGuardVar  -- global variable name to prevent duplicate grants
// Returns TRUE if the item was given, FALSE if already given.
int zz_GiveItemOnce(string sResRef, string sGuardVar, int nStackSize = 1);
int zz_GiveItemOnce(string sResRef, string sGuardVar, int nStackSize = 1)
{
    if (GetGlobalNumber(sGuardVar) != 0)
        return FALSE;  // Already given

    object oPC = GetFirstPC();
    CreateItemOnObject(sResRef, oPC, nStackSize);
    SetGlobalNumber(sGuardVar, 1);
    return TRUE;
}

// Give an item if the player has a minimum level.
int zz_GiveItemIfLevel(string sResRef, int nMinLevel, int nStackSize = 1);
int zz_GiveItemIfLevel(string sResRef, int nMinLevel, int nStackSize = 1)
{
    object oPC = GetFirstPC();
    if (GetHitDice(oPC) >= nMinLevel)
    {
        CreateItemOnObject(sResRef, oPC, nStackSize);
        return TRUE;
    }
    return FALSE;
}

// Check if the player has a specific item (by ResRef tag).
int zz_HasItem(string sItemTag);
int zz_HasItem(string sItemTag)
{
    object oPC = GetFirstPC();
    object oItem = GetItemPossessedBy(oPC, sItemTag);
    return GetIsObjectValid(oItem);
}

// Remove an item from the player's inventory (first instance found).
void zz_TakeItem(string sItemTag);
void zz_TakeItem(string sItemTag)
{
    object oPC = GetFirstPC();
    object oItem = GetItemPossessedBy(oPC, sItemTag);
    if (GetIsObjectValid(oItem))
    {
        DestroyObject(oItem);
    }
}

// Give credits to the player.
void zz_GiveCredits(int nAmount);
void zz_GiveCredits(int nAmount)
{
    object oPC = GetFirstPC();
    GiveGoldToCreature(oPC, nAmount);
}

// Take credits from the player. Returns TRUE if player had enough.
int zz_TakeCredits(int nAmount);
int zz_TakeCredits(int nAmount)
{
    object oPC = GetFirstPC();
    if (GetGold(oPC) >= nAmount)
    {
        TakeGoldFromCreature(nAmount, oPC);
        return TRUE;
    }
    return FALSE;
}

// Give XP to the player.
void zz_GiveXP(int nAmount);
void zz_GiveXP(int nAmount)
{
    object oPC = GetFirstPC();
    GiveXPToCreature(oPC, nAmount);
}

// Give a light side or dark side shift.
// nShift > 0 = light side, nShift < 0 = dark side
void zz_AlignmentShift(int nShift);
void zz_AlignmentShift(int nShift)
{
    object oPC = GetFirstPC();
    if (nShift > 0)
    {
        AddBonusForcePoints(oPC, 0);  // placeholder: KOTOR uses direct alignment
        // KOTOR alignment: use GiveLightSidePoints / GiveDarkSidePoints
        // These are engine functions available in K1
    }
    // Note: actual K1 alignment shifts are done via
    // AdjustAlignment(oPC, ALIGNMENT_LIGHT_SIDE/DARK_SIDE, nAmount)
    // but the exact function name varies. Use the dialog-based approach
    // or direct GFF node properties for reliable alignment shifts.
}
