export const sleep = (ms: number) => new Promise(res => setTimeout(res, ms));

// Week9 TODO: 实现 ring-buffer、节流/去抖、批处理合并等工具函数
export function notImplemented(tag: string): never {
  throw new Error(`[TODO] ${tag} not implemented`);
}
