import { OnGatewayConnection, OnGatewayDisconnect, SubscribeMessage, WebSocketGateway, WebSocketServer } from '@nestjs/websockets';
import { Server, Socket } from 'socket.io';
import { MessagesWsService } from './messages-ws.service';

@WebSocketGateway({ cors: true })
export class MessagesWsGateway implements OnGatewayConnection, OnGatewayDisconnect {
    
    @WebSocketServer() wss: Server;
    
    constructor(
        private readonly messagesWsService: MessagesWsService
    ) { }

    handleConnection(client: Socket) {
        this.messagesWsService.connectedClient(client);
    }

    handleDisconnect(client: Socket) {
        this.messagesWsService.disconnectedClient(client.id);
    }

    sendNotificationAllUsers(message: string) {
        this.wss.emit('notification', message);
    }

    //crear enviar notificacion a una cuenta especifica con el accountCompanyId
    async sendNotificationToUser(accountCompanyId: string, message: string) {
        const client = await this.messagesWsService.getClientByAccountCompanyId(accountCompanyId);
        if (client) {
            client.emit('notification', message);
        }
        // Si usas varias instancias, aquí deberías usar un pub/sub para reenviar el mensaje si el socket no está en esta instancia.
    }

    @SubscribeMessage('nombre_evento')
    handleNombreEvento(client: Socket, payload: any) {
        // Manejar el evento 'nombre_evento' aquí

        //emitir evento a todos los usuarios menos al que lo emitio
        // client.broadcast.emit('nombre_evento', payload);

        //emitir evento a todos
        //this.wss.emit('nombre_evento', payload);
    }

}
