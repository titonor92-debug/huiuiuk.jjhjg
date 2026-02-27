const http = require('http');
const https = require('https');
const url = require('url');

const target = process.argv[2];

// SQL инъекции
function sqli(url) {
    const payloads = ["'", "\"", " OR 1=1--"];
    payloads.forEach(p => {
        http.get(`${url}?id=${encodeURIComponent(p)}`, (res) => {
            let data = '';
            res.on('data', chunk => data += chunk);
            res.on('end', () => {
                if(data.includes('mysql')) {
                    console.log(`[+] SQLi: ${p}`);
                }
            });
        });
    });
}

// Брутфорс директорий
function dirb(url) {
    const dirs = ['admin', 'backup', 'config', 'uploads'];
    dirs.forEach(d => {
        http.get(`${url}/${d}`, (res) => {
            if(res.statusCode === 200) {
                console.log(`[+] Найдено: ${url}/${d}`);
            }
        });
    });
}

// Запуск
sqli(target);
dirb(target);