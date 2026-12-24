export default {
  defaultBrowser: "Google Chrome",
  handlers: [
    {
      match: ["*.okta.com/*", "*.oktapreview.com/*"],
      browser: { name: "Google Chrome", profile: "thefarmersdog.com" },
    },
  ],
};
