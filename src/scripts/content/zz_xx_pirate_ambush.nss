// zz_xx_pirate_ambush.nss
// Replacement IP Layer (MIT) -- Pirate ambush trigger (non-SW version)
// Identical logic to zz_sw_pirate_ambush.nss but with non-SW flavor text.

#include "zz_e_quest_state"
#include "zz_e_const_dera"
#include "zz_e_util_spawn"
#include "zz_e_util_door"

void main()
{
    object oPC = GetEnteringObject();

    if (!GetIsPC(oPC))
        return;

    int nState = zz_QuestGetState(ZZ_QUEST_DERELICT);
    if (nState < 30 || nState >= 40)
        return;

    // Alert the player
    FloatingTextStringOnCreature(
        "Raiders! They must have been tracking this vessel!",
        oPC, FALSE);
    SendMessageToPC(oPC,
        "[Quest Update] The Wreck: Syndicate raiders have boarded the ship!");

    // Lock the doors to prevent escape.
    // Tags must match zz_m01aa_git.json door definitions.
    zz_SealDoor("zz_door_cargo");
    zz_SealDoor("zz_door_exit");

    // Spawn 2 rank-and-file raiders and 1 leader at their waypoints
    zz_SpawnAtWaypoint("zz_xx_pirate_01", "zz_wp_pirate_01", TRUE);
    zz_SpawnAtWaypoint("zz_xx_pirate_01", "zz_wp_pirate_02", TRUE);
    zz_SpawnAtWaypoint("zz_xx_pirate_02", "zz_wp_pirate_03", TRUE);

    // Advance quest to state 40
    zz_QuestAdvance(ZZ_QUEST_DERELICT, 30, 40, "zz_quest_dera");

    // Fallback: unlock doors after 2 minutes in case OnDeath script fails
    DelayCommand(120.0, zz_UnlockDoor("zz_door_cargo", TRUE));
    DelayCommand(120.0, zz_UnlockDoor("zz_door_exit", TRUE));
}
