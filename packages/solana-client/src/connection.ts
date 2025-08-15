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
