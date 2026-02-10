const {
  withModuleFederationPlugin,
} = require("@angular-architects/module-federation/webpack");

module.exports = withModuleFederationPlugin({
  name: "mfeProfile",
  exposes: {
    "./Routes": "./projects/mfe-profile/src/app/app.routes.ts",
  },
  shared: {
    "@acme/shared-ui": { singleton: true, strictVersion: true },
    "@angular/core": { singleton: true, strictVersion: true },
    "@angular/common": { singleton: true, strictVersion: true },
    "@angular/router": { singleton: true, strictVersion: true },
  },
});
