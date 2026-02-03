// zz_e_trans_dera.nss
// Engine Layer (MIT) -- Transition script to enter the derelict module
//
// Attach this script to a door or placeable OnClick/OnOpen event
// in the source module (e.g., Ebon Hawk). When fired, it warps the
// player and party to the derelict module's entry waypoint.
//
// Target: zz_m01aa (The Derelict)
// Spawn:  zz_wp_entry (airlock room)

void main()
{
    StartNewModule("zz_m01aa", "zz_wp_entry");
}
