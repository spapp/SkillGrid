---
id: html-media-embed
title: iframe, audio and video
level: 2
minutes: 9
module: Part 3: Semantics and layout
---
Department sites often host recorded lectures, viva audio clips and a campus map. HTML5 can play media without any plugin, and exams ask about the `controls` attribute, fallback text and the `iframe` tag. Doing it well also means captions for students with hearing loss.

## Media elements

| Element | Use | Key attributes |
|---|---|---|
| `video` | Lecture recordings | `controls`, `width`, `poster`, `muted`, `preload` |
| `audio` | Pronunciation clips, podcasts | `controls` |
| `source` | Offer the same media in more than one format | `src`, `type` |
| `track` | Captions or subtitles file (.vtt) | `kind`, `src`, `srclang`, `label` |
| `iframe` | Show another page inside yours, like a map | `src`, `title`, `loading` |

## Embed a revision video with captions

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>HTML Revision</title>
</head>
<body>
  <h2>HTML revision, lecture 4</h2>
  <video controls width="320" poster="lecture4.jpg" preload="metadata">
    <source src="lecture4.webm" type="video/webm" />
    <source src="lecture4.mp4" type="video/mp4" />
    <track kind="captions" src="lecture4-en.vtt" srclang="en" label="English" default />
    <p>Your browser cannot play this video. <a href="lecture4.mp4">Download the MP4</a>.</p>
  </video>

  <h2>Pronunciation clip</h2>
  <audio controls src="viva-tips.mp3">
    <p>Your browser cannot play audio. <a href="viva-tips.mp3">Download the clip</a>.</p>
  </audio>

  <h2>How to reach the campus</h2>
  <iframe src="https://example.edu/campus-map.html" title="Map to Riverside College campus" width="320" height="200" loading="lazy"></iframe>
</body>
</html>
```

```output
Video player showing lecture4.jpg until played, with play, pause, volume and a CC button
Audio player with controls
A 320 by 200 box showing the campus map page
If a format is not supported, the browser tries the next source; if none work, the fallback text and link show
```

## How the browser picks a source

1. It reads the `source` elements from top to bottom.
2. It plays the first one whose `type` it supports.
3. If none work, it shows the fallback content inside the element.

## About autoplay

Avoid `autoplay`. A video that starts by itself surprises users, wastes mobile data and disturbs screen reader users. Browsers also block autoplay **with sound** until the user has interacted with the site. If a silent background clip really must start on its own, use `autoplay` together with `muted` (and `playsinline` for iPhones), and still give controls to pause it.

> warn: Common mistake: adding `autoplay` and expecting the lecture to start with sound. Modern browsers block it, so the video just sits there, and you lose marks for poor accessibility. Let the user press play.

> tip: Always give an `iframe` a `title`. Screen readers announce it, so the user knows what the embedded frame contains before entering it.

?? What does the controls attribute on video add? | Download only | Play, pause and volume buttons* | Subtitles always | It shows the browser's built-in player controls.
?? Text placed inside the video element is shown when? | Always as a caption | The browser cannot play the video* | Only on mobile | It is fallback content.
?? If a silent clip must start by itself, which pair do browsers allow? | autoplay and loop | autoplay and muted* | controls and poster | Browsers allow muted autoplay but block autoplay with sound.

Q: Why lazy-load images and iframes with loading="lazy"?
A: The browser delays loading them until the user scrolls near them. This saves mobile data and makes the first screen load faster, which matters for students on slow connections.
T: Media

Q: What is the track element for?
A: It links a WebVTT text file of captions or subtitles to a video. Captions help deaf and hard-of-hearing students and anyone watching in a noisy hostel corridor.
T: Media
