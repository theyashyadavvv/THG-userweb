const https = require('https');

const url = 'https://admin.truehealglobal.com/api/v1/config';

const options = {
  headers: {
    'Origin': 'http://localhost:8081'
  }
};

console.log(`Checking ${url} with Origin: http://localhost:8081...`);

https.get(url, options, (res) => {
  console.log('StatusCode:', res.statusCode);
  console.log('Headers:', JSON.stringify(res.headers, null, 2));

  let data = '';
  res.on('data', (chunk) => {
    data += chunk;
  });

  res.on('end', () => {
    console.log('Body length:', data.length);
  });

}).on('error', (e) => {
  console.error('Error:', e);
});
