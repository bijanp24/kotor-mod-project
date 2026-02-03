// zz_e_trig_hello.nss
// Engine Layer (MIT) -- Hello world trigger script
// Phase 2 smoke test: attach to a trigger's OnEnter event.
// When the player enters the trigger, displays floating text.

void main()
{
    object oPC = GetEnteringObject();

    // Only fire for the player, not party members or NPCs
    if (!GetIsPC(oPC))
        return;

    // Display floating text above the player
    FloatingTextStringOnCreature("ZZ Mod Framework Active!", oPC, FALSE);

    // Also send to the feedback/combat log for visibility
    SendMessageToPC(oPC, "[zz_mod] Hello world trigger fired successfully.");
}
