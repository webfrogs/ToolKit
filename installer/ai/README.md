# dsh

systemd service file:
```
[Unit]
Description=DeepSeek Harness Web Service
After=network.target

[Service]
Type=simple
User=sw
WorkingDirectory=/home/sw
Environment=PATH=/home/sw/.nvm/versions/node/v26.14.0/bin:/usr/bin:/usr/local/bin
Environment=DSH_HOME=/home/sw/.dsh
ExecStart=/home/sw/.nvm/versions/node/v26.14.0/bin/npx @deepseek-ai/dsh@latest web --port 3080 --no-open --host 192.168.56.11
Restart=always
RestartSec=5

[Install]
WantedBy=multi-user.target
```

install pnpm
``` bash
npm install -g pnpm
```

pluin install:
``` bash
npx @deepseek-ai/dsh plugin --profile web add -w @xmanrui/dsh-im
```
