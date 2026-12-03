#!/bin/bash
# Copy to reels/edit/<w>-scenes.sh, set the source line to <skill dir>/scripts/env.sh, and fill in. Scenes are overlays in the field above the window (box below).
# Texts come from the speech: quote lines must be a verbatim run of transcript words; list items and stat captions
# may be paraphrased, numbers only as spoken. Quote labels: the speaker's NAME only (the label counts toward reading time).
# Anchors: --at "word:<word>#<n>" (n-th occurrence in the rough cut; check with words.py out <id>).
# Then: python3 $S/visual_plan.py validate edit/<id> --card  → 0 errors (extend --dur / move --at until it passes).
source "${WEBINAR_SHORTS_ENV:?set WEBINAR_SHORTS_ENV=<skill dir>/scripts/env.sh}"
VP="python3 $S/visual_plan.py"
add(){ id=$1; shift; (cd "$REELS" && $VP add edit/$id --kind scene --mode overlay --box 60,240,900,300 --source speech "$@") || echo "!! add failed: $id $*"; }
H="HELEN KHAILOVA-HORASH"; A="ALEX VASYLCHENKO"

add w10-01 --type stat --at "word:30#1" --dur 4.6 --source-ref "05:40" \
  --value-json '{"from":0,"to":30,"prefix":"+","suffix":"%"}' --lines "revenue per user" --what "+30% revenue per user" --why "the key number"
add w10-01 --type quote --at "word:safety#1" --dur 6.0 --source-ref "04:28" \
  --lines "safety isn't just" "a moral obligation" --accent "moral obligation" --label "$H" --what "the thesis" --why "the video's main thought"

add w10-02 --type list --at "word:churn#1" --dur 9.6 --source-ref "08:55-09:06" --lines "Why users churned" \
  --items-json '[{"text":"Safety concerns","at":"word:churn#1"},{"text":"No personalization","at":"word:personalization#1"},{"text":"No advanced guidance","at":"word:guidance#1"}]' \
  --what "the client's churn causes" --why "readable without sound"

add w10-03 --type list --at "word:recommendation#1" --dur 10.6 --source-ref "15:47-16:09" --lines "HPE won't tell users" \
  --items-json '[{"text":"Go deeper in the squat","at":"word:deeper#1"},{"text":"Keep hands wider","at":"word:wider#1"},{"text":"Any safety issue","at":"word:safety#1"}]' \
  --what "what the model doesn't do" --why "readable without sound"
add w10-03 --type quote --at "word:all#1" --dur 4.8 --source-ref "16:36" \
  --lines "all we get is" "coordinates for every frame" --accent "coordinates" --label "$A" --what "the raw output" --why "the payoff"

add w10-04 --type list --at "word:throwing#1" --dur 14.0 --source-ref "17:21-17:38" --lines "Every frame to an LLM?" \
  --items-json '[{"text":"Slow","at":"word:slow#1"},{"text":"Very expensive","at":"word:expensive#1"},{"text":"You pay for tokens","at":"word:pay#1"}]' \
  --what "why not an LLM" --why "the answer to the hook"

add w10-05 --type list --at "word:unfortunately#1" --dur 29.8 --source-ref "20:11-20:50" --lines "Choosing a pose model" \
  --items-json '[{"text":"YOLO Pose: paid license","at":"word:license#1"},{"text":"MediaPipe: free for commercial use","at":"word:commercial#2"},{"text":"Near real time on mobile CPU","at":"word:CPU#1"}]' \
  --what "model comparison" --why "readable without sound"

add w10-06 --type quote --at "word:jittering#1" --dur 6.0 --source-ref "27:29" \
  --lines "this jittering" "can be measured" --accent "measured" --label "$A" --what "the fix" --why "the turn from problem to solution"
add w10-06 --type quote --at "word:hey#1" --dur 5.6 --source-ref "27:39" \
  --lines "hey, something goes wrong," "please change your spot" --accent "change your spot" --label "$A" --what "the user warning" --why "the concrete feedback"

add w10-07 --type quote --at "word:angles#1" --dur 6.0 --source-ref "40:13" \
  --lines "angles and perspectives" "are much more important" --accent "angles" --label "$A" --what "the thesis" --why "the video's main thought"
add w10-07 --type quote --at "word:your#2" --dur 5.2 --source-ref "40:20" \
  --lines "your camera is low" "and pointed upwards" --accent "low" --label "$A" --what "the cause" --why "the example"

add w10-08 --type quote --at "word:still#1" --dur 4.2 --source-ref "47:16" \
  --lines "it still counted" "as a squat" --accent "still counted" --label "$A" --what "the bug" --why "the hook's payoff"
add w10-08 --type quote --at "word:identified#1" --dur 4.4 --source-ref "50:28" \
  --lines "were identified" "as other" --accent "other" --label "$A" --what "the fix" --why "the payoff"

add w10-09 --type stat --at "word:100#1" --dur 4.8 --source-ref "51:58" \
  --value-json '{"from":0,"to":100}' --lines "recommendations at once" --what "100 recommendations" --why "the key number"
add w10-09 --type quote --at "word:reps#1" --dur 5.0 --source-ref "51:37" \
  --lines "reps can be" "very quick" --accent "very quick" --label "$A" --what "the constraint" --why "why prioritizing matters"

add w10-10 --type list --at "word:Record#1" --dur 14.3 --source-ref "54:32-54:52" --lines "Before you scale" \
  --items-json '[{"text":"Record as many videos as possible","at":"word:Record#1"},{"text":"Replay workouts to tune models","at":"word:replay#1"},{"text":"Not just clicking through UIs","at":"word:clicking#1"}]' \
  --what "the testing approach" --why "readable without sound"
add w10-10 --type quote --at "word:application#1" --dur 4.6 --source-ref "54:00" \
  --lines "the application" "must be fast" --accent "fast" --label "$A" --what "rule 2" --why "the second point"
