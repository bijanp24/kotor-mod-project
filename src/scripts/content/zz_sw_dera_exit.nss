// zz_sw_dera_exit.nss
// Content Layer (Star Wars) -- Exit / return transition script
// Warps the player back to the Ebon Hawk module when they use the
// airlock exit door or transition trigger.
//
// Target module: ebo_m12aa (Ebon Hawk)
// Target waypoint: ebo_wp_return
//
// Attach to the airlock door's OnOpen/OnClick event, or to a
// transition trigger's OnEnter event in rm_airlock.

void main()
{
    // For trigger-based transitions, verify it's the PC
    object oPC = GetEnteringObject();
    if (GetIsObjectValid(oPC))
    {
        if (!GetIsPC(oPC))
            return;
    }
    else
    {
        // If called as a door script (no entering object), use GetFirstPC
        oPC = GetFirstPC();
    }

    // Transition back to the Ebon Hawk
    StartNewModule("ebo_m12aa", "ebo_wp_return");
}
