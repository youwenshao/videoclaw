# Remotion project

Code-driven video workspace for the agentic pipeline. Remocn and Snapcn components are copied in as source.

## Commands

```console
npm i
npx remotion studio
npx remotion render RemocnSoftBlurIn ../out/remocn-soft-blur-in.mp4
```

## Components

```console
npx shadcn@latest add @remocn/soft-blur-in
npx shadcn@latest add @snapcn/text-reveal
```

Keep the `@/` alias in both `tsconfig.json` and `remotion.config.ts`. Snapcn components default to a light palette; pass `mode="dark"` on a dark frame.

Starter compositions: `RemocnSoftBlurIn`, `SnapcnTextReveal`.
