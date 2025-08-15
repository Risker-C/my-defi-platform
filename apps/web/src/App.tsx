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
