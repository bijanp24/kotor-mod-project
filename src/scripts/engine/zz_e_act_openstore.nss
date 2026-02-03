// zz_e_act_openstore.nss
// Engine Layer (MIT) -- Dialog action: open a store
// Opens a merchant store from within a dialog tree.
//
// Reads the store tag from SELF's LocalString 0. If not set, falls back
// to the default store tag "zz_sw_store_dera".
//
// Usage in dialog (.dlg) editor:
//   Set this script as the "Script" action on the dialog node where
//   the player chooses to trade/barter.
//   Optionally set LocalString 0 on the NPC to a custom store tag.

void main()
{
    object oPC = GetFirstPC();

    // Try to read a custom store tag from the NPC's local string
    string sStoreTag = GetLocalString(OBJECT_SELF, 0);

    // Fall back to the default derelict store
    if (sStoreTag == "")
        sStoreTag = "zz_sw_store_dera";

    object oStore = GetObjectByTag(sStoreTag);

    if (!GetIsObjectValid(oStore))
    {
        SendMessageToPC(oPC,
            "[zz_act_openstore] ERROR: store '" + sStoreTag + "' not found.");
        return;
    }

    // Small delay to let the dialog close before opening the store UI
    DelayCommand(0.5, OpenStore(oStore, oPC));
}
