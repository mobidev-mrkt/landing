#!/bin/bash
# Designed scenes for the w13b Shorts (Webinar 13, Ievgen and Helen), re-cut with the strongest line first (Shorts memo).
# Run from reels/ with WEBINAR_SHORTS_ENV=../.claude/skills/webinar-shorts/scripts/env.sh
# Scenes start after the hook's first 2.4 s and end before the closing question (last 2.6 s).
source "${WEBINAR_SHORTS_ENV:?set WEBINAR_SHORTS_ENV=<skill dir>/scripts/env.sh}"
VP="python3 $S/visual_plan.py"
add(){ id=$1; shift; (cd "$REELS" && $VP add edit/$id --kind scene --mode overlay --box 60,240,900,300 --source speech "$@") || echo "!! add failed: $id $*"; }
IEV="IEVGEN ZADOROZHNYI"; HEL="HELEN KHAILOVA-HORASH"

add w13b-01 --type stat --at "word:500#1" --offset -0.4 --dur 5.0 --source-ref "12:04-12:13" --value-json '{"from":100,"to":500}' --lines "lines of code from AI, instead of 100" --what "500 vs 100 lines" --why "the number behind the review bottleneck"
add w13b-01 --type quote --at "word:still#1" --offset -0.3 --dur 4.6 --source-ref "11:21-11:25" --lines "Your QA team can't handle" "all of that stuff" --accent "can't handle" --label "$IEV" --what "the QA bottleneck" --why "the problem in one line"

add w13b-02 --type quote --at "word:better#1" --offset -0.5 --dur 4.1 --source-ref "32:11-32:13" --lines "It's better to develop it" "from scratch" --accent "from scratch" --label "$IEV" --what "what clients fear to hear" --why "the fear the clip answers"
add w13b-02 --type list --at "word:reverse#1" --offset -0.3 --dur 17.0 --source-ref "32:58-33:27" --lines "Instead of a rewrite" --items-json '[{"text":"Reverse engineering with AI","at":"word:reverse#1"},{"text":"Readable docs and business logic","at":"word:readable#1"},{"text":"Sequence and UML diagrams","at":"word:sequence#1"}]' --what "what AI recovers" --why "the practical answer"

add w13b-03 --type list --at "word:relations#1" --offset -0.4 --dur 9.6 --source-ref "34:03-34:15" --lines "What to check" --items-json '[{"text":"Relations","at":"word:relations#1"},{"text":"Diagrams","at":"word:diagrams#1"},{"text":"Documentation","at":"word:documentation#1"},{"text":"Hallucinations","at":"word:hallucinations#1"}]' --what "what to validate" --why "a checklist"

add w13b-04 --type quote --at "word:cheap#2" --offset -0.6 --dur 4.4 --source-ref "36:20-36:25" --lines "They're cheap, free," "but your data will leak" --accent "data will leak" --label "$IEV" --what "the risk" --why "the punchline"
add w13b-04 --type list --at "word:security#1" --offset -0.4 --dur 7.7 --source-ref "35:47-36:00" --lines "Ask your vendor about" --items-json '[{"text":"Data security","at":"word:security#1"},{"text":"How they use AI","at":"word:using#1"}]' --what "two questions" --why "reusable checklist"

add w13b-05 --type quote --at "word:exactly#1" --offset -0.6 --dur 4.8 --source-ref "37:12-37:16" --lines "AI will do exactly" "what you ask it to do" --accent "exactly" --label "$IEV" --what "the core risk" --why "sets up the GitHub example"
add w13b-05 --type list --at "word:special#1" --offset -0.3 --dur 7.2 --source-ref "37:28-37:42" --lines "Never share with AI" --items-json '[{"text":"Company names","at":"word:company#1"},{"text":"Client names","at":"word:client#1"}]' --what "the vendor rules" --why "actionable"

add w13b-06 --type list --at "word:changes#1" --offset -0.4 --dur 17.3 --source-ref "41:09-41:34" --lines "What AI speed really needs" --items-json '[{"text":"Changes in your processes","at":"word:changes#1"},{"text":"Time and money","at":"word:time#1"},{"text":"Refactored legacy code","at":"word:refactored#1"},{"text":"AI on all SDLC stages","at":"word:Second#1"}]' --what "the expectations" --why "the four points"

add w13b-07 --type list --at "word:modern#1" --offset -0.6 --dur 9.2 --source-ref "16:28-16:42" --lines "Where AI is easy" --items-json '[{"text":"A modern, clean startup","at":"word:modern#1"},{"text":"First steps, even vibe coding","at":"word:try#1"}]' --what "the easy case" --why "the contrast to legacy"

add w13b-08 --type quote --at "word:never#1" --offset 0.7 --dur 5.6 --source-ref "42:22-42:30" --lines "You never know how much AI" "will cost you in the future" --accent "cost you" --label "$IEV" --what "the warning" --why "the line people remember"
add w13b-08 --type list --at "word:budgets#1" --offset -0.6 --dur 9.2 --source-ref "41:34-41:54" --lines "Budget for" --items-json '[{"text":"AI tools and tokens","at":"word:budgets#1"},{"text":"Refactoring the existing system","at":"word:refactoring#1"}]' --what "hidden costs" --why "readable without sound"

add w13b-09 --type list --at "word:business#1" --offset -0.4 --dur 7.3 --source-ref "07:05-07:19" --lines "AI in every SDLC stage" --items-json '[{"text":"Analysis and specs","at":"word:business#1"},{"text":"Design","at":"word:designing#1"},{"text":"Architecture","at":"word:architect#1"}]' --what "the stages" --why "the definition as a checklist"

add w13b-10 --type quote --at "word:AI#1" --offset -0.4 --dur 4.9 --source-ref "43:05-43:10" --lines "AI will bring you happiness." "Yeah, but at a cost." --accent "at a cost" --label "$HEL" --what "the honest line" --why "the clip's point"

# Brand Book 2026: problem / risk lines are drawn in Main Red (render.sh passes "risk" to the kit)
(cd "$REELS" && python3 - <<'PY'
import json
risk = {"w13b-01": "quote", "w13b-02": "quote", "w13b-04": "quote", "w13b-05": "quote", "w13b-08": "quote"}
for id, t in risk.items():
    p = f"edit/{id}/visual_plan.json"; d = json.load(open(p))
    for x in d["inserts"]:
        if x.get("type") == t: x["risk"] = True
    json.dump(d, open(p, "w"), indent=1, ensure_ascii=False)
PY
)
