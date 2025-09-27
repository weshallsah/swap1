import { createHash, createHmac } from 'crypto';

export function generateHash(data: string): string {
    return createHash('sha256').update(data).digest('hex');
}

export function verifyHash(data: string, hash: string): boolean {
    const computedHash = generateHash(data);
    return computedHash === hash;
}

export function generateHmac(key: string, data: string): string {
    return createHmac('sha256', key).update(data).digest('hex');
}

export function verifyHmac(key: string, data: string, hmac: string): boolean {
    const computedHmac = generateHmac(key, data);
    return computedHmac === hmac;
}