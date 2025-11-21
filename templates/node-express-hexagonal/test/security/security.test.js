const request = require('supertest');
const app = require('../../src/app');

describe('Security Tests', () => {
  test('Should have security headers', async () => {
    const response = await request(app).get('/health');
    
    expect(response.headers['x-content-type-options']).toBe('nosniff');
    expect(response.headers['x-frame-options']).toBe('DENY');
    expect(response.headers['x-xss-protection']).toBe('1; mode=block');
  });

  test('Should rate limit excessive requests', async () => {
    const requests = Array(105).fill().map(() => 
      request(app).post('/api/sessions')
    );
    
    const responses = await Promise.all(requests);
    const blocked = responses.filter(r => r.status === 429);
    
    expect(blocked.length).toBeGreaterThan(0);
  });
});