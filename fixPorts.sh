node <<'EOF'
const fs = require('fs');

const angular = JSON.parse(fs.readFileSync('angular.json','utf8'));

const FIX = {
  'mfe-orders': 4201,
  'mfe-profile': 4202
};

for (const [name, port] of Object.entries(FIX)) {
  const p = angular.projects[name];
  if (!p) throw new Error(`Missing project: ${name}`);

  // Force MF dev server
  p.architect.serve = {
    builder: 'ngx-build-plus:dev-server',
    options: {
      buildTarget: `${name}:build`,
      port,
      publicHost: `http://localhost:${port}`,
      extraWebpackConfig: `projects/${name}/webpack.config.js`
    }
  };

  // Ensure build also uses ngx-build-plus
  p.architect.build.builder = 'ngx-build-plus:browser';
  p.architect.build.options.commonChunk = false;
  p.architect.build.options.extraWebpackConfig =
    `projects/${name}/webpack.config.js`;

  // Remove ALL Angular dev-server leftovers
  delete p.architect.serve.configurations;
  delete p.architect.serve.defaultConfiguration;
}

fs.writeFileSync('angular.json', JSON.stringify(angular, null, 2));
console.log('✅ MFEs fixed: ngx-build-plus + ports enforced');
EOF
