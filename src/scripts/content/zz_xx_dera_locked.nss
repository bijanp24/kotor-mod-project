// zz_xx_dera_locked.nss
// Replacement IP Layer (MIT) -- Locked door script (non-SW version)

void main()
{
    object oPC = GetClickingObject();
    if (!GetIsPC(oPC))
        oPC = GetFirstPC();

    SendMessageToPC(oPC, "This door's security system is still active. You'll need a security bypass card or sufficient technical skill to open it.");
}
