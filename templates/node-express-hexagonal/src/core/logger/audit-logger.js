const winston = require('winston');
const { v4: uuidv4 } = require('uuid');

// Logger unificado para auditoría
class AuditLogger {
  constructor() {
    this.logger = winston.createLogger({
      level: 'info',
      format: winston.format.combine(
        winston.format.timestamp(),
        winston.format.json()
      ),
      transports: [
        new winston.transports.File({ 
          filename: 'logs/audit.log',
          format: winston.format.combine(
            winston.format.timestamp(),
            winston.format.json()
          )
        }),
        new winston.transports.Console({
          format: winston.format.simple()
        })
      ]
    });
  }

  logSecurityEvent(userId, action, resource, status, metadata = {}) {
    const auditEntry = {
      timestamp: new Date().toISOString(),
      service: 'identification-service',
      userId,
      action,
      resource,
      status,
      sessionId: metadata.sessionId,
      ip: metadata.ip,
      userAgent: metadata.userAgent,
      correlationId: metadata.correlationId || uuidv4()
    };

    this.logger.info('SECURITY_EVENT', auditEntry);
    
    // Enviar a servicio de auditoría (async)
    this.sendToAuditService(auditEntry);
  }

  async sendToAuditService(auditData) {
    // Implementación para enviar al audit-service
    try {
      // TODO: Integración con audit-service via HTTP
      console.log('Audit event:', auditData);
    } catch (error) {
      console.error('Failed to send audit event:', error);
    }
  }
}

module.exports = new AuditLogger();