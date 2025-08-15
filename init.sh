#!/usr/bin/env bash
set -euo pipefail

# Monorepo initializer for: Web (Vite+React+TS+Tailwind), Mobile (Expo/RN), packages (ui/solana-client/utils),
# GitHub Actions CI placeholders, scripts, and baseline configs.
# Usage:
#   1) Save as init.sh and run:  bash init.sh my-defi-platform
#   2) cd my-defi-platform && pnpm install
#   3) pnpm -r build && pnpm dev:web  (or) pnpm dev:mobile

REPO_NAME=${1:-my-defi-platform}
mkdir -p "$REPO_NAME"
cd "$REPO_NAME"

############################
# Root files
############################
cat > package.json << 'JSON'
{
  "name": "my-defi-platform",
  "private": true,
  "packageManager": "pnpm@9.6.0",
  "scripts": {
    "dev:web": "pnpm --filter @apps/web dev",
    "dev:mobile": "pnpm --filter @apps/mobile start",
    "build": "turbo build",
    "lint": "turbo lint",
    "test": "turbo test",
    "e2e:web": "turbo run e2e --filter @apps/web",
    "e2e:mobile": "turbo run e2e --filter @apps/mobile"
  },
  "devDependencies": {
    "turbo": "^2.0.6",
    "typescript": "^5.5.4",
    "eslint": "^9.8.0",
    "prettier": "^3.3.3"
  },
  "pnpm": {
    "overrides": {}
  },
  "workspaces": [
    "apps/*",
    "packages/*"
  ]
}
JSON

cat > turbo.json << 'JSON'
{
  "$schema": "https://turbo.build/schema.json",
  "pipeline": {
    "build": {
      "dependsOn": ["^build"],
      "outputs": ["dist/**", "build/**"]
    },
    "lint": {},
    "test": {
      "dependsOn": ["^build"]
    },
    "e2e": {
      "dependsOn": ["build"],
      "cache": false
    }
  }
}
JSON

cat > tsconfig.base.json << 'JSON'
{
  "compilerOptions": {
    "target": "ES2020",
    "module": "ESNext",
    "moduleResolution": "Bundler",
    "strict": true,
    "jsx": "react-jsx",
    "resolveJsonModule": true,
    "esModuleInterop": true,
    "forceConsistentCasingInFileNames": true,
    "skipLibCheck": true,
    "baseUrl": ".",
    "paths": {
      "@ui/*": ["packages/ui/src/*"],
      "@solana-client/*": ["packages/solana-client/src/*"],
      "@utils/*": ["packages/utils/src/*"]
    }
  }
}
JSON

mkdir -p scripts .github/workflows

cat > scripts/deploy.sh << 'SH'
#!/usr/bin/env bash
set -euo pipefail
# TODO: Week 16 — 实现 Docker 构建与 GH Actions 触发部署
# 占位：当前仅回显
echo "[deploy] TODO: implement Docker build & push, then deploy to your env"
SH
chmod +x scripts/deploy.sh

cat > scripts/seed-devnet.sh << 'SH'
#!/usr/bin/env bash
set -euo pipefail
# TODO: Week 6/12 — 向 Devnet 写入演示用账户/铸造/初始化等测试数据
echo "[seed] TODO: airdrop, create accounts, mint test tokens, etc."
SH
chmod +x scripts/seed-devnet.sh

cat > .github/workflows/ci.yml << 'YML'
name: CI
on:
  pull_request:
  push:
    branches: [ main ]
jobs:
  ci:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: pnpm/action-setup@v4
        with:
          version: 9.6.0
      - uses: actions/setup-node@v4
        with:
          node-version: 20
          cache: 'pnpm'
      - run: pnpm install --frozen-lockfile
      - run: pnpm lint
      - run: pnpm -r build
      - run: pnpm test --if-present
YML

cat > .github/workflows/e2e-web.yml << 'YML'
name: e2e-web
on:
  workflow_dispatch:
  pull_request:
    paths:
      - 'apps/web/**'
jobs:
  e2e:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: pnpm/action-setup@v4
        with:
          version: 9.6.0
      - uses: actions/setup-node@v4
        with:
          node-version: 20
          cache: 'pnpm'
      - run: pnpm install --frozen-lockfile
      - run: pnpm --filter @apps/web build
      # TODO Week14: 安装并运行 Playwright 测试，上传失败截图/视频为 artifact
      - run: echo "TODO: run Playwright tests"
YML

cat > .github/workflows/e2e-mobile.yml << 'YML'
name: e2e-mobile
on:
  workflow_dispatch:
  pull_request:
    paths:
      - 'apps/mobile/**'
jobs:
  e2e:
    runs-on: macos-latest
    steps:
      - uses: actions/checkout@v4
      - uses: pnpm/action-setup@v4
        with:
          version: 9.6.0
      - uses: actions/setup-node@v4
        with:
          node-version: 20
          cache: 'pnpm'
      - run: pnpm install --frozen-lockfile
      # TODO Week14: 配置 Detox + iOS Simulator 上跑 e2e，并保存 artifact
      - run: echo "TODO: run Detox tests on iOS simulator"
YML

############################
# apps/web (Vite + React + TS + Tailwind)
############################
mkdir -p apps/web
cat > apps/web/package.json << 'JSON'
{
  "name": "@apps/web",
  "version": "0.1.0",
  "private": true,
  "type": "module",
  "scripts": {
    "dev": "vite",
    "build": "tsc -b && vite build",
    "preview": "vite preview",
    "lint": "eslint .",
    "e2e": "echo 'TODO: Playwright'"
  },
  "dependencies": {
    "react": "^18.3.1",
    "react-dom": "^18.3.1",
    "@tanstack/react-query": "^5.51.3",
    "zustand": "^4.5.2"
  },
  "devDependencies": {
    "@types/react": "^18.3.3",
    "@types/react-dom": "^18.3.0",
    "@vitejs/plugin-react": "^4.3.1",
    "autoprefixer": "^10.4.19",
    "eslint": "^9.8.0",
    "postcss": "^8.4.41",
    "tailwindcss": "^3.4.10",
    "typescript": "^5.5.4",
    "vite": "^5.4.2"
  }
}
JSON

cat > apps/web/tsconfig.json << 'JSON'
{
  "extends": "../../tsconfig.base.json",
  "compilerOptions": {
    "outDir": "./dist",
    "types": ["vite/client"]
  },
  "include": ["src"]
}
JSON

mkdir -p apps/web/src
cat > apps/web/index.html << 'HTML'
<!doctype html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Web DApp</title>
  </head>
  <body>
    <div id="root"></div>
    <script type="module" src="/src/main.tsx"></script>
  </body>
</html>
HTML

cat > apps/web/postcss.config.js << 'JS'
export default {
  plugins: {
    tailwindcss: {},
    autoprefixer: {},
  },
};
JS

cat > apps/web/tailwind.config.js << 'JS'
/** @type {import('tailwindcss').Config} */
export default {
  content: ["./index.html", "./src/**/*.{ts,tsx}"],
  theme: { extend: {} },
  plugins: [],
};
JS

cat > apps/web/src/index.css << 'CSS'
@tailwind base;
@tailwind components;
@tailwind utilities;
CSS

cat > apps/web/src/main.tsx << 'TS'
import React from 'react';
import { createRoot } from 'react-dom/client';
import './index.css';
import { QueryClient, QueryClientProvider } from '@tanstack/react-query';
import App from './App';

const qc = new QueryClient();

createRoot(document.getElementById('root')!).render(
  <React.StrictMode>
    <QueryClientProvider client={qc}>
      <App />
    </QueryClientProvider>
  </React.StrictMode>
);
TS

cat > apps/web/src/App.tsx << 'TS'
import { useEffect, useState } from 'react';
import { Button } from '@ui';
import { getConnectionInfo } from '@solana-client/connection';

export default function App() {
  const [endpoint, setEndpoint] = useState('');

  useEffect(() => {
    setEndpoint(getConnectionInfo().endpoint);
  }, []);

  return (
    <div className="p-6 max-w-3xl mx-auto space-y-6">
      <h1 className="text-2xl font-bold">Solana DeFi Starter (Web)</h1>
      <p className="text-sm text-gray-600">Endpoint: {endpoint}</p>
      <div className="space-x-3">
        <Button onClick={() => alert('TODO: connect wallet')}>Connect Wallet</Button>
        <Button variant="secondary" onClick={() => alert('TODO: swap via Jupiter')}>Swap</Button>
      </div>
      <ul className="list-disc pl-6 text-sm">
        <li>TODO Week3: Wallet Adapter 集成</li>
        <li>TODO Week4: Jupiter SDK 路由与 Swap</li>
        <li>TODO Week5: 交易状态监听 (WS/RPC)</li>
        <li>TODO Week9-10: 实时订单簿、虚拟化渲染</li>
      </ul>
    </div>
  );
}
TS

cat > apps/web/vite.config.ts << 'TS'
import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';

export default defineConfig({
  plugins: [react()],
  server: { port: 5173 }
});
TS

############################
# apps/mobile (Expo + RN)
############################
mkdir -p apps/mobile
cat > apps/mobile/package.json << 'JSON'
{
  "name": "@apps/mobile",
  "version": "0.1.0",
  "private": true,
  "main": "index.js",
  "scripts": {
    "start": "expo start",
    "android": "expo run:android",
    "ios": "expo run:ios",
    "build": "echo build-mobile",
    "lint": "eslint .",
    "e2e": "echo 'TODO: Detox'"
  },
  "dependencies": {
    "expo": "~51.0.11",
    "expo-status-bar": "~1.12.1",
    "react": "18.3.1",
    "react-native": "0.74.3"
  },
  "devDependencies": {
    "@types/react": "^18.3.3",
    "@types/react-native": "^0.73.0",
    "typescript": "^5.5.4"
  }
}
JSON

cat > apps/mobile/app.json << 'JSON'
{
  "expo": {
    "name": "DeFi Mobile",
    "slug": "defi-mobile",
    "scheme": "defi-mobile",
    "version": "1.0.0",
    "orientation": "portrait",
    "sdkVersion": "51.0.0",
    "ios": { "supportsTablet": true },
    "android": { "adaptiveIcon": { "foregroundImage": "./assets/adaptive-icon.png", "backgroundColor": "#ffffff" } },
    "web": { "bundler": "metro" }
  }
}
JSON

mkdir -p apps/mobile/assets
cat > apps/mobile/App.tsx << 'TS'
import { StatusBar } from 'expo-status-bar';
import { StyleSheet, Text, View, Pressable } from 'react-native';
import { connectMobileWallet } from '@solana-client/mobile';

export default function App() {
  return (
    <View style={styles.container}>
      <Text style={styles.title}>Solana DeFi Starter (Mobile)</Text>
      <Pressable style={styles.btn} onPress={() => connectMobileWallet()}>
        <Text style={styles.btnText}>TODO: Connect Wallet (MWA)</Text>
      </Pressable>
      <StatusBar style="auto" />
    </View>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, alignItems: 'center', justifyContent: 'center', padding: 24 },
  title: { fontSize: 20, fontWeight: 'bold', marginBottom: 12 },
  btn: { paddingHorizontal: 16, paddingVertical: 10, borderRadius: 8, backgroundColor: '#111827' },
  btnText: { color: 'white' }
});
TS

############################
# packages/ui (shared UI components)
############################
mkdir -p packages/ui/src
cat > packages/ui/package.json << 'JSON'
{
  "name": "@ui",
  "version": "0.1.0",
  "private": true,
  "type": "module",
  "main": "dist/index.js",
  "types": "dist/index.d.ts",
  "scripts": {
    "build": "tsc -p tsconfig.json",
    "lint": "eslint ."
  },
  "dependencies": {
    "react": "^18.3.1"
  },
  "devDependencies": {
    "typescript": "^5.5.4",
    "@types/react": "^18.3.3"
  }
}
JSON

cat > packages/ui/tsconfig.json << 'JSON'
{
  "extends": "../../tsconfig.base.json",
  "compilerOptions": {
    "outDir": "dist",
    "declaration": true,
    "declarationMap": true
  },
  "include": ["src"]
}
JSON

cat > packages/ui/src/index.ts << 'TS'
export { Button } from './primitives/Button';
TS

mkdir -p packages/ui/src/primitives
cat > packages/ui/src/primitives/Button.tsx << 'TS'
import type { ButtonHTMLAttributes, PropsWithChildren } from 'react';

interface Props extends ButtonHTMLAttributes<HTMLButtonElement> {
  variant?: 'primary' | 'secondary';
}

export function Button({ variant = 'primary', children, ...rest }: PropsWithChildren<Props>) {
  const base = 'inline-flex items-center rounded-md px-3 py-2 text-sm font-medium focus:outline-none';
  const theme = variant === 'secondary'
    ? 'bg-gray-200 text-gray-900 hover:bg-gray-300'
    : 'bg-black text-white hover:bg-gray-800';
  return (
    <button className={`${base} ${theme}`} {...rest}>
      {children}
    </button>
  );
}
TS

############################
# packages/utils
############################
mkdir -p packages/utils/src
cat > packages/utils/package.json << 'JSON'
{
  "name": "@utils",
  "version": "0.1.0",
  "private": true,
  "type": "module",
  "main": "dist/index.js",
  "types": "dist/index.d.ts",
  "scripts": {
    "build": "tsc -p tsconfig.json",
    "lint": "eslint ."
  },
  "devDependencies": {
    "typescript": "^5.5.4"
  }
}
JSON

cat > packages/utils/tsconfig.json << 'JSON'
{
  "extends": "../../tsconfig.base.json",
  "compilerOptions": {
    "outDir": "dist",
    "declaration": true
  },
  "include": ["src"]
}
JSON

cat > packages/utils/src/index.ts << 'TS'
export const sleep = (ms: number) => new Promise(res => setTimeout(res, ms));

// Week9 TODO: 实现 ring-buffer、节流/去抖、批处理合并等工具函数
export function notImplemented(tag: string): never {
  throw new Error(`[TODO] ${tag} not implemented`);
}
TS

############################
# packages/solana-client (unified client for Web & Mobile)
############################
mkdir -p packages/solana-client/src
cat > packages/solana-client/package.json << 'JSON'
{
  "name": "@solana-client",
  "version": "0.1.0",
  "private": true,
  "type": "module",
  "main": "dist/index.js",
  "types": "dist/index.d.ts",
  "scripts": {
    "build": "tsc -p tsconfig.json",
    "lint": "eslint ."
  },
  "dependencies": {
    "@solana/web3.js": "^1.95.5"
  },
  "devDependencies": {
    "typescript": "^5.5.4"
  }
}
JSON

cat > packages/solana-client/tsconfig.json << 'JSON'
{
  "extends": "../../tsconfig.base.json",
  "compilerOptions": {
    "outDir": "dist",
    "declaration": true
  },
  "include": ["src"]
}
JSON

cat > packages/solana-client/src/index.ts << 'TS'
export * from './connection';
export * from './wallet-web';
export * from './mobile';
export * from './jupiter';
// Week5/9 TODO: subscriptions (WS), signature tracking, simulateTransaction helpers
TS

cat > packages/solana-client/src/connection.ts << 'TS'
import { Connection, clusterApiUrl } from '@solana/web3.js';

const DEFAULT_COMMITMENT: 'processed' | 'confirmed' | 'finalized' = 'confirmed';
const DEFAULT_ENDPOINT = clusterApiUrl('devnet');

let _connection: Connection | null = null;

export function getConnection() {
  if (!_connection) _connection = new Connection(DEFAULT_ENDPOINT, DEFAULT_COMMITMENT);
  return _connection;
}

export function getConnectionInfo() {
  return { endpoint: DEFAULT_ENDPOINT, commitment: DEFAULT_COMMITMENT };
}
TS

cat > packages/solana-client/src/wallet-web.ts << 'TS'
// Week3 TODO: 集成 @solana/wallet-adapter-react / -wallets，并暴露统一 API
export async function connectWebWallet() {
  console.warn('[TODO] connectWebWallet: integrate Wallet Adapter');
}

export async function sendWebTransaction() {
  console.warn('[TODO] sendWebTransaction: build & send tx via adapter');
}
TS

cat > packages/solana-client/src/mobile.ts << 'TS'
// Week11 TODO: 集成 Mobile Wallet Adapter (MWA) for RN/Expo
export function connectMobileWallet() {
  console.warn('[TODO] connectMobileWallet via MWA');
}
TS

cat > packages/solana-client/src/jupiter.ts << 'TS'
// Week4 TODO: 封装 Jupiter SDK 报价与路由、Swap 发起
export async function quoteAndSwap() {
  console.warn('[TODO] quoteAndSwap via Jupiter SDK');
}
TS

############################
# Root README (quickstart + Week roadmap)
############################
cat > README.md << 'MD'
# Solana DeFi Monorepo Starter (Turborepo)

> Web (Vite + React + TS + Tailwind) • Mobile (Expo/RN) • Packages (ui / solana-client / utils) • CI 占位

## 快速开始
```bash
pnpm i
pnpm -r build
pnpm dev:web       # 启动 Web
pnpm dev:mobile    # 启动 Expo
```

## 路线图（与周计划同步的 TODO）
- Week1: CLI/Devnet 基础
- Week2: Anchor 最小程序 + IDL
- Week3: Wallet Adapter（Web）
- Week4: Jupiter SDK Swap
- Week5: 交易生命周期监听（WS/RPC）
- Week6: Token Swap DApp 整合与上线
- Week7: DeFi 原理（AMM/LP/IL/预言机）
- Week8: 多合约指令批处理 + simulate
- Week9: 实时订阅、批处理与背压
- Week10: React Query + Zustand + 虚拟化
- Week11: Expo + MWA（移动端钱包）
- Week12: 仪表盘整合 + 性能报告
- Week13: Monorepo + 共享组件库
- Week14: CI/CD + E2E（Playwright/Detox）+ 安全
- Week15: Apollo/REST/WS + Subsquid 索引
- Week16: 永续合约 Demo + 一键部署

> 提示：每周在对应文件中的 `TODO` 标注处填充实现，PR 时附上演示与链上哈希。
MD

printf "\n✅ Monorepo initialized at: %s\n" "$(pwd)"
echo "Next steps:"
echo "  1) pnpm i"
echo "  2) pnpm -r build"
echo "  3) pnpm dev:web   # http://localhost:5173"
echo "  4) pnpm dev:mobile # Expo Developer Tools"
