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
