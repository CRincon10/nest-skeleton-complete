import admin from 'firebase-admin';
import { EnvConfiguration } from '../env.config';

const env = EnvConfiguration();

const serviceAccountConfig: admin.ServiceAccount = {
    type: env.firebaseType,
    projectId: env.firebaseProjectId,
    privateKeyId: env.firebasePrivateKeyId,
    privateKey: env.firebasePrivateKey?.replace(/\\n/g, '\n'),
    clientEmail: env.firebaseClientEmail,
    clientId: env.firebaseClientId,
    authUri: env.firebaseAuthUri,
    tokenUri: env.firebaseTokenUri,
    authProviderX509CertUrl: env.firebaseAuthProviderX509CertUrl,
    clientX509CertUrl: env.firebaseClientX509CertUrl,
    universeDomain: env.firebaseUniverseDomain,
} as admin.ServiceAccount;

// Inicializa la app de Firebase Admin
admin.initializeApp({
    credential: admin.credential.cert(serviceAccountConfig),
});

export default admin;
