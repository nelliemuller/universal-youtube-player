# Universal YouTube Presentation Player

A lightweight, reusable player for web browsers, Second Life and OpenSim media surfaces. Created for educators and virtual world events. The player begins without a selected video.

## Use the player

Once GitHub Pages is enabled, open https://nelliemuller.github.io/universal-youtube-player/ .

1. Paste a YouTube video or livestream URL, or its 11-character video ID.
2. Choose whether playback should start muted to reduce audio feedback.
3. Select Play to open the full-window YouTube player, or Copy presentation link to use that video on a shared media surface.
4. In Second Life or OpenSim, select the board's front face in Edit, open Media settings, and paste the generated presentation link into its home page URL. Set the screen and media dimensions to 16:9 (for example, 1920 x 1080), enable auto-scale, and configure media permissions so only the intended organizers can change the board.
5. Return to the blank player URL to choose another video.

## Automatic kiosk setup (optional)

For a fresh, upright, unlinked cube, open [kiosk-setup.lsl](kiosk-setup.lsl), copy the script into a new script in the cube's Contents, save it, close Edit, and touch the vertical face you want to display the video on. It sets the board to 8 x 4.5 metres, 1920 x 1080 media, white/full-bright face and media alignment. The owner can interact with the board; adjust media permissions for presenters or audience members if needed. Remove the setup script after it finishes. This is a one-time configuration, not a streaming server. The script has not yet been compiled or tested in a virtual world viewer.

## Hosting

Enable GitHub Pages in this repository's Settings > Pages. Choose Deploy from a branch, main, and / (root). No server-side code, API key, or video storage is needed. GitHub serves the HTML; YouTube serves the video.

## Limitations

Videos must allow embedding and be accessible to viewers. The page uses YouTube's standard iframe with an explicit referrer policy, following Linden Lab's guidance for embedded YouTube playback. This may address Error 153, but viewer compatibility must be tested. Autoplay, stream quality, and audio depend on the browser and YouTube. Separate viewers may experience different playback delays; the player does not synchronize playheads or provide its own access control system.

[Second Life guidance](https://community.secondlife.com/news/featured-news/youtube-embeds-in-second-life-what-happened-and-how-to-keep-your-media-working-r11233/)
