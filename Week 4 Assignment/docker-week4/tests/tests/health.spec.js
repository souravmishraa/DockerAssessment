const { test, expect } = require('@playwright/test');

test('basic health check', async ({ request }) => {
    const response = await request.get('http://api:3000/health');
    expect(response.ok()).toBeTruthy();
});

test('frontend loads', async ({ page }) => {
    await page.goto('http://web:80');
    await expect(page).toHaveTitle(/Hello|React/);
});
