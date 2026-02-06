// zz_sw_pirate_ambush.nss
// Content Layer (Star Wars) -- Pirate ambush trigger OnEnter script
// Fires when the player enters the ambush trigger zone in the cargo bay.
// If quest state is >= 30 (gained cargo access) and < 40 (ambush not yet
// triggered): spawns 3 pirates at designated waypoints, locks the cargo
// bay doors, and advances the quest to state 40.
//
// Attach to a trigger placed in the cargo bay (rm_cargo) area.
// Waypoints: zz_wp_pirate_01, zz_wp_pirate_02, zz_wp_pirate_03
// Doors to lock: zz_door_cargo, zz_door_exit

#include "zz_e_quest_state"
#include "zz_e_const_dera"
#include "zz_e_util_spawn"
#include "zz_e_util_door"

void main()
{
    object oPC = GetEnteringObject();

    // Only trigger on the player character
    if (!GetIsPC(oPC))
        return;

    // Check quest state -- ambush triggers after gaining cargo access
    int nState = zz_QuestGetState(ZZ_QUEST_DERELICT);
    if (nState < 30 || nState >= 40)
        return;

    // -- Ambush sequence begins --

    // Alert the player
    FloatingTextStringOnCreature(
        "Pirates! They must have been tracking this vessel!",
        oPC, FALSE);
    SendMessageToPC(oPC,
        "[Quest Update] The Derelict: A pirate boarding party has ambushed you!");

    // Lock the doors to prevent escape.
    // Tags must match zz_m01aa_git.json door definitions.
    zz_SealDoor("zz_door_cargo");
    zz_SealDoor("zz_door_exit");

    // Spawn 2 rank-and-file pirates and 1 leader at their waypoints
    zz_SpawnAtWaypoint("zz_sw_pirate_01", "zz_wp_pirate_01", TRUE);
    zz_SpawnAtWaypoint("zz_sw_pirate_01", "zz_wp_pirate_02", TRUE);
    zz_SpawnAtWaypoint("zz_sw_pirate_02", "zz_wp_pirate_03", TRUE);

    // Advance quest to state 40 (pirate ambush triggered)
    zz_QuestAdvance(ZZ_QUEST_DERELICT, 30, 40, "zz_quest_dera");

    // Fallback: unlock doors after 2 minutes in case OnDeath script fails
    DelayCommand(120.0, zz_UnlockDoor("zz_door_cargo", TRUE));
    DelayCommand(120.0, zz_UnlockDoor("zz_door_exit", TRUE));
}
