# videoclaw

Mac-local workspace for agent-driven video production.

## Defaults on this machine

- Generation: Higgsfield subscription credits via CLI and MCP
- Graphs: Comfy workflow JSON under `graphs/` and `/Users/youwen/Projects/ComfyUI`
- In-silico motion graphics: Remotion in `remotion/`, with Remocn and Snapcn components
- Assembly: FFmpeg, Blender, OpenTimelineIO
- Finish: DaVinci Resolve Studio

Do not spend Higgsfield credits without an explicit user request. Always run `higgsfield generate cost` before `higgsfield generate create`.

## Setup

```bash
source /Users/youwen/Projects/videoclaw/env.sh
```

Manual auth still required:

```bash
higgsfield auth login
```

Resolve Studio needs Preferences > System > General > External scripting = Local.

Snapcn MCP needs a Pro key:

```bash
export SNAPCN_API_KEY=...
```

## Remotion

```bash
cd /Users/youwen/Projects/videoclaw/remotion
npx remotion studio
```

Starter compositions: `RemocnSoftBlurIn` and `SnapcnTextReveal`.

Add more components with:

```bash
npx shadcn@latest add @remocn/<name>
npx shadcn@latest add @snapcn/<name>
```

## Layout

- `bin/` agent wrappers
- `graphs/` Comfy workflow JSON specs
- `media/` source and generated assets
- `out/` renders and deliveries
- `remotion/` Remotion project with Remocn and Snapcn
- `.venv/` Python 3.11 with OpenTimelineIO
