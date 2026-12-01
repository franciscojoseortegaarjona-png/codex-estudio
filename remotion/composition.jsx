import React from 'react';
import {AbsoluteFill, useCurrentFrame} from 'remotion';
import {TransitionSeries, linearTiming} from '@remotion/transitions';
import {fade} from '@remotion/transitions/fade';

function Scene({color, label}) {
  const frame = useCurrentFrame();
  return <AbsoluteFill style={{
    backgroundColor: color, color: 'white', alignItems: 'center',
    justifyContent: 'center', fontFamily: 'sans-serif', fontSize: 44,
  }}>
    <div style={{transform: `translateY(${12 - frame}px)`}}>{label}</div>
  </AbsoluteFill>;
}

export function Demo() {
  return <TransitionSeries>
    <TransitionSeries.Sequence durationInFrames={30}>
      <Scene color="#154a71" label="Animación local" />
    </TransitionSeries.Sequence>
    <TransitionSeries.Transition presentation={fade()} timing={linearTiming({durationInFrames: 12})} />
    <TransitionSeries.Sequence durationInFrames={30}>
      <Scene color="#582e62" label="Transición verificada" />
    </TransitionSeries.Sequence>
  </TransitionSeries>;
}
