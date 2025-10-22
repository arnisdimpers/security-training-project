module.exports = {
  dsn: "YOUR_SENTRY_DSN", // Replace with your actual Sentry DSN
  tracesSampleRate: 1.0, // Adjust this value in production
  environment: process.env.NODE_ENV || "development",
  release: "your-project-name@" + process.env.npm_package_version,
  integrations: [
    // Enable HTTP calls tracing
    new Sentry.Integrations.Http({ tracing: true }),
    // Other integrations can be added here
  ],
};