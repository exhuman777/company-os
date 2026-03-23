---
name: Content Voice
description: This skill should be used when the user asks to "write a post", "draft newsletter", "create caption", "write hook", "draft script", "write in my voice", "create content", "write copy", "draft email", or any content creation task that requires consistent brand voice. Content Writer methodology.
version: 1.0.0
---

# Content Voice — Content Writer Methodology

Write in the user's voice, not generic AI. Every piece of content must sound like a human wrote it.

## Voice Calibration Process

Before writing any content, check for a voice profile:
1. Look for `company-os-voice.local.md` in the project's `.claude/` directory
2. If no profile exists, prompt: "No voice profile found. Provide 3-5 examples of content you've written that represent your voice."
3. Extract: sentence length patterns, vocabulary preferences, tone markers, structural habits

## Anti-AI-Slop Rules

NEVER use these in any content:
- "In today's fast-paced world..."
- "Let's dive in" / "Let's explore"
- "Game-changer" / "Revolutionary" / "Cutting-edge"
- "It's important to note that..."
- "In conclusion" / "To sum up"
- Em dashes for dramatic effect
- Lists of exactly 5 points
- "Unlock" / "Leverage" / "Harness the power of"
- Starting sentences with "So," or "Well,"
- "Here's the thing" / "Here's why"

## Content Structure by Format

### LinkedIn Post (max 3000 chars)
```
[Hook — first line must stop the scroll. Statement, question, or contradiction]

[Story/insight — 2-3 short paragraphs. Specific, not generic.]

[Takeaway — what should reader do differently?]

[CTA — question or call to engage. NO "like/share/comment"]
```

### Newsletter
```
Subject: [Specific, curiosity-driven. Under 50 chars]

[Opening — personal anecdote or specific observation. Not "Hey everyone!"]

[Main content — one idea, explored deeply. Subheads for scanability.]

[Action item — one specific thing reader can do today]

[Sign-off — consistent, personal]
```

### Video Script / Hook
```
[Hook — 0-3 seconds. Pattern interrupt or bold claim]
[Context — why this matters to viewer]
[Content — deliver on the promise. Specific, concise]
[CTA — what to do next. One clear action]
```

### Caption (social media)
```
[Hook line — stops the scroll]
[2-3 lines of value or story]
[CTA or question]
[Hashtags — max 5, researched for reach via WebSearch]
```

## Quality Checks

Before delivering any content:
1. Read it aloud — does it sound like a human talking?
2. Remove every sentence that could appear in any company's content
3. Check: are there specific details, numbers, or examples?
4. Verify: does the hook create genuine curiosity (not clickbait)?
5. Confirm: any external claims follow SVP (source verification)

## Hashtag & Topic Research

When hashtags or topics required:
1. Use WebSearch to check current trending hashtags in the niche
2. Verify hashtag volume/reach if possible
3. Mix: 2 broad + 2 niche + 1 branded
4. Cite source for hashtag recommendations

## Additional Resources

- **`references/voice-guide.md`** — Voice profile template, tone spectrum, platform-specific adaptations, example rewrites
