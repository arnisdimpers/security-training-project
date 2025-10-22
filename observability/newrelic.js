module.exports = {
  appName: 'Security Training Project',
  licenseKey: 'YOUR_NEW_RELIC_LICENSE_KEY',
  logging: {
    level: 'info',
  },
  distributed_tracing: {
    enabled: true,
  },
  attributes: {
    include: [
      'request.headers',
      'response.headers',
      'request.query',
      'request.body',
      'response.body',
    ],
  },
  error_collector: {
    enabled: true,
    ignore_status_codes: [404],
  },
  transaction_tracer: {
    enabled: true,
    record_sql: 'obfuscated',
  },
};