// Original faceted illustrations. Coordinates use X towards the snout and Y upwards.
const sides = [-1, 1];
const subtract = (a, b) => a.map((value, i) => value - b[i]);
const cross = ([x,y,z], [u,v,w]) => [y*w-z*v, z*u-x*w, x*v-y*u];
const unit = v => v.map(n => n / Math.hypot(...v));

// Join elliptical cross-sections along a limb, horn, or body.
function form(mesh, stations, segments = 8) {
  const rings = stations.map(([x,y,z,radius,width], i) => {
    const before = stations[Math.max(0, i-1)];
    const after = stations[Math.min(stations.length-1, i+1)];
    const axis = unit(subtract(after.slice(0,3), before.slice(0,3)));
    const normal = unit(cross(Math.abs(axis[2]) < .9 ? [0,0,1] : [0,1,0], axis));
    const lateral = cross(axis, normal);
    return Array.from({length:segments}, (_, k) => {
      const angle = (k+.5)*2*Math.PI/segments;
      return [x,y,z].map((p,j) => p + radius*Math.cos(angle)*normal[j] + (width ?? radius)*Math.sin(angle)*lateral[j]);
    });
  });
  mesh.push(rings[0].slice().reverse(), rings.at(-1));
  for (let i=1; i<rings.length; i++) {
    rings[i].forEach((p,k) => {
      const next = (k+1)%segments;
      mesh.push([rings[i-1][k], rings[i-1][next], rings[i][next], p]);
    });
  }
}

function quadruped(mesh, boar) {
  form(mesh,[[-1.6,1.4,0,.38],[-1.13,1.52,0,.78,.59],[.12,1.6,0,boar ? .99 : .66,.67],[.92,1.68,0,.7,.55]]);
  form(mesh,[[.6,1.85,0,.52],[1.16,1.82,0,.66,.54],[1.62,1.57,0,.44,.39],[1.97,1.47,0,.25,.32]]);
  for (const sign of sides) {
    form(mesh,[[1.05,2.18,.33*sign,.32],[.95,2.74,.51*sign,.035]],5);
    for (const x of [-1.02,.64]) {
      form(mesh,[[x,1.45,.43*sign,.32],[x-.14,.77,.47*sign,.24],[x+.02,.21,.49*sign,.13],[x+.17,.12,.49*sign,.14]],6);
    }
    if (boar) form(mesh,[[1.55,1.31,sign*.32,.17],[1.8,1.44,sign*.52,.13],[1.91,1.78,sign*.55,.015]],6);
  }
  if (boar) {
    for (let i=0;i<5;i++) form(mesh,[[.65-i*.27,2.38-i*.045,0,.19],[.40-i*.27,2.82-i*.08,0,.015]],5);
  } else {
    form(mesh,[[-1.35,1.57,0,.21],[-2.03,1.68,-.1,.18],[-2.42,2.12,-.2,.13],[-2.65,2.24,-.08,.06]]);
  }
}

function scorpion(mesh) {
  form(mesh,[[-1.3,.66,0,.32],[-.6,.76,0,.51,.64],[.55,.77,0,.48,.75],[1.05,.65,0,.27,.51]]);
  form(mesh,[[-1.08,.72,0,.37],[-1.66,1.08,0,.33],[-1.95,1.76,0,.29],[-1.82,2.48,0,.26],[-1.28,2.78,0,.24],[-.86,2.56,0,.22],[-.68,2.11,0,.018]],7);
  for (const s of sides) {
    for (let i=0;i<4;i++) {
      const x = -.98 + i*.41;
      form(mesh,[[x,.7,s*.43,.125],[x-.28,.78,s*1.12,.10],[x-.42,.12,s*1.62,.028]],5);
    }
    form(mesh,[[.55,.74,s*.52,.2],[1.02,.67,s*1.08,.19],[1.5,.8,s*1.3,.34],[1.89,.86,s*1.37,.24],[2.22,.96,s*1.21,.025]],6);
    form(mesh,[[1.6,.8,s*1.22,.17],[1.9,.87,s*1.02,.14],[2.12,.93,s*.99,.025]],6);
  }
}

function kobold(mesh) {
  form(mesh,[[0,1.34,0,.42,.52],[0,1.85,0,.48,.6],[.03,2.48,0,.57,.9],[.08,2.73,0,.39,.57]]);
  form(mesh,[[-.28,2.94,0,.46,.46],[.17,3,0,.52,.49],[.55,2.87,0,.34,.4],[.83,2.81,0,.18,.28]]);
  for (const s of sides) {
    form(mesh,[[-.03,3.22,s*.32,.2],[-.27,3.66,s*.61,.02]],5);
    form(mesh,[[0,1.53,s*.35,.36],[.18,.82,s*.56,.28],[-.07,.3,s*.61,.2],[.37,.15,s*.66,.18]],6);
    form(mesh,[[.04,2.43,s*.67,.36],[-.08,1.91,s*1.09,.28],[.37,1.57,s*1.18,.21]],7);
  }
  form(mesh,[[.36,1.45,1.18,.11],[.46,2.02,1.18,.12]],6);
  form(mesh,[[.45,1.98,1.18,.23,.11],[.67,2.94,1.18,.24,.095],[.85,3.58,1.18,.015]],4);
  form(mesh,[[.4,1.4,-1.21,.3,.22],[.46,1.79,-1.23,.35,.48],[.4,2.18,-1.21,.26,.34]],7);
}
const builders = {boar: mesh => quadruped(mesh,true), prowler: mesh => quadruped(mesh,false), scorpion, kobold};
export function createMesh(kind) {
  if (!Object.hasOwn(builders,kind)) throw new Error('Unknown hologram illustration: '+kind);
  const mesh = [];
  builders[kind](mesh);
  return mesh;
}

export function project(mesh, degrees) {
  const angle = degrees*Math.PI/180;
  const c = Math.cos(angle), s = Math.sin(angle);
  const faces = mesh.map(face => {
    const points = face.map(([x,y,z]) => {
      const depth = x*s+z*c;
      return [x*c-z*s, y*.94-depth*.34, depth*.94+y*.34];
    });
    const normal = unit(cross(subtract(points[1],points[0]), subtract(points[2],points[0])));
    const light = Math.round(26+18*Math.abs(normal[1])+8*Math.abs(normal[0]));
    return {depth:points.reduce((sum,p)=>sum+p[2],0)/points.length,light,
      points:points.map(([x,y]) => (200+x*48).toFixed(1)+','+(202-y*48).toFixed(1)).join(' ')};
  });
  return faces.sort((a,b)=>a.depth-b.depth).map(face =>
    '<polygon points="'+face.points+'" fill="hsl(198 57% '+face.light+'%)"/>').join('');
}

if (typeof document !== 'undefined') {
  for (const viewer of document.querySelectorAll('[data-hologram]')) {
    const mesh = createMesh(viewer.dataset.hologram);
    const slider = viewer.querySelector('input');
    const surface = viewer.querySelector('[data-surface]');
    slider.addEventListener('input', () => { surface.innerHTML = project(mesh, Number(slider.value)); });
    viewer.querySelector('label').hidden = false;
  }
}
