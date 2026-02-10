node - <<'EOF'
const fs = require('fs');
const j = JSON.parse(fs.readFileSync('angular.json','utf8'));

function show(projectName){
  const p = j.projects?.[projectName];
  if (!p) { console.log(`❌ No project named ${projectName}`); return; }

  const arch = p.architect || p.targets; // Angular may use architect or targets
  if (!arch) { console.log(`❌ No architect/targets for ${projectName}`); return; }

  const serve = arch.serve;
  console.log(`\n===== ${projectName} serve =====`);
  console.dir(serve, { depth: 10 });
}

show('hub-shell');
show('mfe-orders');
show('mfe-profile');
EOF
