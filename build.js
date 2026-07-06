const fs = require('fs');
const key = process.env.OPENAI_API_KEY || '';
fs.writeFileSync('./config.js', `const OPENAI_CONFIG = { API_KEY: '${key}' };\n`);
console.log('config.js generated (key length:', key.length, ')');
