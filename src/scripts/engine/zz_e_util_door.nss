// zz_e_util_door.nss
// Engine Layer (MIT) -- Door lock/unlock utilities
// Manages door states, lock difficulty, and key-based access.

// Lock a door by tag with a specified DC.
// sDoorTag  -- tag of the door object
// nLockDC   -- difficulty class for Security skill check (0 = unpickable)
void zz_LockDoor(string sDoorTag, int nLockDC = 0);
void zz_LockDoor(string sDoorTag, int nLockDC = 0)
{
    object oDoor = GetObjectByTag(sDoorTag);
    if (!GetIsObjectValid(oDoor))
    {
        SendMessageToPC(GetFirstPC(), "[zz_door] ERROR: door '" + sDoorTag + "' not found.");
        return;
    }

    SetLocked(oDoor, TRUE);
    if (nLockDC > 0)
    {
        SetLockUnlockDC(oDoor, nLockDC);
    }
}

// Unlock a door by tag, optionally opening it.
void zz_UnlockDoor(string sDoorTag, int bOpen = FALSE);
void zz_UnlockDoor(string sDoorTag, int bOpen = FALSE)
{
    object oDoor = GetObjectByTag(sDoorTag);
    if (!GetIsObjectValid(oDoor))
    {
        SendMessageToPC(GetFirstPC(), "[zz_door] ERROR: door '" + sDoorTag + "' not found.");
        return;
    }

    SetLocked(oDoor, FALSE);
    if (bOpen)
    {
        AssignCommand(oDoor, ActionOpenDoor(oDoor));
    }
}

// Check if a door is currently locked.
int zz_IsDoorLocked(string sDoorTag);
int zz_IsDoorLocked(string sDoorTag)
{
    object oDoor = GetObjectByTag(sDoorTag);
    if (!GetIsObjectValid(oDoor))
        return FALSE;
    return GetLocked(oDoor);
}

// Open a door with a scripted animation (useful for cutscenes).
void zz_OpenDoorAnimated(string sDoorTag);
void zz_OpenDoorAnimated(string sDoorTag)
{
    object oDoor = GetObjectByTag(sDoorTag);
    if (!GetIsObjectValid(oDoor))
        return;

    SetLocked(oDoor, FALSE);
    AssignCommand(oDoor, ActionOpenDoor(oDoor));
}

// Close and lock a door (e.g., for trapping the player in an ambush room).
void zz_SealDoor(string sDoorTag, int nLockDC = 0);
void zz_SealDoor(string sDoorTag, int nLockDC = 0)
{
    object oDoor = GetObjectByTag(sDoorTag);
    if (!GetIsObjectValid(oDoor))
        return;

    AssignCommand(oDoor, ActionCloseDoor(oDoor));
    // Delay the lock slightly to let the close animation finish
    DelayCommand(1.0, SetLocked(oDoor, TRUE));
    if (nLockDC > 0)
    {
        DelayCommand(1.0, SetLockUnlockDC(oDoor, nLockDC));
    }
}

// Set a door to require a key item to open.
// sKeyTag -- the Tag of the key item the player must possess.
// NOTE: KOTOR's SetKeyTag() is unavailable at runtime. The key tag must be
// set in the door's .utd blueprint via K-GFF (KeyName field). This function
// locks the door and sets feedback text; pair it with a blueprint that has
// the KeyName and KeyRequired fields configured.
void zz_SetDoorKeyRequired(string sDoorTag, string sKeyTag);
void zz_SetDoorKeyRequired(string sDoorTag, string sKeyTag)
{
    object oDoor = GetObjectByTag(sDoorTag);
    if (!GetIsObjectValid(oDoor))
        return;

    SetLocked(oDoor, TRUE);
    SetLockKeyRequired(oDoor, TRUE);
    SetKeyRequiredFeedbackMessage(oDoor,
        "This door requires a key. [" + sKeyTag + "]");
}

// Transition door script: warp player to a module.
// Use this as the OnClick/OnOpen script for a transition door.
// sModule    -- module ResRef to warp to (e.g., "zz_m01aa")
// sWaypoint  -- waypoint tag in the target module for spawn point
void zz_TransitionDoor(string sModule, string sWaypoint);
void zz_TransitionDoor(string sModule, string sWaypoint)
{
    object oPC = GetFirstPC();
    StartNewModule(sModule, sWaypoint);
}
