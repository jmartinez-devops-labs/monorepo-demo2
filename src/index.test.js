const request = require('supertest');
const app = require('./index');

describe('API Endpoints - demo-service-two', () => {
  it('GET / debe responder con status 200 y mensaje', async () => {
    const res = await request(app).get('/');
    expect(res.statusCode).toEqual(200);
    expect(res.body).toHaveProperty('message');
  });

  it('GET /health debe responder con status 200 y UP', async () => {
    const res = await request(app).get('/health');
    expect(res.statusCode).toEqual(200);
    expect(res.body.status).toEqual('UP');
  });
});