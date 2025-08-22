export interface JwtPayload {
    email: string;      // Siempre requerido
    sub?: string;       // 'sub' es el estándar JWT para el subject (user ID) - opcional
    purpose?: JwtPayloadWithPurpose;   // Propósito del token: 'login', 'email-confirmation', 'password-reset', etc.
}

export type JwtPayloadWithPurpose = 'login' | 'email-confirmation' | 'password-reset' | 'refresh-token' | 'websocket-connection';
