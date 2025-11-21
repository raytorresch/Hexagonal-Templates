const redis = require('../../infrastructure/redis/redis-client');

class HealthCheck {
  constructor() {
    this.startTime = new Date();
  }

  async getStatus() {
    const checks = {
      redis: await this.checkRedis(),
      memory: this.checkMemory(),
      uptime: this.checkUptime(),
      timestamp: new Date().toISOString()
    };

    const status = checks.redis && checks.memory ? 'healthy' : 'unhealthy';
    const details = {
      status,
      service: 'identification-service',
      version: process.env.npm_package_version || '1.0.0',
      checks
    };

    return details;
  }

  async checkRedis() {
    try {
      // Para desarrollo sin Redis real, simulamos conexión exitosa
      if (process.env.NODE_ENV === 'development' && !process.env.REDIS_URL) {
        return { status: 'ok', message: 'Mock Redis connection' };
      }
      
      await redis.ping();
      return { status: 'ok', message: 'Redis connected' };
    } catch (error) {
      return { 
        status: 'error', 
        message: 'Redis connection failed',
        error: error.message 
      };
    }
  }

  checkMemory() {
    const memoryUsage = process.memoryUsage();
    const memoryMB = memoryUsage.heapUsed / 1024 / 1024;
    const maxMemory = 500; // 500MB threshold
    
    return {
      status: memoryMB < maxMemory ? 'ok' : 'warning',
      usage: `${Math.round(memoryMB)}MB`,
      threshold: `${maxMemory}MB`
    };
  }

  checkUptime() {
    return {
      status: 'ok',
      uptime: `${Math.floor(process.uptime())}s`,
      startTime: this.startTime.toISOString()
    };
  }
}

module.exports = HealthCheck;