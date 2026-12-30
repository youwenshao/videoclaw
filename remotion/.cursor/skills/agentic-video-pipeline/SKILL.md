---
name: agentic-video-pipeline
description: Runs the Mac-local agent video pipeline with Higgsfield subscription credits, Comfy workflow JSON as the generation spec, Remotion with Remocn and Snapcn for in-silico motion graphics, FFmpeg/Blender/OpenTimelineIO assembly, and DaVinci Resolve Studio finishing. Use when generating, assembling, editing, grading, or delivering video on this Mac, or when the user mentions Higgsfield, Comfy graphs, Remotion, Remocn, Snapcn, Resolve, Blender, or FFmpeg.
---

# Agentic video pipeline

Use this skill for video production on this Mac. Source the environment first:

```bash
source /Users/youwen/Projects/videoclaw/env.sh
```

## Defaults

- Generation uses Higgsfield plan credits through the CLI or MCP.
- Comfy workflow JSON is the generation spec, stored in `/Users/youwen/Projects/videoclaw/graphs` or `/Users/youwen/Projects/ComfyUI`.
- In-silico motion graphics, titles, product UI scenes, and launch videos are built in Remotion at `/Users/youwen/Projects/videoclaw/remotion`.
- Do not download local image or video model weights onto this Mac.
- Do not bill Comfy Partner Nodes, Comfy Cloud, or the Higgsfield USD API unless the user explicitly asks.
- Do not spend credits unless the user asks to generate.

## Generation

1. Check credits: `higgsfield account` or Higgsfield MCP `balance`.
2. Discover models with `higgsfield model list` rather than guessing IDs.
3. Estimate first: `higgsfield generate cost ...`
4. Generate only after the user asks: `higgsfield generate create <model> ... --wait`
5. Download results into `/Users/youwen/Projects/videoclaw/media`.

CLI is the coding-agent path. MCP is the chat-side path. Both spend the same plan credits. CLI generations deduct credits even on Unlimited plans.

If `higgsfield account` reports that the session is missing, ask the user to run `higgsfield auth login`.

## Comfy graphs

Treat Comfy JSON as a workflow spec. Map generation nodes onto Higgsfield jobs, then continue with local assembly. Use `comfy workflow slots` and `comfy workflow validate` to inspect graphs. Do not launch local ComfyUI as the default renderer on this Mac.

## Remotion, Remocn, and Snapcn

Use Remotion for code-driven videos. Remotion skills cover the API. Remocn and Snapcn decide what goes on screen.

- Project: `/Users/youwen/Projects/videoclaw/remotion`
- Preview: `cd /Users/youwen/Projects/videoclaw/remotion && npx remotion studio`
- Add Remocn: `npx shadcn@latest add @remocn/<name>`
- Add Snapcn: `npx shadcn@latest add @snapcn/<name>`
- Remocn MCP: `https://remocn.dev/mcp` (`search_components`, `get_component`, `plan_video`, `preview_component`)
- Snapcn MCP needs `SNAPCN_API_KEY` from https://snapcn.dev/account. Until that key is set, use the Snapcn skill and `https://snapcn.dev/llms-components.txt`.

Keep `@/` aliases in both `tsconfig.json` and `remotion.config.ts`. Pass `mode="dark"` to Snapcn components on a dark frame. Remocn timings are written for 30 fps; at 60 fps, double Sequence and composition frame counts.

Render Remotion output into `/Users/youwen/Projects/videoclaw/out`, then finish in Resolve when the cut needs grading, mix, or delivery.

## Assembly and QC

- Probe media with `ffprobe` and `mediainfo`.
- Transcode, concat, loudness, and mux with `ffmpeg` from `ffmpeg-full`.
- Build or inspect timelines with `otioconvert` / `otiotool`.
- Headless Blender: `blender --background --python script.py`.

## Finish in Resolve Studio

Use the official ResolveMCP server. Resolve must be open, and Preferences > System > General > External scripting using must be Local.

Read-only check:

```bash
/Users/youwen/Projects/videoclaw/bin/resolve-status
```

Prefer ResolveMCP tools such as `get_resolve_status` and `run_script`. Inspect the installed scripting API before editing. Do not use `run_script_unsafe` for ordinary timeline work.

## Workspace

- Root: `/Users/youwen/Projects/videoclaw`
- Remotion project: `remotion/`
- Media in, renders out: `media/`, `out/`
- Python 3.11 venv: `.venv` with OpenTimelineIO
