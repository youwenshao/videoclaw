import { AbsoluteFill, Composition } from "remotion";
import { SoftBlurIn } from "@/components/remocn/soft-blur-in";
import { TextReveal } from "@/components/snap-cn/text-reveal";

const RemocnSoftBlurIn: React.FC = () => {
  return (
    <AbsoluteFill
      style={{
        backgroundColor: "#f5f5f4",
        alignItems: "center",
        justifyContent: "center",
      }}
    >
      <SoftBlurIn text="Remocn ready" />
    </AbsoluteFill>
  );
};

const SnapcnTextReveal: React.FC = () => {
  return (
    <AbsoluteFill style={{ backgroundColor: "#0a0a0a" }}>
      <TextReveal text="Snapcn ready" mode="dark" />
    </AbsoluteFill>
  );
};

export const MyComposition = () => {
  return (
    <>
      <Composition
        id="RemocnSoftBlurIn"
        component={RemocnSoftBlurIn}
        durationInFrames={90}
        fps={30}
        width={1280}
        height={720}
      />
      <Composition
        id="SnapcnTextReveal"
        component={SnapcnTextReveal}
        durationInFrames={90}
        fps={30}
        width={1280}
        height={720}
      />
    </>
  );
};
