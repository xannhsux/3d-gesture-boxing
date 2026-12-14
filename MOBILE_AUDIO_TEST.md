# Mobile Audio Testing Guide

## Problem

On phones and iPads, tapping the "Test Sound" button produces no sound.

## Implemented Fixes

The audio handling addresses iOS/Safari Web Audio API restrictions:

1. **Synchronous initialization**: Create AudioContext directly in a synchronous user event handler.
2. **Active resumption**: Resume AudioContext on user interactions.
3. **Detailed logging**: Log audio state and errors to the console for debugging.

## Test Steps

### Testing on a Phone or iPad

1. Open Safari on iOS or Chrome on Android.
2. Visit the deployed game URL.
3. Optionally connect developer tools to inspect logs:
   - iOS Safari: Connect to a Mac and use Safari's Develop menu.
   - Android Chrome: Use `chrome://inspect` for remote debugging.
4. If the page provides a **Test Sound** button, tap it:
   - The button should display "Test Sound".
   - You should hear a sound after tapping it.
   - The button should temporarily display "Audio Ready!" on success or "Audio Failed" on failure.
5. Check the console for messages such as:

```text
Audio test button clicked
AudioContext created in click handler, state: running
Audio context resumed, state: running
Playing punch sound, AudioContext state: running
Punch sound oscillators created and started
```

The standalone `audio-test.html` page also provides an audio test button and on-screen logs. Its button displays "Playback successful!" after playback.

### Expected Behavior

- A punch sound plays.
- The button provides success feedback.
- The console reports an AudioContext state of `running`.

### If There Is Still No Sound

1. Check that the device is not muted.
2. Increase the volume to an audible level.
3. Check whether the browser requires permission for audio playback.
4. Tap the game canvas or press Space on desktop to activate audio.
5. Check the console for JavaScript errors.

## Technical Details

### iOS/Safari Audio Initialization

Initialize AudioContext directly in the user interaction handler, before awaiting asynchronous work. The implementation uses this pattern to unlock audio on mobile browsers.

```javascript
// Create the context synchronously in the click handler.
audioTestBtn.addEventListener('click', function() {
    if (!audioCtx) {
        audioCtx = new AudioContext();
    }
    audioCtx.resume();
});

// Avoid delaying context creation until after asynchronous work.
audioTestBtn.addEventListener('click', async () => {
    await someAsyncFunction();
    audioCtx = new AudioContext(); // May miss the user activation window.
});
```

## Deploying Updates

From the project directory, commit and push the changes to update the hosted site:

```bash
git add game.js
git commit -m "Fix mobile audio: synchronous AudioContext initialization"
git push
```

Wait for GitHub Pages to finish deploying, then test again.
