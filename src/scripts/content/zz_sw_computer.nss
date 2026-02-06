// zz_sw_computer.nss
// Content Layer (Star Wars) -- Computer terminal interaction script
// OnUsed: if the player has Computer Use >= 10, they can unlock the
// hidden chamber door ("zz_door_hidden") and receive a quest update.
// Otherwise displays "Access Denied" with a skill requirement hint.
//
// Attach to a computer terminal placeable's OnUsed event in the
// cargo bay (rm_cargo) or adjacent corridor.

#include "zz_e_util_check"
#include "zz_e_util_door"
#include "zz_e_quest_state"
#include "zz_e_const_dera"

void main()
{
    object oPC = GetFirstPC();

    // Check if the terminal has already been used
    if (GetLocalBoolean(OBJECT_SELF, 0) == TRUE)
    {
        FloatingTextStringOnCreature(
            "The terminal has already been sliced. No further data available.",
            oPC, FALSE);
        return;
    }

    // Check Computer Use skill
    if (zz_CheckComputer(10))
    {
        // Success -- player has sufficient Computer Use skill

        // Mark terminal as used
        SetLocalBoolean(OBJECT_SELF, 0, TRUE);

        // Unlock the hidden chamber door
        zz_UnlockDoor("zz_door_hidden", TRUE);

        // Display success messages
        FloatingTextStringOnCreature(
            "Terminal sliced. Security overrides accepted... hidden chamber unlocked.",
            oPC, FALSE);

        SendMessageToPC(oPC,
            "[Computer Use: Success] You bypass the frigate's security protocols. "
            + "A hidden chamber has been revealed and unlocked.");

        // If the quest is at cargo access (30) or ambush (40), log it
        int nState = zz_QuestGetState(ZZ_QUEST_DERELICT);
        if (nState >= 30)
        {
            SendMessageToPC(oPC,
                "[Quest Update] The Derelict: A hidden chamber has been discovered. "
                + "There may be additional salvage inside.");
        }
    }
    else
    {
        // Failure -- insufficient Computer Use skill
        FloatingTextStringOnCreature(
            "Access Denied - insufficient technical knowledge.",
            oPC, FALSE);

        SendMessageToPC(oPC,
            "The terminal's security protocols reject your access attempt. "
            + "(Requires Computer Use 10)");
    }
}
