# Comfy generation graphs

Store ComfyUI workflow JSON here. On this Mac, treat these files as generation specs.

Agents should:

1. Read or edit the graph
2. Map generation nodes to Higgsfield models
3. Estimate cost with `higgsfield generate cost`
4. Run `higgsfield generate create ... --wait` only after the user asks to generate
5. Save outputs into `../media/` and assemble with FFmpeg, Blender, or Resolve

Do not bill Comfy Partner Nodes or the Higgsfield USD API unless the user explicitly asks.
