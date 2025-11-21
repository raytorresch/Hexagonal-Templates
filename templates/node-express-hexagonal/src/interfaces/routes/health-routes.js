const express = require('express');
const HealthCheck = require('../../core/health/health-check');

const router = express.Router();
const healthCheck = new HealthCheck();

// Health endpoint para Docker y orquestación
router.get('/health', async (req, res) => {
  try {
    const healthStatus = await healthCheck.getStatus();
    
    // Determinar código HTTP basado en estado
    const statusCode = healthStatus.status === 'healthy' ? 200 : 503;
    
    res.status(statusCode).json(healthStatus);
  } catch (error) {
    res.status(503).json({
      status: 'unhealthy',
      service: 'identification-service',
      error: error.message,
      timestamp: new Date().toISOString()
    });
  }
});

// Liveness probe - simple check
router.get('/health/live', (req, res) => {
  res.status(200).json({
    status: 'live',
    timestamp: new Date().toISOString()
  });
});

// Readiness probe - verifica dependencias
router.get('/health/ready', async (req, res) => {
  try {
    const healthStatus = await healthCheck.getStatus();
    const isReady = healthStatus.checks.redis.status === 'ok';
    
    res.status(isReady ? 200 : 503).json({
      status: isReady ? 'ready' : 'not_ready',
      checks: {
        redis: healthStatus.checks.redis
      },
      timestamp: new Date().toISOString()
    });
  } catch (error) {
    res.status(503).json({
      status: 'not_ready',
      error: error.message,
      timestamp: new Date().toISOString()
    });
  }
});

module.exports = router;