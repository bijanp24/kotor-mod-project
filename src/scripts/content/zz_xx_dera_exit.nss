// zz_xx_dera_exit.nss
// Replacement IP Layer (MIT) -- Exit transition script (non-SW version)
// Warps player back to the hub area. In a standalone context, this would
// warp to whatever serves as the player's home base module.

void main()
{
    // For KOTOR mod: warp back to Ebon Hawk
    // For standalone: replace with appropriate hub module
    StartNewModule("ebo_m12aa", "ebo_wp_return");
}
