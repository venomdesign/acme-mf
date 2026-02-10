node <<'EOF'
const fs = require('fs');

const file = 'angular.json';
const backup = `angular.json.bak.${Date.now()}`;
fs.copyFileSync(file, backup);

const j = JSON.parse(fs.readFileSync(file,'utf8'));

const PORTS = {
  'hub-shell': 4200,
  'mfe-orders': 4201,
  'mfe-profile': 4202,
  // if you have docs showcase as an Angular app, add it here:
  // 'docs': 4300,
};

function getArch(p){ return p.architect || p.targets; }

function ensureServePort(serve, port) {
  serve.options = serve.options || {};
  serve.options.port = port;
  serve.options.publicHost = `http://localhost:${port}`;

  // If configurations exist, ALSO set port there (Angular precedence varies)
  if (serve.configurations) {
    for (const key of Object.keys(serve.configurations)) {
      serve.configurations[key] = serve.configurations[key] || {};
      serve.configurations[key].port = port;
      serve.configurations[key].publicHost = `http://localhost:${port}`;
    }
  }
}

function ensureMainIfNeeded(build) {
  // Builders that REQUIRE "main"
  const needsMain =
    build.builder === 'ngx-build-plus:browser' ||
    build.builder === '@angular-devkit/build-angular:browser';

  if (!needsMain) return {changed:false, note:''};

  const opts = build.options || (build.options = {});
  if (opts.main) return {changed:false, note:''};

  // If app-builder style is present, convert browser -> main
  if (opts.browser) {
    opts.main = opts.browser;
    delete opts.browser;
    return {changed:true, note:'converted options.browser -> options.main'};
  }

  // If neither exists, we cannot guess safely; leave a clear marker
  return {changed:false, note:'⚠️ build needs options.main but none found (no options.browser either)'};
}

function normalizeProject(name, port) {
  const p = j.projects?.[name];
  if (!p) return {name, ok:false, msg:'project not found'};
  const arch = getArch(p);
  if (!arch) return {name, ok:false, msg:'no architect/targets'};
  const build = arch.build;
  const serve = arch.serve;
  if (!build) return {name, ok:false, msg:'no build target'};
  if (!serve) return {name, ok:false, msg:'no serve target'};

  const changes = [];

  // Always bake in ports (works for any dev-server builder)
  ensureServePort(serve, port);
  changes.push(`serve: set port=${port}`);

  // Fix the "main required" schema error if/when it applies
  const r = ensureMainIfNeeded(build);
  if (r.changed) changes.push(`build: ${r.note}`);
  else if (r.note) changes.push(r.note);

  return {name, ok:true, msg:changes.join(' | ')};
}

const results = [];
for (const [name, port] of Object.entries(PORTS)) {
  results.push(normalizeProject(name, port));
}

fs.writeFileSync(file, JSON.stringify(j, null, 2));
console.log(`✅ Patched ${file}`);
console.log(`🧾 Backup saved as ${backup}\n`);
for (const r of results) {
  console.log(`${r.ok ? '✅' : '❌'} ${r.name}: ${r.msg}`);
}
EOF
