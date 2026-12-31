// Universal YouTube Presentation Player - one-time kiosk setup.
// Use only on a newly rezzed, upright, unlinked cube.
// The owner touches the vertical face that will display the player.
string PLAYER = "https://nelliemuller.github.io/universal-youtube-player/";

integer safeCube()
{
    list shape = llGetPrimitiveParams([PRIM_TYPE]);
    return (llGetNumberOfPrims() == 1
        && llGetAttached() == 0
        && !llGetStatus(STATUS_PHYSICS)
        && llList2Integer(shape, 0) == PRIM_TYPE_BOX
        && llGetNumberOfSides() == 6
        && llVecDist(llRot2Up(llGetRot()), <0.0, 0.0, 1.0>) < 0.01);
}

default
{
    state_entry()
    {
        llOwnerSay("Touch the front vertical face of this NEW cube to create your presentation kiosk.");
    }

    touch_start(integer count)
    {
        if (llDetectedKey(0) != llGetOwner()) return;
        if (!safeCube())
        {
            llOwnerSay("Setup stopped. Use a new upright, unlinked, nonphysical cube.");
            return;
        }

        integer face = llDetectedTouchFace(0);
        vector normal = llDetectedTouchNormal(0) / llGetRot();
        if (face < 0 || face >= llGetNumberOfSides()
            || llVecMag(normal) < 0.5 || llFabs(normal.z) > 0.1)
        {
            llOwnerSay("Touch a vertical side of the upright cube, not the top or bottom.");
            return;
        }

        list old = llGetPrimMediaParams(face, [PRIM_MEDIA_HOME_URL, PRIM_MEDIA_CURRENT_URL]);
        if (llList2String(old, 0) != "" || llList2String(old, 1) != "")
        {
            llOwnerSay("Setup stopped because this face already has media. Use a fresh cube.");
            return;
        }

        vector size = <8.0, 0.1, 4.5>;
        if (llFabs(normal.x) > llFabs(normal.y))
            size = <0.1, 8.0, 4.5>;

        llSetScale(size);
        if (llVecDist(llGetScale(), size) > 0.01)
        {
            llOwnerSay("The simulator did not accept the board size. Setup stopped.");
            return;
        }

        integer result = llSetPrimMediaParams(face, [
            PRIM_MEDIA_HOME_URL, PLAYER,
            PRIM_MEDIA_CURRENT_URL, PLAYER,
            PRIM_MEDIA_AUTO_PLAY, TRUE,
            PRIM_MEDIA_AUTO_SCALE, TRUE,
            PRIM_MEDIA_AUTO_ZOOM, FALSE,
            PRIM_MEDIA_FIRST_CLICK_INTERACT, TRUE,
            PRIM_MEDIA_WIDTH_PIXELS, 1920,
            PRIM_MEDIA_HEIGHT_PIXELS, 1080,
            PRIM_MEDIA_PERMS_CONTROL, PRIM_MEDIA_PERM_OWNER,
            PRIM_MEDIA_PERMS_INTERACT, PRIM_MEDIA_PERM_OWNER
        ]);

        if (result != STATUS_OK)
        {
            llOwnerSay("Media setup did not succeed. Status: " + (string)result + ". Check the viewer or grid media settings.");
            return;
        }

        // Align the 1920 x 1080 media region within a 2048 x 2048 texture.
        llSetPrimitiveParams([
            PRIM_TEXTURE, face, TEXTURE_BLANK,
            <0.9375, 0.52734375, 0.0>,
            <-0.03125, -0.236328125, 0.0>, 0.0,
            PRIM_COLOR, face, <1.0, 1.0, 1.0>, 1.0,
            PRIM_FULLBRIGHT, face, TRUE
        ]);
        llSetObjectName("Universal YouTube Presentation Kiosk");
        llOwnerSay("Kiosk ready. Use the media controls to play a video. Owner interaction is enabled. Remove the setup script from Contents when finished.");
        state configured;
    }
}

state configured
{
    state_entry()
    {
        // No ongoing activity or external requests.
    }
}
