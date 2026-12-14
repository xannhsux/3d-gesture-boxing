# 3D Gesture Punching Game

![Build status placeholder](https://img.shields.io/badge/build-not_configured-lightgrey)
![License placeholder](https://img.shields.io/badge/license-not_specified-lightgrey)
![Version placeholder](https://img.shields.io/badge/version-unreleased-blue)

A browser-based 3D punching game that uses webcam hand tracking to turn forward hand movements into hits on virtual targets.

## Overview

This project demonstrates gesture-based interaction without dedicated controllers. It combines real-time hand tracking, 3D rendering, and sound effects in a static web application.

Features include:

- Independent tracking for left and right hands.
- Rabbit, cell, and custom photo targets.
- Photo cropping for custom targets.
- Animated hit feedback and cell particle effects.
- Synthesized punch sounds.
- A scoreboard showing points, punches, and accuracy.
- Keyboard and touch controls for starting and pausing.

## Tech Stack

| Component | Technology |
| --- | --- |
| Application | HTML, CSS, vanilla JavaScript |
| 3D rendering | Three.js 0.158.0 |
| Model loading | Three.js GLTFLoader |
| Hand tracking | MediaPipe Hands through the TensorFlow.js hand-pose-detection API |
| Face detection | face-api.js |
| Sound | Web Audio API |
| Camera input | Browser MediaDevices API |

Libraries and detection models load from external CDNs. No backend, database, or build pipeline is included.

## Prerequisites

- A browser with WebGL, ES module, and camera support.
- A webcam or front-facing mobile camera.
- Permission to access the camera.
- An internet connection to load external libraries and models.
- Python 3 for the local server, or Node.js for the alternative command.

Use localhost for desktop development and HTTPS when accessing the game from another device.

## Installation

Replace `<repository-url>` with the project's clone URL:

```bash
git clone <repository-url> gesture-punching-game
cd gesture-punching-game
```

Start a local server:

```bash
python3 -m http.server 8000
```

Open [http://localhost:8000](http://localhost:8000).

On macOS or Linux, the included launcher is also available:

```bash
bash start.sh
```

Alternatively, use Node.js:

```bash
npx http-server . -p 8000
```

No API keys, `.env` file, or dependency installation step is required for the Python server workflow. Keep the HTML, JavaScript, CSS, and model files together.

## How to Play

1. Open the game and allow camera access.
2. Wait for hand tracking to initialize.
3. Press **Space** or tap the game canvas to start.
4. Hold your hands where the camera can see them.
5. Move a hand quickly toward the camera to register a punch.
6. Press **Space** or tap the canvas again to pause.

The interface displays fist-readiness feedback. Punch detection itself uses a rapid increase in apparent hand size, with a cooldown between punches.

| Control | Action |
| --- | --- |
| Space | Start or pause |
| Tap or click the game canvas | Toggle play state and initialize audio |
| Rabbit button | Select the rabbit target |
| Cell button | Select the cell target |
| Upload anything | Open custom photo controls |

Each detected punch counts as a hit and awards **50 points**. The accuracy display reflects this simplified hit system rather than precise collision detection.

## Custom Photo Targets

1. Select **Upload anything**.
2. Choose an image using **Choose Photo**.
3. Adjust the crop selection.
4. Select **Confirm & Apply**.
5. Select the rabbit button or **Use Default Rabbit** to restore the default target.

Photo selection and cropping are handled in the browser.

## Project Structure

| Path | Purpose |
| --- | --- |
| `index.html` | Main interface and external library loading |
| `game.js` | Rendering, tracking, gestures, targets, scoring, and audio |
| `style.css` | Layout and responsive styling |
| `rabbit.glb` | Default rabbit model |
| `baymax.glb`, `human.glb`, `humanoid.glb` | Additional bundled model assets |
| `start.sh` | Python server launcher |
| `audio-test.html` | Standalone audio diagnostic page |
| `test-import.html` | Module import diagnostic page |
| `DEPLOYMENT.md` | Deployment notes |
| `MOBILE_GUIDE.md` | Mobile usage notes |
| `MOBILE_AUDIO_TEST.md` | Mobile audio testing notes |

## Deployment

Serve the project as a static website over HTTPS. No server-side application or build command is required.

Preserve relative paths and include the model files alongside the application assets. External CDNs must remain accessible for tracking and rendering dependencies to load.

## Troubleshooting

| Issue | What to check |
| --- | --- |
| Camera does not start | Allow camera access and use localhost or HTTPS. |
| Tracking does not initialize | Check the internet connection and browser console for CDN or model-loading errors. |
| Punches do not register | Improve lighting, keep the hand visible, and make a deliberate forward movement. |
| No sound | Press Space or tap the canvas to initialize audio; check device volume and browser audio settings. |
| Models or modules fail to load | Use a local web server instead of opening `index.html` directly. |
| Mobile performance is slow | Try better lighting and close other camera-intensive applications. |

## License

No license file is included. Add a `LICENSE` file and update the license badge once a license is selected. Review the redistribution terms of bundled models and third-party dependencies before publishing.
