const {
  shareAll,
  withModuleFederationPlugin,
} = require("@angular-architects/module-federation/webpack");

module.exports = withModuleFederationPlugin({
  remotes: {
    "@acme/shared-ui": { singleton: true, strictVersion: true },
    mfeOrders: "http://localhost:4200/remoteEntry.js",
    mfeProfile: "http://localhost:4200/remoteEntry.js",
    docs: "http://localhost:4200/remoteEntry.js",
  },

  shared: {
    ...shareAll({
      singleton: true,
      strictVersion: true,
      requiredVersion: "auto",
    }),
  },
});
