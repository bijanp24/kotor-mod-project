// zz_e_act_hostile.nss
// Engine Layer (MIT) -- Dialog action: make SELF hostile to PC
// Changes the dialog owner (SELF) to STANDARD_FACTION_HOSTILE_1.
// Used for the "fight" resolution path in dialog trees.
//
// Usage in dialog (.dlg) editor:
//   Set this script as the "Script" action on the dialog node where
//   the player chooses the aggressive/fight option.

void main()
{
    // Change faction to hostile
    ChangeToStandardFaction(OBJECT_SELF, STANDARD_FACTION_HOSTILE_1);

    // Immediately attack the player
    object oPC = GetFirstPC();
    if (GetIsObjectValid(oPC))
    {
        // Clear any current actions and attack
        ClearAllActions();
        ActionAttack(oPC);
    }
}
