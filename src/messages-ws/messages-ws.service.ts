import { Injectable } from '@nestjs/common';
import { JwtService } from '@nestjs/jwt';
import { UserType } from '@prisma/client';
import { Socket } from 'socket.io';
import { JwtPayload } from 'src/auth/interfaces';
import { PrismaService } from 'src/prisma/prisma.service';
import { UserEntity } from 'src/users/entities';

interface ConnectedClients {
    [id: string]: {
        socket: Socket;
        data: {
            user: UserEntity;
            masterCompanyAccountId: string;
            type: UserType;
            accountCompanyId?: string;
        };
    };
}

@Injectable()
export class MessagesWsService {

    private connectedClients: ConnectedClients = {};

    constructor(
        private readonly jwtService: JwtService,
        private readonly prismaService: PrismaService
    ) { }

    

    async connectedClient(client: Socket) {
        const token = client.handshake.headers['x-token'] as string;
        let payload: JwtPayload;

        try {
            payload = this.jwtService.verify(token);

            const user = await this.prismaService.users.findFirst({
                where: {
                    OR: [
                        { id: payload.sub },
                        { email: payload.email }
                    ]
                }
            });

            if (!user || (user && (!user.isActive || user.status === 'disabled' || user.status === 'suspended'))) {
                client.disconnect();
                return;
            };

            const userEntity = UserEntity.fromPrisma(user);
            this.checkUserConnection(userEntity);

            this.connectedClients[client.id] = {
                socket: client,
                data: {
                    user: userEntity,
                    masterCompanyAccountId: userEntity.masterCompanyAccountId,
                    type: userEntity.type,
                    accountCompanyId: userEntity.accountCompanyId,
                }
            };

        } catch (error) {
            client.disconnect();
            return;
        }
    }

    disconnectedClient(clientId: string) {
        delete this.connectedClients[clientId];
    }

    getClientByAccountCompanyId(accountCompanyId: string): Socket | undefined {
        return Object.values(this.connectedClients).find(client => client.data.accountCompanyId === accountCompanyId)?.socket;
    }

    private checkUserConnection(user: UserEntity) {
        for(const clientId of Object.keys(this.connectedClients)) {
            const userConnected = this.connectedClients[clientId];

            if(userConnected.data.user.id === user.id) {
                userConnected.socket.disconnect();
                break;
            }
        }
    }
}
           