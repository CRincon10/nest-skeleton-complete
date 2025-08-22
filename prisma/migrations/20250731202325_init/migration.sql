-- CreateEnum
CREATE TYPE "public"."UserType" AS ENUM ('superAdmin', 'userAdmin', 'userAccount', 'cargoAssistant', 'driver');

-- CreateEnum
CREATE TYPE "public"."UserStatus" AS ENUM ('enabled', 'disabled', 'suspended');

-- CreateEnum
CREATE TYPE "public"."UserDocumentStatus" AS ENUM ('pending', 'accepted', 'rejected', 'changesRequired', 'expired');

-- CreateEnum
CREATE TYPE "public"."CargoServiceStatus" AS ENUM ('pending', 'scheduledLoading', 'rejected', 'cancelled', 'processing', 'active', 'expired', 'completed');

-- CreateEnum
CREATE TYPE "public"."OperationRequirementAssistantStatus" AS ENUM ('pending', 'accepted', 'rejected', 'cancelled', 'active', 'expired', 'completed');

-- CreateEnum
CREATE TYPE "public"."OperationalServiceStatus" AS ENUM ('pending', 'scheduledLoading', 'rejected', 'cancelled', 'completed');

-- CreateEnum
CREATE TYPE "public"."ServiceType" AS ENUM ('cargoAssistant', 'administrative', 'cleaningAndParking', 'cleaning', 'courier');

-- CreateEnum
CREATE TYPE "public"."PaymentStatus" AS ENUM ('pending', 'confirmed', 'rejected', 'overdue');

-- CreateEnum
CREATE TYPE "public"."PaymentType" AS ENUM ('payrollPayment', 'cargoServicePayment', 'invoiceServicePayment', 'bonusPayment', 'severancePayment', 'legalPremiumPayment');

-- CreateEnum
CREATE TYPE "public"."PaymentPeriod" AS ENUM ('daily', 'biweekly', 'monthly');

-- CreateEnum
CREATE TYPE "public"."AttendanceStatus" AS ENUM ('pending', 'confirmed', 'rejected');

-- CreateEnum
CREATE TYPE "public"."FileTypes" AS ENUM ('image', 'text', 'video', 'audio', 'other', 'videoLink');

-- CreateEnum
CREATE TYPE "public"."OrderServiceStatus" AS ENUM ('pending', 'paid', 'unpaid', 'partiallyPaid', 'cancelled', 'overdue', 'rejected');

-- CreateTable
CREATE TABLE "public"."AccountGeneralCompany" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "documentNumber" TEXT NOT NULL,
    "nit" TEXT NOT NULL,
    "address" TEXT,
    "city" JSONB,
    "state" JSONB,
    "phoneNumber" TEXT,
    "email" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3),
    "userOwnerId" TEXT,
    "userOwnerName" TEXT,

    CONSTRAINT "AccountGeneralCompany_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Users" (
    "id" TEXT NOT NULL,
    "fullName" TEXT NOT NULL,
    "isActive" BOOLEAN NOT NULL DEFAULT false,
    "documentIdentificationType" TEXT NOT NULL,
    "documentIdentificationNumber" TEXT NOT NULL,
    "type" "public"."UserType" NOT NULL DEFAULT 'cargoAssistant',
    "email" TEXT NOT NULL,
    "phoneNumber" TEXT NOT NULL,
    "password" TEXT,
    "address" TEXT,
    "city" JSONB,
    "state" JSONB,
    "permissions" TEXT[],
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3),
    "status" "public"."UserStatus" NOT NULL DEFAULT 'enabled',
    "firebaseTokenId" TEXT,
    "firebaseProviderName" TEXT,
    "emailValidated" BOOLEAN NOT NULL DEFAULT false,
    "companyAccountId" TEXT NOT NULL,
    "companyAccountName" TEXT NOT NULL,
    "companyId" TEXT,
    "companyName" TEXT,
    "userCreatorId" TEXT,

    CONSTRAINT "Users_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."UserDocumentsValidation" (
    "id" TEXT NOT NULL,
    "status" "public"."UserDocumentStatus" NOT NULL DEFAULT 'pending',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3),
    "idDocumentFrontImageValidated" BOOLEAN NOT NULL DEFAULT false,
    "idDocumentBackImageValidated" BOOLEAN NOT NULL DEFAULT false,
    "idBankCertificationValidated" BOOLEAN NOT NULL DEFAULT false,
    "validationRequiereChanges" BOOLEAN NOT NULL DEFAULT false,
    "changesRequired" TEXT,
    "companyAccountId" TEXT NOT NULL,
    "companyAccountName" TEXT NOT NULL,
    "userCreatorId" TEXT,
    "userCreatorName" TEXT,
    "userId" TEXT NOT NULL,

    CONSTRAINT "UserDocumentsValidation_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."OperationalServiceRequested" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "address" TEXT NOT NULL,
    "city" JSONB NOT NULL,
    "state" JSONB NOT NULL,
    "scheduleHour" TEXT NOT NULL,
    "scheduleDate" TIMESTAMP(3) NOT NULL,
    "operationalAssistantQty" INTEGER NOT NULL,
    "specialRequirements" TEXT,
    "companyAccountId" TEXT NOT NULL,
    "companyAccountName" TEXT NOT NULL,
    "userCreatorId" TEXT NOT NULL,
    "userCreatorName" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "companyName" TEXT NOT NULL,
    "internalAccountId" TEXT,
    "internalAccountName" TEXT,
    "contactName" TEXT NOT NULL,
    "contactPhone" TEXT NOT NULL,
    "vehiclePlate" TEXT,
    "driverName" TEXT,
    "driverDocumentNumber" TEXT,
    "driverPhoneNumber" TEXT,
    "supervisorName" TEXT,
    "supervisorDocumentNumber" TEXT,
    "supervisorPhoneNumber" TEXT,
    "status" "public"."OperationalServiceStatus" NOT NULL DEFAULT 'pending',
    "dateCreatedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "dateUpdatedAt" TIMESTAMP(3),
    "dateCancelledAt" TIMESTAMP(3),
    "dateAcceptedAt" TIMESTAMP(3),
    "dateScheduledAt" TIMESTAMP(3),
    "serviceType" "public"."ServiceType" NOT NULL DEFAULT 'cargoAssistant',

    CONSTRAINT "OperationalServiceRequested_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."OperationalServicesTeam" (
    "id" TEXT NOT NULL,
    "number" TEXT,
    "description" TEXT,
    "address" TEXT NOT NULL,
    "additionalAddressDescription" TEXT,
    "city" JSONB NOT NULL,
    "state" JSONB NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3),
    "specialRequirements" TEXT,
    "status" "public"."CargoServiceStatus" NOT NULL DEFAULT 'pending',
    "statusReason" TEXT,
    "acceptedTerms" BOOLEAN,
    "companyAccountId" TEXT NOT NULL,
    "companyAccountName" TEXT NOT NULL,
    "serviceType" "public"."ServiceType" NOT NULL DEFAULT 'cargoAssistant',
    "serviceAcceptedUserId" TEXT,
    "serviceAcceptedUserName" TEXT,
    "serviceAcceptedDate" TIMESTAMP(3),
    "serviceScheduledUserId" TEXT,
    "serviceScheduledUserName" TEXT,
    "serviceScheduledDate" TIMESTAMP(3),
    "serviceRejectedUserId" TEXT,
    "serviceRejectedUserName" TEXT,
    "serviceRejectedDate" TIMESTAMP(3),
    "serviceCancellationUserId" TEXT,
    "serviceCancellationUserName" TEXT,
    "serviceCancellationDate" TIMESTAMP(3),
    "serviceStartUserId" TEXT,
    "serviceStartUserName" TEXT,
    "serviceStartDate" TIMESTAMP(3),
    "serviceEndUserId" TEXT,
    "serviceEndUserName" TEXT,
    "serviceEndDate" TIMESTAMP(3),
    "shouldBePaid" BOOLEAN NOT NULL DEFAULT false,
    "shouldBeCharged" BOOLEAN NOT NULL DEFAULT false,
    "userOpenedId" TEXT,
    "userOpenedName" TEXT,
    "userCreatorId" TEXT,
    "userCreatorName" TEXT NOT NULL,
    "driverName" TEXT,
    "driverDocumentNumber" TEXT,
    "driverPhoneNumber" TEXT,
    "supervisorName" TEXT,
    "supervisorDocumentNumber" TEXT,
    "supervisorPhoneNumber" TEXT,
    "operationalRequestedId" TEXT NOT NULL,
    "companyId" TEXT,
    "companyName" TEXT,
    "internalAccountId" TEXT,

    CONSTRAINT "OperationalServicesTeam_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."CompletedOperationService" (
    "id" TEXT NOT NULL,
    "companyAccountId" TEXT NOT NULL,
    "companyAccountName" TEXT NOT NULL,
    "number" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "companyName" TEXT NOT NULL,
    "dateCompleteAt" TIMESTAMP(3) NOT NULL,
    "cityName" TEXT NOT NULL,
    "address" TEXT NOT NULL,
    "requester" TEXT NOT NULL,
    "vehiclePlate" TEXT,
    "warehouseService" TEXT,
    "day" TEXT NOT NULL,
    "cargoAssistantName" TEXT NOT NULL,
    "cargoAssistantId" TEXT NOT NULL,
    "observations" TEXT,
    "internalCompanyId" TEXT NOT NULL,
    "operationSummaryReportId" TEXT,

    CONSTRAINT "CompletedOperationService_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Companies" (
    "id" TEXT NOT NULL,
    "companyAccountId" TEXT NOT NULL,
    "companyAccountName" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "nit" TEXT NOT NULL,
    "address" TEXT,
    "city" JSONB,
    "state" JSONB,
    "phoneNumber" TEXT,
    "email" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3),
    "rate" DOUBLE PRECISION,
    "rateType" TEXT,
    "rateValue" DOUBLE PRECISION,
    "rateDescription" TEXT,

    CONSTRAINT "Companies_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."InternalCompanyAccounts" (
    "id" TEXT NOT NULL,
    "companyAccountName" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "documentNumber" TEXT NOT NULL,
    "companyAccountId" TEXT NOT NULL,
    "companyName" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,

    CONSTRAINT "InternalCompanyAccounts_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."OperationSummaryReport" (
    "id" TEXT NOT NULL,
    "companyAccountId" TEXT NOT NULL,
    "companyAccountName" TEXT NOT NULL,
    "dateStart" TIMESTAMP(3) NOT NULL,
    "dateEnd" TIMESTAMP(3) NOT NULL,
    "totalServices" INTEGER NOT NULL,
    "totalCompletedServices" INTEGER NOT NULL,
    "totalCancelledServices" INTEGER NOT NULL,
    "totalPendingServices" INTEGER NOT NULL,
    "totalActiveServices" INTEGER NOT NULL,
    "totalRejectedServices" INTEGER NOT NULL,
    "totalOverdueServices" INTEGER NOT NULL,
    "totalScheduledServices" INTEGER NOT NULL,
    "companyId" TEXT,
    "companyName" TEXT,

    CONSTRAINT "OperationSummaryReport_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."OrderService" (
    "id" TEXT NOT NULL,
    "companyAccountId" TEXT NOT NULL,
    "companyAccountName" TEXT NOT NULL,
    "orderNumber" TEXT,
    "orderDate" TIMESTAMP(3),
    "orderStatus" "public"."OrderServiceStatus" NOT NULL DEFAULT 'pending',
    "orderDescription" TEXT,
    "orderTotal" DOUBLE PRECISION,
    "orderTotalPaid" DOUBLE PRECISION,
    "orderTotalPending" DOUBLE PRECISION,
    "orderTotalOverdue" DOUBLE PRECISION,
    "orderTotalRejected" DOUBLE PRECISION,
    "companyId" TEXT,
    "operationSummaryReportId" TEXT,
    "userCreatorId" TEXT,
    "userCreatorName" TEXT,

    CONSTRAINT "OrderService_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."OperationRequirementAssistant" (
    "id" TEXT NOT NULL,
    "companyAccountId" TEXT NOT NULL,
    "companyAccountName" TEXT NOT NULL,
    "address" TEXT NOT NULL,
    "additionalAddressDescription" TEXT,
    "cityName" TEXT NOT NULL,
    "stateName" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3),
    "specialRequirements" TEXT,
    "scheduleHour" TEXT NOT NULL,
    "scheduleDate" TIMESTAMP(3) NOT NULL,
    "internalOperationName" TEXT,
    "driverName" TEXT,
    "driverPhoneNumber" TEXT,
    "driverDocumentNumber" TEXT,
    "supervisorName" TEXT,
    "supervisorPhoneNumber" TEXT,
    "supervisorDocumentNumber" TEXT,
    "vehiclePlate" TEXT,
    "dateStartService" TIMESTAMP(3),
    "dateEndService" TIMESTAMP(3),
    "dateCancelledAt" TIMESTAMP(3),
    "dateAcceptedAt" TIMESTAMP(3),
    "urlImageStartService" TEXT,
    "urlImageEndService" TEXT,
    "observations" TEXT,
    "status" "public"."OperationRequirementAssistantStatus" NOT NULL DEFAULT 'pending',
    "statusReason" TEXT,
    "assistantCrewLeader" BOOLEAN NOT NULL DEFAULT false,
    "attendanceStatus" "public"."AttendanceStatus" NOT NULL DEFAULT 'pending',
    "assistantId" TEXT NOT NULL,
    "assistantName" TEXT NOT NULL,

    CONSTRAINT "OperationRequirementAssistant_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."AssistantCompletedService" (
    "id" TEXT NOT NULL,
    "companyAccountId" TEXT NOT NULL,
    "companyAccountName" TEXT NOT NULL,
    "dateStart" TIMESTAMP(3) NOT NULL,
    "dateEnd" TIMESTAMP(3) NOT NULL,
    "observations" TEXT,
    "status" "public"."OperationRequirementAssistantStatus" NOT NULL DEFAULT 'pending',
    "assistantId" TEXT NOT NULL,
    "assistantName" TEXT NOT NULL,
    "operationRequirementId" TEXT,
    "cargoServiceId" TEXT,
    "payrollId" TEXT,
    "payrollName" TEXT,

    CONSTRAINT "AssistantCompletedService_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."PayrollServiceAssistant" (
    "id" TEXT NOT NULL,
    "companyAccountId" TEXT NOT NULL,
    "companyAccountName" TEXT NOT NULL,
    "dateStart" TIMESTAMP(3) NOT NULL,
    "dateEnd" TIMESTAMP(3) NOT NULL,
    "totalServices" INTEGER NOT NULL,
    "totalCompletedServices" INTEGER NOT NULL,
    "totalCancelledServices" INTEGER NOT NULL,
    "totalPendingServices" INTEGER NOT NULL,
    "totalActiveServices" INTEGER NOT NULL,
    "totalRejectedServices" INTEGER NOT NULL,
    "totalOverdueServices" INTEGER NOT NULL,
    "totalScheduledServices" INTEGER NOT NULL,
    "userCreatorId" TEXT,
    "userCreatorName" TEXT,

    CONSTRAINT "PayrollServiceAssistant_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Payments" (
    "id" TEXT NOT NULL,
    "companyAccountId" TEXT NOT NULL,
    "companyAccountName" TEXT NOT NULL,
    "number" TEXT,
    "amount" DOUBLE PRECISION NOT NULL,
    "dueDate" TIMESTAMP(3) NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3),
    "paidAt" TIMESTAMP(3),
    "rejectedAt" TIMESTAMP(3),
    "status" "public"."PaymentStatus" NOT NULL DEFAULT 'pending',
    "type" "public"."PaymentType" NOT NULL,
    "paymentPeriod" "public"."PaymentPeriod" NOT NULL,
    "userCreatorId" TEXT NOT NULL,
    "userCreatorName" TEXT NOT NULL,
    "companyId" TEXT,
    "companyName" TEXT,

    CONSTRAINT "Payments_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."PaymentsServiceAssistant" (
    "id" TEXT NOT NULL,
    "companyAccountId" TEXT NOT NULL,
    "companyAccountName" TEXT NOT NULL,
    "number" TEXT,
    "amount" DOUBLE PRECISION NOT NULL,
    "dueDate" TIMESTAMP(3) NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3),
    "paidAt" TIMESTAMP(3),
    "rejectedAt" TIMESTAMP(3),
    "status" "public"."PaymentStatus" NOT NULL DEFAULT 'pending',
    "type" "public"."PaymentType" NOT NULL,
    "paymentInstallments" INTEGER NOT NULL,
    "userCreatorId" TEXT NOT NULL,
    "userCreatorName" TEXT NOT NULL,
    "companyId" TEXT,
    "companyName" TEXT,
    "payrollServiceId" TEXT,

    CONSTRAINT "PaymentsServiceAssistant_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."CloudFiles" (
    "id" TEXT NOT NULL,
    "companyAccountId" TEXT NOT NULL,
    "companyAccountName" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "type" "public"."FileTypes" NOT NULL DEFAULT 'image',
    "url" TEXT NOT NULL,
    "fileExtension" TEXT NOT NULL,
    "size" DOUBLE PRECISION NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3),
    "index" INTEGER NOT NULL,
    "userImageId" TEXT,
    "idDocumentFrontImage" TEXT,
    "idDocumentBackImage" TEXT,
    "userIdBankCertificationImage" TEXT,
    "cargoServiceId" TEXT,
    "userCreatorId" TEXT,
    "userCreatorName" TEXT,
    "paymentId" TEXT,
    "paymentServiceAssistantId" TEXT,
    "orderServiceId" TEXT,

    CONSTRAINT "CloudFiles_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Notifications" (
    "id" TEXT NOT NULL,
    "notificationText" TEXT NOT NULL,
    "isViewed" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "companyAccountName" TEXT,
    "companyAccountId" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "companyId" TEXT,
    "internalAccountId" TEXT,

    CONSTRAINT "Notifications_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."_CargoServiceAssistants" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_CargoServiceAssistants_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateIndex
CREATE UNIQUE INDEX "AccountGeneralCompany_nit_key" ON "public"."AccountGeneralCompany"("nit");

-- CreateIndex
CREATE UNIQUE INDEX "AccountGeneralCompany_email_key" ON "public"."AccountGeneralCompany"("email");

-- CreateIndex
CREATE UNIQUE INDEX "Users_documentIdentificationNumber_key" ON "public"."Users"("documentIdentificationNumber");

-- CreateIndex
CREATE UNIQUE INDEX "Users_email_key" ON "public"."Users"("email");

-- CreateIndex
CREATE UNIQUE INDEX "Users_phoneNumber_key" ON "public"."Users"("phoneNumber");

-- CreateIndex
CREATE INDEX "Users_documentIdentificationNumber_email_phoneNumber_userCr_idx" ON "public"."Users"("documentIdentificationNumber", "email", "phoneNumber", "userCreatorId", "companyId");

-- CreateIndex
CREATE INDEX "UserDocumentsValidation_userId_userCreatorId_status_created_idx" ON "public"."UserDocumentsValidation"("userId", "userCreatorId", "status", "createdAt");

-- CreateIndex
CREATE INDEX "OperationalServiceRequested_companyAccountId_companyId_inte_idx" ON "public"."OperationalServiceRequested"("companyAccountId", "companyId", "internalAccountId", "status", "dateCreatedAt");

-- CreateIndex
CREATE INDEX "OperationalServicesTeam_userCreatorId_userOpenedId_operatio_idx" ON "public"."OperationalServicesTeam"("userCreatorId", "userOpenedId", "operationalRequestedId", "companyId", "internalAccountId");

-- CreateIndex
CREATE INDEX "CompletedOperationService_companyAccountId_companyId_intern_idx" ON "public"."CompletedOperationService"("companyAccountId", "companyId", "internalCompanyId", "cargoAssistantId", "dateCompleteAt");

-- CreateIndex
CREATE UNIQUE INDEX "Companies_nit_key" ON "public"."Companies"("nit");

-- CreateIndex
CREATE UNIQUE INDEX "Companies_email_key" ON "public"."Companies"("email");

-- CreateIndex
CREATE INDEX "Companies_companyAccountId_name_nit_email_phoneNumber_idx" ON "public"."Companies"("companyAccountId", "name", "nit", "email", "phoneNumber");

-- CreateIndex
CREATE INDEX "InternalCompanyAccounts_companyAccountId_name_documentNumbe_idx" ON "public"."InternalCompanyAccounts"("companyAccountId", "name", "documentNumber", "companyId");

-- CreateIndex
CREATE INDEX "OperationSummaryReport_companyAccountId_companyId_dateStart_idx" ON "public"."OperationSummaryReport"("companyAccountId", "companyId", "dateStart", "dateEnd");

-- CreateIndex
CREATE INDEX "OrderService_companyAccountId_companyId_orderNumber_orderSt_idx" ON "public"."OrderService"("companyAccountId", "companyId", "orderNumber", "orderStatus", "userCreatorId");

-- CreateIndex
CREATE INDEX "OperationRequirementAssistant_companyAccountId_assistantId__idx" ON "public"."OperationRequirementAssistant"("companyAccountId", "assistantId", "status", "dateStartService", "dateEndService");

-- CreateIndex
CREATE INDEX "AssistantCompletedService_companyAccountId_assistantId_stat_idx" ON "public"."AssistantCompletedService"("companyAccountId", "assistantId", "status", "dateStart", "dateEnd");

-- CreateIndex
CREATE INDEX "PayrollServiceAssistant_companyAccountId_userCreatorId_date_idx" ON "public"."PayrollServiceAssistant"("companyAccountId", "userCreatorId", "dateStart", "dateEnd");

-- CreateIndex
CREATE INDEX "Payments_userCreatorId_companyId_status_dueDate_createdAt_idx" ON "public"."Payments"("userCreatorId", "companyId", "status", "dueDate", "createdAt");

-- CreateIndex
CREATE INDEX "PaymentsServiceAssistant_userCreatorId_companyId_status_due_idx" ON "public"."PaymentsServiceAssistant"("userCreatorId", "companyId", "status", "dueDate", "createdAt");

-- CreateIndex
CREATE UNIQUE INDEX "CloudFiles_userImageId_key" ON "public"."CloudFiles"("userImageId");

-- CreateIndex
CREATE UNIQUE INDEX "CloudFiles_idDocumentFrontImage_key" ON "public"."CloudFiles"("idDocumentFrontImage");

-- CreateIndex
CREATE UNIQUE INDEX "CloudFiles_idDocumentBackImage_key" ON "public"."CloudFiles"("idDocumentBackImage");

-- CreateIndex
CREATE UNIQUE INDEX "CloudFiles_userIdBankCertificationImage_key" ON "public"."CloudFiles"("userIdBankCertificationImage");

-- CreateIndex
CREATE INDEX "CloudFiles_userCreatorId_paymentId_orderServiceId_cargoServ_idx" ON "public"."CloudFiles"("userCreatorId", "paymentId", "orderServiceId", "cargoServiceId", "companyAccountId", "type", "createdAt", "name");

-- CreateIndex
CREATE INDEX "_CargoServiceAssistants_B_index" ON "public"."_CargoServiceAssistants"("B");

-- AddForeignKey
ALTER TABLE "public"."Users" ADD CONSTRAINT "Users_companyAccountId_fkey" FOREIGN KEY ("companyAccountId") REFERENCES "public"."AccountGeneralCompany"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Users" ADD CONSTRAINT "Users_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "public"."Companies"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Users" ADD CONSTRAINT "Users_userCreatorId_fkey" FOREIGN KEY ("userCreatorId") REFERENCES "public"."Users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."UserDocumentsValidation" ADD CONSTRAINT "UserDocumentsValidation_companyAccountId_fkey" FOREIGN KEY ("companyAccountId") REFERENCES "public"."AccountGeneralCompany"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."UserDocumentsValidation" ADD CONSTRAINT "UserDocumentsValidation_userId_fkey" FOREIGN KEY ("userId") REFERENCES "public"."Users"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."OperationalServicesTeam" ADD CONSTRAINT "OperationalServicesTeam_operationalRequestedId_fkey" FOREIGN KEY ("operationalRequestedId") REFERENCES "public"."OperationalServiceRequested"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."OperationalServicesTeam" ADD CONSTRAINT "OperationalServicesTeam_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "public"."Companies"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."OperationalServicesTeam" ADD CONSTRAINT "OperationalServicesTeam_internalAccountId_fkey" FOREIGN KEY ("internalAccountId") REFERENCES "public"."InternalCompanyAccounts"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."CompletedOperationService" ADD CONSTRAINT "CompletedOperationService_internalCompanyId_fkey" FOREIGN KEY ("internalCompanyId") REFERENCES "public"."InternalCompanyAccounts"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."CompletedOperationService" ADD CONSTRAINT "CompletedOperationService_operationSummaryReportId_fkey" FOREIGN KEY ("operationSummaryReportId") REFERENCES "public"."OperationSummaryReport"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Companies" ADD CONSTRAINT "Companies_companyAccountId_fkey" FOREIGN KEY ("companyAccountId") REFERENCES "public"."AccountGeneralCompany"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."InternalCompanyAccounts" ADD CONSTRAINT "InternalCompanyAccounts_companyAccountId_fkey" FOREIGN KEY ("companyAccountId") REFERENCES "public"."AccountGeneralCompany"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."InternalCompanyAccounts" ADD CONSTRAINT "InternalCompanyAccounts_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "public"."Companies"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."OperationSummaryReport" ADD CONSTRAINT "OperationSummaryReport_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "public"."Companies"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."OrderService" ADD CONSTRAINT "OrderService_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "public"."Companies"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."OrderService" ADD CONSTRAINT "OrderService_operationSummaryReportId_fkey" FOREIGN KEY ("operationSummaryReportId") REFERENCES "public"."OperationSummaryReport"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."OperationRequirementAssistant" ADD CONSTRAINT "OperationRequirementAssistant_assistantId_fkey" FOREIGN KEY ("assistantId") REFERENCES "public"."Users"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."AssistantCompletedService" ADD CONSTRAINT "AssistantCompletedService_assistantId_fkey" FOREIGN KEY ("assistantId") REFERENCES "public"."Users"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."AssistantCompletedService" ADD CONSTRAINT "AssistantCompletedService_operationRequirementId_fkey" FOREIGN KEY ("operationRequirementId") REFERENCES "public"."OperationRequirementAssistant"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."AssistantCompletedService" ADD CONSTRAINT "AssistantCompletedService_cargoServiceId_fkey" FOREIGN KEY ("cargoServiceId") REFERENCES "public"."OperationalServicesTeam"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."AssistantCompletedService" ADD CONSTRAINT "AssistantCompletedService_payrollId_fkey" FOREIGN KEY ("payrollId") REFERENCES "public"."PayrollServiceAssistant"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Payments" ADD CONSTRAINT "Payments_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "public"."Companies"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."PaymentsServiceAssistant" ADD CONSTRAINT "PaymentsServiceAssistant_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "public"."Companies"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."PaymentsServiceAssistant" ADD CONSTRAINT "PaymentsServiceAssistant_payrollServiceId_fkey" FOREIGN KEY ("payrollServiceId") REFERENCES "public"."PayrollServiceAssistant"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."CloudFiles" ADD CONSTRAINT "CloudFiles_userImageId_fkey" FOREIGN KEY ("userImageId") REFERENCES "public"."Users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."CloudFiles" ADD CONSTRAINT "CloudFiles_idDocumentFrontImage_fkey" FOREIGN KEY ("idDocumentFrontImage") REFERENCES "public"."UserDocumentsValidation"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."CloudFiles" ADD CONSTRAINT "CloudFiles_idDocumentBackImage_fkey" FOREIGN KEY ("idDocumentBackImage") REFERENCES "public"."UserDocumentsValidation"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."CloudFiles" ADD CONSTRAINT "CloudFiles_userIdBankCertificationImage_fkey" FOREIGN KEY ("userIdBankCertificationImage") REFERENCES "public"."UserDocumentsValidation"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."CloudFiles" ADD CONSTRAINT "CloudFiles_cargoServiceId_fkey" FOREIGN KEY ("cargoServiceId") REFERENCES "public"."OperationalServicesTeam"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."CloudFiles" ADD CONSTRAINT "CloudFiles_paymentId_fkey" FOREIGN KEY ("paymentId") REFERENCES "public"."Payments"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."CloudFiles" ADD CONSTRAINT "CloudFiles_paymentServiceAssistantId_fkey" FOREIGN KEY ("paymentServiceAssistantId") REFERENCES "public"."PaymentsServiceAssistant"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."CloudFiles" ADD CONSTRAINT "CloudFiles_orderServiceId_fkey" FOREIGN KEY ("orderServiceId") REFERENCES "public"."OrderService"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Notifications" ADD CONSTRAINT "Notifications_companyAccountId_fkey" FOREIGN KEY ("companyAccountId") REFERENCES "public"."AccountGeneralCompany"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Notifications" ADD CONSTRAINT "Notifications_userId_fkey" FOREIGN KEY ("userId") REFERENCES "public"."Users"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Notifications" ADD CONSTRAINT "Notifications_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "public"."Companies"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Notifications" ADD CONSTRAINT "Notifications_internalAccountId_fkey" FOREIGN KEY ("internalAccountId") REFERENCES "public"."InternalCompanyAccounts"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."_CargoServiceAssistants" ADD CONSTRAINT "_CargoServiceAssistants_A_fkey" FOREIGN KEY ("A") REFERENCES "public"."OperationalServicesTeam"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."_CargoServiceAssistants" ADD CONSTRAINT "_CargoServiceAssistants_B_fkey" FOREIGN KEY ("B") REFERENCES "public"."Users"("id") ON DELETE CASCADE ON UPDATE CASCADE;
