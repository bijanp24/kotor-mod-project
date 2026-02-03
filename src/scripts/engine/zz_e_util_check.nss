// zz_e_util_check.nss
// Engine Layer (MIT) -- Generic condition checks
// Reusable checks for level, alignment, stats, skills, and inventory.
// Use in dialog conditional scripts or trigger conditions.

// ---- Level Checks ----

// Check if PC meets a minimum level.
int zz_CheckLevel(int nMinLevel);
int zz_CheckLevel(int nMinLevel)
{
    return (GetHitDice(GetFirstPC()) >= nMinLevel);
}

// ---- Alignment Checks ----

// Check if PC is light-side aligned (alignment >= 60).
int zz_IsLightSide();
int zz_IsLightSide()
{
    return (GetGoodEvilValue(GetFirstPC()) >= 60);
}

// Check if PC is dark-side aligned (alignment <= 40).
int zz_IsDarkSide();
int zz_IsDarkSide()
{
    return (GetGoodEvilValue(GetFirstPC()) <= 40);
}

// Check if PC is neutral (alignment between 41 and 59).
int zz_IsNeutral();
int zz_IsNeutral()
{
    int nAlign = GetGoodEvilValue(GetFirstPC());
    return (nAlign > 40 && nAlign < 60);
}

// Check alignment against a specific threshold.
// nThreshold -- alignment value (0 = full dark, 100 = full light)
// bAbove     -- if TRUE, check >= threshold; if FALSE, check <= threshold
int zz_CheckAlignment(int nThreshold, int bAbove = TRUE);
int zz_CheckAlignment(int nThreshold, int bAbove = TRUE)
{
    int nAlign = GetGoodEvilValue(GetFirstPC());
    if (bAbove)
        return (nAlign >= nThreshold);
    else
        return (nAlign <= nThreshold);
}

// ---- Skill Checks ----

// Check if PC has a minimum rank in a skill.
// nSkill -- SKILL_* constant (e.g., SKILL_PERSUADE, SKILL_SECURITY)
// nRank  -- minimum skill rank required
int zz_CheckSkill(int nSkill, int nRank);
int zz_CheckSkill(int nSkill, int nRank)
{
    return (GetSkillRank(nSkill, GetFirstPC()) >= nRank);
}

// Persuade check shorthand.
int zz_CheckPersuade(int nRank);
int zz_CheckPersuade(int nRank)
{
    return zz_CheckSkill(SKILL_PERSUADE, nRank);
}

// Security check shorthand.
int zz_CheckSecurity(int nRank);
int zz_CheckSecurity(int nRank)
{
    return zz_CheckSkill(SKILL_SECURITY, nRank);
}

// Demolitions check shorthand.
int zz_CheckDemolitions(int nRank);
int zz_CheckDemolitions(int nRank)
{
    return zz_CheckSkill(SKILL_DEMOLITIONS, nRank);
}

// Computer Use check shorthand.
int zz_CheckComputer(int nRank);
int zz_CheckComputer(int nRank)
{
    return zz_CheckSkill(SKILL_COMPUTER_USE, nRank);
}

// Treat Injury check shorthand.
int zz_CheckTreatInjury(int nRank);
int zz_CheckTreatInjury(int nRank)
{
    return zz_CheckSkill(SKILL_TREAT_INJURY, nRank);
}

// ---- Attribute Checks ----

// Check if PC has a minimum ability score.
// nAbility -- ABILITY_* constant (STRENGTH, DEXTERITY, etc.)
int zz_CheckAbility(int nAbility, int nMinScore);
int zz_CheckAbility(int nAbility, int nMinScore)
{
    return (GetAbilityScore(GetFirstPC(), nAbility) >= nMinScore);
}

// ---- Inventory Checks ----

// Check if PC possesses an item by tag.
int zz_CheckHasItem(string sItemTag);
int zz_CheckHasItem(string sItemTag)
{
    return GetIsObjectValid(GetItemPossessedBy(GetFirstPC(), sItemTag));
}

// Check if PC has at least nAmount credits.
int zz_CheckCredits(int nAmount);
int zz_CheckCredits(int nAmount)
{
    return (GetGold(GetFirstPC()) >= nAmount);
}

// ---- Party Checks ----

// Check if a specific NPC is in the active party.
// nNPC -- NPC_* constant (e.g., NPC_BASTILA, NPC_CARTH, etc.)
int zz_CheckPartyMember(int nNPC);
int zz_CheckPartyMember(int nNPC)
{
    return IsAvailableCreature(nNPC);
}

// ---- Global Variable Checks ----

// Check if a global number equals a specific value.
int zz_CheckGlobalEquals(string sName, int nValue);
int zz_CheckGlobalEquals(string sName, int nValue)
{
    return (GetGlobalNumber(sName) == nValue);
}

// Check if a global number is >= a specific value.
int zz_CheckGlobalAtLeast(string sName, int nValue);
int zz_CheckGlobalAtLeast(string sName, int nValue)
{
    return (GetGlobalNumber(sName) >= nValue);
}

// Check if a global boolean is TRUE.
int zz_CheckGlobalBool(string sName);
int zz_CheckGlobalBool(string sName)
{
    return GetGlobalBoolean(sName);
}
