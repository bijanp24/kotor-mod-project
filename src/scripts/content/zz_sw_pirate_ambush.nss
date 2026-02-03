// zz_sw_pirate_ambush.nss
// Content Layer (Star Wars) -- Pirate ambush trigger OnEnter script
// Fires when the player enters the ambush trigger zone in the cargo bay.
// If quest state is >= 30 (gained cargo access) and < 40 (ambush not yet
// triggered): spawns 3 pirates at designated waypoints, locks the cargo
// bay doors, and advances the quest to state 40.
//
// Attach to a trigger placed in the cargo bay (rm_cargo) area.
// Waypoints: zz_wp_pirate_01, zz_wp_pirate_02, zz_wp_pirate_03
// Doors to lock: zz_door_cargo_01, zz_door_cargo_02

#include "zz_e_quest_state"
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

    // Lock the cargo bay doors to prevent escape
    zz_SealDoor("zz_door_cargo_01");
    zz_SealDoor("zz_door_cargo_02");

    // Spawn 3 pirates at their waypoints (hostile by default)
    zz_SpawnAtWaypoint("zz_sw_pirate_01", "zz_wp_pirate_01", TRUE);
    zz_SpawnAtWaypoint("zz_sw_pirate_01", "zz_wp_pirate_02", TRUE);
    zz_SpawnAtWaypoint("zz_sw_pirate_01", "zz_wp_pirate_03", TRUE);

    // Advance quest to state 40 (pirate ambush triggered)
    zz_QuestAdvance(ZZ_QUEST_DERELICT, 30, 40, "zz_quest_dera");

    // After the combat is resolved (all pirates dead), the doors will be
    // unlocked by the OnDeath script of the last pirate, or by a
    // heartbeat check. For now, set a delayed unlock as a fallback.
    DelayCommand(120.0, zz_UnlockDoor("zz_door_cargo_01", TRUE));
    DelayCommand(120.0, zz_UnlockDoor("zz_door_cargo_02", TRUE));
}
