/* click_sound.hh - panel button click sound: plays the game's button.wav once per click.
 *
 * Lives in imgui/ (a UI concern), not in the forward mechanism layer; only the module
 * directory comes from there. Both platforms bind lazily (no link-time deps) and expose
 * the same symbol.
 *
 * Never fails loudly: returns 0 when the wav or the playback API is unavailable.
 */
#ifndef TC_IMGUI_CLICK_SOUND_H
#define TC_IMGUI_CLICK_SOUND_H

int tc_play_click(void);

#endif /* TC_IMGUI_CLICK_SOUND_H */
