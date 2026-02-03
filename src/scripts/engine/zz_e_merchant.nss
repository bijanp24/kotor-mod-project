// zz_e_merchant.nss
// Engine Layer (MIT) -- Merchant store opening script
// Opens a store when called. The store tag is derived from the calling
// object's own tag. Attach to a placeable's OnUsed or a creature's
// dialog action node.
//
// Convention: the object's tag should match the .utm store blueprint tag.
// For example, a placeable tagged "zz_sw_store_dera" will open the store
// with that same tag.

void main()
{
    object oPC = GetFirstPC();

    // Derive the store tag from this object's tag
    string sStoreTag = GetTag(OBJECT_SELF);

    // Find the store object in the module
    object oStore = GetObjectByTag(sStoreTag);

    if (!GetIsObjectValid(oStore))
    {
        SendMessageToPC(oPC,
            "[zz_merchant] ERROR: store '" + sStoreTag + "' not found.");
        return;
    }

    // Open the store UI for the player
    OpenStore(oStore, oPC);
}
