import React from 'react';
import {Composition, registerRoot} from 'remotion';
import {Demo} from './composition';

registerRoot(() => <Composition id="Demo" component={Demo} width={640} height={360} fps={24} durationInFrames={48} />);
