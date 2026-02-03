// zz_sw_dera_locked.nss
// Content Layer (Star Wars) -- Locked door script for the hidden chamber
// OnFailToOpen: displays a message about the security system.
// The door requires Security DC 25 to pick, or the keycard item
// "zz_e_keycard_01" to bypass.
//
// Attach to the hidden chamber door's OnFailToOpen event.
// The door should be set as Locked=TRUE, LockDC=25 in its .utd blueprint.
// The door tag should be "zz_door_hidden".

#include "zz_e_util_check"
#include "zz_e_util_door"

void main()
{
    object oPC = GetFirstPC();

    // Check if the player has the keycard
    if (zz_CheckHasItem("zz_e_keycard_01"))
    {
        // Player has the keycard -- unlock and open the door
        FloatingTextStringOnCreature(
            "The keycard slots in... the security system disengages.",
            oPC, FALSE);

        zz_UnlockDoor("zz_door_hidden", TRUE);

        SendMessageToPC(oPC,
            "[Keycard Used] The hidden chamber door opens.");
        return;
    }

    // Check if the player's Security skill is high enough
    // (This is informational -- the actual DC check is handled by the
    // engine's built-in Security skill roll against the door's LockDC.
    // This script fires on FAIL, so we just display the failure message.)
    int nSecurityRank = GetSkillRank(SKILL_SECURITY, oPC);

    if (nSecurityRank < 25)
    {
        FloatingTextStringOnCreature(
            "This door's security system is still active.",
            oPC, FALSE);

        SendMessageToPC(oPC,
            "The lock mechanism is beyond your current Security skill. "
            + "You might need a keycard or a computer terminal to override it. "
            + "(Requires Security 25 or the security keycard)");
    }
    else
    {
        // Player has enough skill but rolled poorly -- encourage retry
        FloatingTextStringOnCreature(
            "The lock resists your attempt. Try again.",
            oPC, FALSE);
    }
}
