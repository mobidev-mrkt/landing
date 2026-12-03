---
name: webinar-shorts
description: Turn a MobiDev webinar recording (a Google Drive link to a Zoom recording) into 10 vertical YouTube Shorts, 25–45 s each, in the MobiDev brand (Brand Book 2026), built for reach: strongest line first, a closing question to the viewer, and descriptions that send viewers to the 5–8 min cut on the same topic (Related video, pinned comment), plus Google Drive folders. Use when someone sends a webinar video link and asks for Shorts, Reels, clips or "нарізку" from it, or says "зроби шортси з вебінару", "ось новий вебінар". Needs the it-reelsmaker plugin enabled; works for any webinar: topic, speakers, offers and CTAs come from each request; the format and brand decisions stay fixed.
---

# Webinar → 10 YouTube Shorts (MobiDev)

A method for **any** MobiDev webinar, whatever the topic, speakers or offer (first proven on Webinar 13, Oct 2026: 10 Shorts in ~2.5 h of work). Nothing below is tied to one webinar: topics, speakers, CTAs and cut topics come from each request and its recording. The **it-reelsmaker** plugin does the editing;
this skill pins every choice that was already made, so don't ask about them again: brand `mobidev`, style "Brand",
subtitles "Accent", the webinar's language (English so far), MobiDev Brand Book 2026, the video as an edge-to-edge band (no Zoom window), natural
pacing ×1.1, designed scenes only (no B-roll, memes, music), no logo and no end card (the Short ends on a question to
the viewer), voice only (music is picked in YouTube), the Shorts memo below.

Talk to the person in their language (Ukrainian so far). Load the it-reelsmaker skill too (`Skill: it-reelsmaker:it-reelsmaker`)
for its rules (quality rules, reading-time floor, facts only from the speech); this file overrides its questions.

## What to ask, and only this
From the request take: the video link, **the offers / CTAs of this webinar** (which pages or lead magnets the cuts
sell, and how many Shorts per offer; default split: even), speakers to favor or avoid, anything new. CTA keys live in
`reels/brands/mobidev/cta.md`; a new offer gets a new key there (Main, Clarifier, URL) before step 3. If the request
names no offer, ask once which page(s) this webinar should lead to; the last ones used (`transition`, `checklist`) are
only a suggestion, not a default. Two stops for approval, both required:
1. **10 moments** with webinar timecodes, speaker, hook line, CTA (step 3).
2. **Hooks and scene texts** for all 10 (step 7). A cut plan is shown together with the moments' approval only if
   something unusual came up (retakes, cut-out words).
Then render without further questions and deliver.

## Shorts memo: strategy and optimization (always)
Source: the team's memo "Shorts з вебінару: стратегія та оптимізація"
(https://docs.google.com/document/d/1fY0X3eZGtCrJ9rKemYouRN7t7vb1TUFoNREDMdZQRvc). What it fixes:
- **Role in the funnel.** Shorts do not bring leads: they bring reach and a click to the **5–8 min cut** on the same
  topic. The cut converts (the offer's link with UTM in the cut's description and pinned comment). This
  skill makes only the Shorts; the cuts are made elsewhere. Each Short is tied to a cut topic in the descriptions doc.
- **Per Short:** a hook in the first 1–2 s (a claim, a number or a pain; no "hi", no logo); the hook text on screen from
  frame 0; one thought, **25–45 s**, pauses and intros cut; **the strongest line first, context after** (re-order the
  ranges in `cut.json`, do not just trim the fragment); big burned-in subtitles with the key word highlighted; a change
  on screen every 2–4 s (subtitle words, scenes); the end **loops back or asks the viewer a question** (no CTA card).
- **Publishing (descriptions doc):** title with the key phrase + 1–3 hashtags; Related video → the 5–8 min cut on the
  same topic (not the full webinar); pinned comment "Full breakdown + <lead magnet or offer> — in the video above ↑" (the memo's example: "Full breakdown + checklist"); links in
  Shorts descriptions are not clickable; 2–4 Shorts per cut, the cut goes live before its Shorts; 3–5 Shorts a week,
  not all in one day; duplicate on LinkedIn as native video with the link in the first comment.
- **Analytics (YouTube Studio → Shorts):** "Viewed vs swiped away" below ~60–70 % → change the first line;
  "Average % viewed" below ~70–80 % → too long or sags in the middle; compare Shorts with each other; A/B two versions
  with different first sentences. The ranking signals in order: viewed vs swiped, retention, loops, shares/comments,
  subscriptions after viewing, topic (title, hashtags, what is said).

## Brand: MobiDev Brand Book 2026 (always)
Visual rules come from the **Brand Book 2026** (Figma `SJjHqsMSy2khoMtSWXHMDF`). When the `mobidev-brand-guidelines`
skill is available, load it before choosing scene texts and colors; when the book and an older file disagree, the book
wins. What the book fixes for these Shorts, already wired into the brand profile and the kit overrides:
- **Four colors only:** Main Black `#222222` (field), Main Green `#4AD57B` (highlights, hook pill, key numbers, card
  borders, CTA), White (text, logo), Main Red `#DE7356` **only** for a problem, mistake, decline or risk. No old blue,
  jade or `#F7F7F7` light surfaces.
- **Background:** `#222222` with the book's green→jade→blue glow (`colors.extra.backdrop`, glow below the window, never
  behind text); the end card uses `backdrop_cta` (glow at the top, like the book's CTA slide).
- **Cards:** overlay quotes, stats and list plates are dark (`colors.extra.card`) with a 2 px green border; numbers green.
- **Risk scenes:** a scene whose text is a problem or risk ("your data will leak", "QA can't handle it") gets
  `"risk": true` in its `visual_plan.json` entry (set it after `visual_plan.py add`); `render.sh` passes it on and the
  kit draws it in Main Red with a 10 % red fill. Never red for a CTA, a heading by default or decoration.
- **Logo:** white (`mobidev-logo-white.svg`) on dark, never recolored, no effects.
- **Fonts:** Inter (display) + Open Sans (body), as local files. Video sizes are not in the book yet (🟡): keep the kit's.
New brand assets from the book (backgrounds, logos) live in `reels/brands/mobidev/assets/`; when the book changes, update
them there, re-export the brand and re-run `setup.sh`.

## Files and ids
`$W` = this skill's `scripts/` folder (the "Base directory for this skill" shown when it loads, plus `/scripts`).
The working project is `reels/` at the root of the current git repo (created by `setup.sh` with the MobiDev brand
from this plugin's `assets/` if it is missing; an existing `reels/` with its brand is kept). The Remotion project
goes next to it, `reels-remotion/`, and is kept out of git.
Webinar id `w<N>` (for example `w14`), video ids `w14-01` … `w14-10`. Everything lives in `reels/`:
`source/w14.mov` (not in git), `edit/w14-clips.tsv`, `edit/w14-spans.tsv`, `edit/w14-hooks.tsv`, `edit/w14-scenes.sh`,
`edit/w14-01/…`, deliveries in `edit/delivery/w14/<cta key>/`. `source $W/env.sh` sets `$S` (the it-reelsmaker
scripts), `$REELS`, `$R` and `$B`.

## Steps

**0. Setup** (fresh container, ~5 min): `bash $W/setup.sh`, then `source $W/env.sh`. It creates `reels/` if needed
(MobiDev brand, settings, `.gitignore`), installs gdown, faster-whisper (medium), opencv, the YuNet face model, the
Remotion project `reels-remotion/` (outside git) with the kit override from `assets/`, and exports the brand.
Work on the session's branch; commit and push the project files (not video) as you go.

**1. Download** with gdown by file id (this gdown has no `--fuzzy`):
`cd reels/source && gdown <FILE_ID> -O w14.mov`. Probe it (`ffprobe`): expect 1920×1080 Zoom, ~60 min.

**2. Scouting transcript** of the whole hour (~15 min, run in the background):
`ffmpeg -i source/w14.mov -vn -ac 1 -ar 16000 edit/_scout/w14.wav` then
`python3 $W/scout.py edit/_scout/w14.wav edit/_scout/w14`. Meanwhile grab frames every 5 min
(`fps=1/300,scale=480:270,tile=4x3`) and check the speaker window: MobiDev's Zoom template puts it at
x 192–1728, y 183–1046 with the name plate bottom-left from y ≈ 895. If the frames differ, measure a full-size frame
and pass `CROP=w:h:x:y` (above the name plate) to `make_clips.sh`.

**3. Pick 10 moments** (read the whole transcript): one self-contained thought, story or number, 30–55 s of raw speech
→ **25–45 s** after the cut (Shorts memo). Prefer stories with a payoff (a client case, a failure, a paradox), lists ("three questions",
"four steps") and numbers; skip the host's lines, intros, Q&A logistics, the slides at the end. Group the moments into 2–4 **cut topics**
of this webinar (each becomes a 5–8 min cut) and map every cut topic to one of this webinar's CTA keys by meaning
(on Webinar 13: AI SDLC adoption → `transition`, legacy / modernization → `checklist`; a new webinar has its own topics
and offers). Moments from the Q&A part where the
screen shows a slide and the speaker is only a thumbnail are unusable: check frames before proposing them. Mix the speakers.
Show a table: # · webinar timecode · speaker · hook line · cut topic · CTA, plus 2–3 reserves. **Wait for "yes".**

**4. Clips and transcripts.** Write `edit/w14-clips.tsv` (`id<TAB>start<TAB>end<TAB>SPEAKER NAME`, source seconds with
3–5 s of margin; extend a clip if the thought ends after it) and run `bash $W/make_clips.sh w14`. Each clip is the crop
plus a #222222 strip below (subtitles live there; without it the chin sits at the crop's bottom edge and there is no
room for subtitles). Transcripts: medium, ~0.6× real time.

**5. Cut lists.** Read each transcript (`python3 $W/words.py src w14-01`, words in a range: `… src w14-01 12-15`) and
choose spans by meaning, **strongest line first**: the ranges in `edit/w14-spans.tsv` are in output order, so put the
claim, number or pain at the start and the context after it (Shorts memo). Whole sentences, drop the host, false starts, "you know it's like with this thing",
unclear phrases. **Span edges go in the middle of the pauses**, never at Whisper's word start/end (they fall inside
the sound). Re-transcribe doubtful spots without context: `python3 $S/transcribe.py snip edit/<id> source/<id>.mp4
--from A --to B` (≤ 5 s): it finds "um" at an edge and self-corrections ("depends, um, depended": no pause → keep
whole, fix the subtitle). Write `edit/w14-spans.tsv` (`id<TAB>a-b,c-d,…`) and run `python3 $W/build_cuts.py w14`.
It uses `--thr -38` (Zoom audio is quiet; −30 dropped real words), natural pacing, speed 1.1, merges ranges where a
word fell into a cut pause, measures white balance, builds and checks every edge by audio. For each remaining edge
warning: snip-transcribe it, move the edge, rebuild with `python3 $W/build_cuts.py w14 w14-03`.
Fix recognition errors in `cut.json → fix` (every occurrence) or `fix_at` (`at` = source second of the word): names
(take the speakers' names from the webinar's intro or invite; MobiDev), and the webinar's own terms (on Webinar 13: "QA" heard as "key", "spec" as "space", "SDLC" as "DLC", "repo" as "wrapper"). Grep all transcripts for the key terms once and fix them in every video.
Then `cut.py edit/<id>` again (build_cuts keeps your fixes).

**6. Layout and faces:** `bash $W/setup_videos.sh w14` (the video as a full-width band `[0,560,1080,960]` with square
corners — `render.sh` sets them — no label, Brand/Accent, calm). It prints spans without room for subtitles: should be 0.

**7. Hooks and scenes.** Hooks in `edit/w14-hooks.tsv` (`id<TAB>hook<TAB>cta key<TAB>closing question`): the hook ≤ 28 characters so it breaks into
2 lines of ≤ 14 (longer → 4 lines over the face); a fact or a question from the clip, no hype. The closing question (≤ 32 characters, to the viewer, about their own
team: "Where does your delivery stall?") replaces the end card for the last 2.6 s and invites comments. Scenes: copy
`$W/scenes.template.sh` to `edit/w14-scenes.sh` (run it with `WEBINAR_SHORTS_ENV=$W/env.sh`), 1–2 per video (quote, list, stat), anchored on spoken words
(`python3 $W/words.py out w14-01`), all `--mode overlay --box 60,240,900,300` (the field above the video). Scenes start after the hook's first 2.4 s
and end before the closing question (duration − 2.6 s). Run it,
then `python3 $S/visual_plan.py validate edit/<id>` (no `--card`: there is no end card) until 0 errors: fix reading-time errors by starting the
scene earlier or making it longer; a quote must be a verbatim run of the transcript; if a scene must outlast the
cut's end, extend the last range by 0.1–0.3 s of silence. Show all hooks, scene texts and closing questions in one table. **Wait for "yes".**

**8. Render all:** `bash $W/render.sh w14` in the background (~1.5–2 min per video). Each line ends with LUFS, peak and
the face audit. "Face in the subtitle band" while the speaker leans forward is expected here: the text sits on the dark
strip below the picture; confirm on a frame (`ffmpeg -ss T -i <mp4> -frames:v 1 …`) instead of re-rendering.
Then contact sheets (8 frames per video, `fps=8/<dur>,scale=135:240,tile=8x1`) and look at them: hook in 2 lines,
lists readable, closing question. Send the MP4s with SendUserFile, one batch per CTA key.

**9. Descriptions and Drive.** Per video: title with the key phrase (≤ 70 chars), 1–3 sentences in the brand voice with
the speaker's name and role, 1–3 hashtags (`#Shorts` counts), **Related video** = the 5–8 min cut on the same topic
(its title or `[CUT: topic]` until it exists), the **pinned comment** "Full breakdown + <offer> — in the video above ↑",
and the target page of that cut (the CTA key's URL from `cta.md`) for whoever posts it; claims only from the speech; no emoji (Drive's
markdown import breaks them; use "→"). Save `edit/w14-descriptions.md`. On Google Drive (in the folder the person gives, else a new one): a folder
"MobiDev Webinar <N> — YouTube Shorts" with **one subfolder per CTA key**, named after the offer and the video numbers
(e.g. "AI SDLC page (01, 04, 05, 08, 09)"), each with a Google Doc of only its Shorts' descriptions; an overview Sheet
(# · speaker · hook · closing question · duration · title · cut topic · CTA) in the main folder (`create_file`,
`contentMimeType: text/markdown`). **The MP4s cannot go through the Drive connector** (it takes the file inline as
base64; 8–18 MB per video is too large): say so and give the folder links for a manual drag-and-drop.

**10. Time log and commit.** Write `edit/w14-time-log.md` from commit times (stage · from · to · minutes; work vs
waiting for approvals) and report the total. Commit everything except video, audio, clips and logs (`reels/.gitignore`
covers them) and push.

## Environment workarounds (all already in the scripts)
- faster-whisper on a file path fails (`metadata_errors`): feed a numpy array (`scout.py`); `transcribe.py` works.
- Remotion can't download its browser: render with `--browser-executable=$B` (Playwright's headless shell).
- The browser does not trust the proxy CA, so Google Fonts fail: the brand uses local woff2 files
  (`reels/brands/mobidev/assets/fonts/`, `source: local`). Don't switch back to `google`.
- The kit shrinks the 60-character checklist CTA to ~30 px: `assets/remotion-overrides/ReelKit.tsx` wraps it into
  2–3 lines; `setup.sh` copies it over the kit (run it again after any `kit.py update`).
- `poster.py bake` (cover in frame 0) is skipped: re-encoding the soft footage fails its own quality check.
- The YuNet model from github.com/raw is an LFS pointer; `setup.sh` downloads from media.githubusercontent.com.

## Reference run (Webinar 13) to compare against
10 videos 27.5–58.0 s (incl. 2.6 s end card), −14.0…−14.3 LUFS, true peak ≤ −1.3 dBFS, 0 text-on-face overlaps;
about 3 h end to end (2 h 35 min of work, the rest waiting for approvals). Its working files are in the
`mobidev-mrkt/landing` repo under `reels/edit/` (cut plan, descriptions, time log, scenes, hooks).
