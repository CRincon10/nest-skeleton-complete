# Sistema de Logging - Tarexa Backend

## Descripción
Sistema de logging profesional implementado usando Winston y NestJS para proporcionar trazabilidad completa de la aplicación.

## Características del Logger

### 🚀 **Implementación**
- **Base**: Winston Logger con NestJS LoggerService
- **Scope**: Transient para contextos específicos por servicio
- **Formato**: JSON estructurado con timestamps y metadata
- **Niveles**: error, warn, info, debug, verbose

### 📁 **Archivos de Log**
```
logs/
├── combined.log      # Todos los logs (max 5 archivos x 5MB)
├── error.log         # Solo errores (max 5 archivos x 5MB)  
└── operations.log    # Operaciones de negocio (max 10 archivos x 5MB)
```

### 🖥️ **Salidas**
1. **Console**: Logs colorized para desarrollo
2. **Files**: Archivos rotables para producción
3. **Structured**: JSON format para análisis automatizado

## Métodos de Logging

### **Básicos**
```typescript
logger.log(message, context?, meta?)       // Info general
logger.error(message, trace?, context?, meta?)  // Errores
logger.warn(message, context?, meta?)      // Advertencias  
logger.debug(message, context?, meta?)     // Debug info
```

### **Especializados para Negocio**
```typescript
// Operaciones generales
logger.logOperation(operation, userId?, data?)

// Acciones de usuario
logger.logUserAction(action, userId, details?)

// Operaciones de archivos
logger.logFileOperation(operation, fileId?, userId?, details?)

// Operaciones de base de datos
logger.logDatabaseOperation(operation, table, recordId?, details?)

// Requests de API
logger.logApiRequest(method, url, userId?, ip?)
```

## Uso en Servicios

### **Implementación en Servicios**
```typescript
import { AppLogger } from 'src/common';

@Injectable()
export class UserService {
    private readonly logger = new AppLogger(UserService.name);

    async create(createUserDto: CreateUserDto) {
        this.logger.logOperation('CREATE_USER', createUserDto.email, { 
            userType: createUserDto.type 
        });
        
        // ... lógica del servicio
        
        this.logger.logDatabaseOperation('INSERT', 'users', newUser.id, {
            email: newUser.email
        });
    }
}
```

### **Logging de Errores**
```typescript
try {
    // ... operación
} catch (error) {
    this.logger.error(
        `Error en operación específica`, 
        error.stack, 
        'ServiceName', 
        { 
            contextData: 'valores importantes',
            userId: 'user-id'
        }
    );
    throw error;
}
```

## Ejemplos de Logs Generados

### **Log de Operación**
```json
{
  "timestamp": "2025-07-31 15:30:45",
  "level": "info",
  "message": "Operation: CREATE_USER",
  "context": "UserService",
  "operation": "CREATE_USER",
  "userId": "user@email.com",
  "data": { "userType": "cargoAssistant" },
  "service": "tarexa-backend"
}
```

### **Log de Error**
```json
{
  "timestamp": "2025-07-31 15:30:45",
  "level": "error", 
  "message": "Error uploading user image for user uuid-123",
  "context": "UserService",
  "trace": "Error: File too large\n    at...",
  "userId": "uuid-123",
  "fileName": "profile.jpg",
  "error": "File too large",
  "service": "tarexa-backend"
}
```

### **Log de Archivo**
```json
{
  "timestamp": "2025-07-31 15:30:45",
  "level": "info",
  "message": "File Operation: UPLOAD_USER_IMAGE", 
  "context": "UserService",
  "operation": "UPLOAD_USER_IMAGE",
  "userId": "uuid-123",
  "details": {
    "fileName": "profile.jpg",
    "size": 150000,
    "mimeType": "image/jpeg"
  },
  "service": "tarexa-backend"
}
```

## Servicios Actualizados

### ✅ **UserService**
- ✅ CREATE_USER operation logging
- ✅ User actions (UPDATE_USER, DELETE_USER, etc.)
- ✅ Image operations (UPLOAD_USER_IMAGE, DELETE_USER_IMAGE)
- ✅ Database operations with user context
- ✅ Error logging with full context

### ✅ **FilesService** 
- ✅ File upload operations
- ✅ ImageKit integration logging
- ✅ Database file operations
- ✅ File deletion tracking
- ✅ Error handling with context

## Variables de Entorno

```env
# Nivel de logging (error, warn, info, debug, verbose)
LOG_LEVEL=info

# En producción, recomendado:
LOG_LEVEL=warn
```

## Beneficios Implementados

### 🔍 **Trazabilidad Completa**
- Cada operación tiene un ID único
- Contexto de usuario en todas las operaciones
- Stack traces completos en errores

### 📊 **Análisis de Datos**
- Formato JSON para herramientas de análisis
- Metadata estructurada para queries
- Timestamps precisos

### 🔧 **Debugging Mejorado**
- Contexto específico por servicio
- Información detallada de errores
- Flujo de operaciones rastreable

### 🚀 **Performance**
- Archivos rotables para evitar crecimiento excesivo
- Niveles configurables para producción
- Minimal overhead en operaciones críticas

## Próximos Pasos

### **Servicios Pendientes**
- [ ] AuthService
- [ ] NotificationsService  
- [ ] PaymentsService
- [ ] PrismaService interceptors

### **Mejoras Futuras**
- [ ] Integración con ELK Stack (Elasticsearch, Logstash, Kibana)
- [ ] Alerts automáticos en errores críticos
- [ ] Dashboard de métricas en tiempo real
- [ ] Logging de performance/timing

## Patrón de Migración

Para migrar otros servicios:

1. **Import del Logger**:
```typescript
import { AppLogger } from 'src/common';
```

2. **Inicialización**:
```typescript
private readonly logger = new AppLogger(ServiceName.name);
```

3. **Reemplazar console.log**:
```typescript
// Antes
console.log('Something happened');

// Después  
this.logger.log('Something happened', 'ServiceName', { contextData });
```

4. **Reemplazar console.error**:
```typescript
// Antes
console.error('Error:', error);

// Después
this.logger.error('Descriptive error message', error.stack, 'ServiceName', { 
    contextData 
});
```

El sistema de logging está **completamente implementado y operativo** 🎉
