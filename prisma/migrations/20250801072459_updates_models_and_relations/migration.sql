/*
  Warnings:

  - You are about to drop the column `companyAccountId` on the `AssistantCompletedService` table. All the data in the column will be lost.
  - You are about to drop the column `companyAccountName` on the `AssistantCompletedService` table. All the data in the column will be lost.
  - You are about to alter the column `assistantName` on the `AssistantCompletedService` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(255)`.
  - You are about to alter the column `payrollName` on the `AssistantCompletedService` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(255)`.
  - You are about to drop the column `companyAccountId` on the `CloudFiles` table. All the data in the column will be lost.
  - You are about to drop the column `companyAccountName` on the `CloudFiles` table. All the data in the column will be lost.
  - You are about to drop the column `companyId` on the `CloudFiles` table. All the data in the column will be lost.
  - You are about to drop the column `companyName` on the `CloudFiles` table. All the data in the column will be lost.
  - You are about to drop the column `generalCompanyId` on the `CloudFiles` table. All the data in the column will be lost.
  - You are about to drop the column `generalCompanyName` on the `CloudFiles` table. All the data in the column will be lost.
  - You are about to alter the column `name` on the `CloudFiles` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(500)`.
  - You are about to alter the column `fileExtension` on the `CloudFiles` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(10)`.
  - You are about to alter the column `userCreatorName` on the `CloudFiles` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(255)`.
  - You are about to drop the column `companyAccountId` on the `CompletedOperationService` table. All the data in the column will be lost.
  - You are about to drop the column `companyAccountName` on the `CompletedOperationService` table. All the data in the column will be lost.
  - You are about to drop the column `companyId` on the `CompletedOperationService` table. All the data in the column will be lost.
  - You are about to drop the column `companyName` on the `CompletedOperationService` table. All the data in the column will be lost.
  - You are about to drop the column `generalCompanyId` on the `CompletedOperationService` table. All the data in the column will be lost.
  - You are about to drop the column `generalCompanyName` on the `CompletedOperationService` table. All the data in the column will be lost.
  - You are about to drop the column `internalCompanyId` on the `CompletedOperationService` table. All the data in the column will be lost.
  - You are about to alter the column `number` on the `CompletedOperationService` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(100)`.
  - You are about to alter the column `cityName` on the `CompletedOperationService` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(255)`.
  - You are about to alter the column `requester` on the `CompletedOperationService` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(255)`.
  - You are about to alter the column `vehiclePlate` on the `CompletedOperationService` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(20)`.
  - You are about to alter the column `warehouseService` on the `CompletedOperationService` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(255)`.
  - You are about to alter the column `day` on the `CompletedOperationService` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(50)`.
  - You are about to alter the column `cargoAssistantName` on the `CompletedOperationService` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(255)`.
  - You are about to drop the column `companyAccountId` on the `Notifications` table. All the data in the column will be lost.
  - You are about to drop the column `companyAccountName` on the `Notifications` table. All the data in the column will be lost.
  - You are about to drop the column `companyId` on the `Notifications` table. All the data in the column will be lost.
  - You are about to drop the column `companyAccountId` on the `OperationRequirementAssistant` table. All the data in the column will be lost.
  - You are about to drop the column `companyAccountName` on the `OperationRequirementAssistant` table. All the data in the column will be lost.
  - You are about to drop the column `companyId` on the `OperationRequirementAssistant` table. All the data in the column will be lost.
  - You are about to drop the column `companyName` on the `OperationRequirementAssistant` table. All the data in the column will be lost.
  - You are about to drop the column `generalCompanyId` on the `OperationRequirementAssistant` table. All the data in the column will be lost.
  - You are about to drop the column `generalCompanyName` on the `OperationRequirementAssistant` table. All the data in the column will be lost.
  - You are about to alter the column `cityName` on the `OperationRequirementAssistant` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(255)`.
  - You are about to alter the column `stateName` on the `OperationRequirementAssistant` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(255)`.
  - You are about to alter the column `scheduleHour` on the `OperationRequirementAssistant` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(20)`.
  - You are about to alter the column `internalOperationName` on the `OperationRequirementAssistant` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(255)`.
  - You are about to alter the column `driverName` on the `OperationRequirementAssistant` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(255)`.
  - You are about to alter the column `driverPhoneNumber` on the `OperationRequirementAssistant` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(20)`.
  - You are about to alter the column `driverDocumentNumber` on the `OperationRequirementAssistant` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(50)`.
  - You are about to alter the column `supervisorName` on the `OperationRequirementAssistant` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(255)`.
  - You are about to alter the column `supervisorPhoneNumber` on the `OperationRequirementAssistant` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(20)`.
  - You are about to alter the column `supervisorDocumentNumber` on the `OperationRequirementAssistant` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(50)`.
  - You are about to alter the column `vehiclePlate` on the `OperationRequirementAssistant` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(20)`.
  - You are about to alter the column `assistantName` on the `OperationRequirementAssistant` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(255)`.
  - You are about to drop the column `companyAccountId` on the `OperationSummaryReport` table. All the data in the column will be lost.
  - You are about to drop the column `companyAccountName` on the `OperationSummaryReport` table. All the data in the column will be lost.
  - You are about to drop the column `companyId` on the `OperationSummaryReport` table. All the data in the column will be lost.
  - You are about to drop the column `companyName` on the `OperationSummaryReport` table. All the data in the column will be lost.
  - You are about to drop the column `generalCompanyId` on the `OperationSummaryReport` table. All the data in the column will be lost.
  - You are about to drop the column `generalCompanyName` on the `OperationSummaryReport` table. All the data in the column will be lost.
  - You are about to drop the column `companyAccountId` on the `OperationalServiceRequested` table. All the data in the column will be lost.
  - You are about to drop the column `companyAccountName` on the `OperationalServiceRequested` table. All the data in the column will be lost.
  - You are about to drop the column `companyId` on the `OperationalServiceRequested` table. All the data in the column will be lost.
  - You are about to drop the column `companyName` on the `OperationalServiceRequested` table. All the data in the column will be lost.
  - You are about to drop the column `generalCompanyId` on the `OperationalServiceRequested` table. All the data in the column will be lost.
  - You are about to drop the column `generalCompanyName` on the `OperationalServiceRequested` table. All the data in the column will be lost.
  - You are about to alter the column `name` on the `OperationalServiceRequested` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(255)`.
  - You are about to alter the column `scheduleHour` on the `OperationalServiceRequested` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(20)`.
  - You are about to alter the column `userCreatorName` on the `OperationalServiceRequested` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(255)`.
  - You are about to alter the column `internalAccountName` on the `OperationalServiceRequested` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(255)`.
  - You are about to alter the column `contactName` on the `OperationalServiceRequested` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(255)`.
  - You are about to alter the column `contactPhone` on the `OperationalServiceRequested` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(20)`.
  - You are about to alter the column `vehiclePlate` on the `OperationalServiceRequested` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(20)`.
  - You are about to alter the column `driverName` on the `OperationalServiceRequested` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(255)`.
  - You are about to alter the column `driverDocumentNumber` on the `OperationalServiceRequested` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(50)`.
  - You are about to alter the column `driverPhoneNumber` on the `OperationalServiceRequested` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(20)`.
  - You are about to alter the column `supervisorName` on the `OperationalServiceRequested` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(255)`.
  - You are about to alter the column `supervisorDocumentNumber` on the `OperationalServiceRequested` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(50)`.
  - You are about to alter the column `supervisorPhoneNumber` on the `OperationalServiceRequested` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(20)`.
  - You are about to drop the column `companyAccountId` on the `OperationalServicesTeam` table. All the data in the column will be lost.
  - You are about to drop the column `companyAccountName` on the `OperationalServicesTeam` table. All the data in the column will be lost.
  - You are about to drop the column `companyId` on the `OperationalServicesTeam` table. All the data in the column will be lost.
  - You are about to drop the column `companyName` on the `OperationalServicesTeam` table. All the data in the column will be lost.
  - You are about to drop the column `generalCompanyId` on the `OperationalServicesTeam` table. All the data in the column will be lost.
  - You are about to drop the column `generalCompanyName` on the `OperationalServicesTeam` table. All the data in the column will be lost.
  - You are about to alter the column `number` on the `OperationalServicesTeam` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(100)`.
  - You are about to alter the column `serviceAcceptedUserName` on the `OperationalServicesTeam` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(255)`.
  - You are about to alter the column `serviceScheduledUserName` on the `OperationalServicesTeam` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(255)`.
  - You are about to alter the column `serviceRejectedUserName` on the `OperationalServicesTeam` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(255)`.
  - You are about to alter the column `serviceCancellationUserName` on the `OperationalServicesTeam` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(255)`.
  - You are about to alter the column `serviceStartUserName` on the `OperationalServicesTeam` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(255)`.
  - You are about to alter the column `serviceEndUserName` on the `OperationalServicesTeam` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(255)`.
  - You are about to alter the column `userOpenedName` on the `OperationalServicesTeam` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(255)`.
  - You are about to alter the column `userCreatorName` on the `OperationalServicesTeam` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(255)`.
  - You are about to alter the column `driverName` on the `OperationalServicesTeam` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(255)`.
  - You are about to alter the column `driverDocumentNumber` on the `OperationalServicesTeam` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(50)`.
  - You are about to alter the column `driverPhoneNumber` on the `OperationalServicesTeam` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(20)`.
  - You are about to alter the column `supervisorName` on the `OperationalServicesTeam` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(255)`.
  - You are about to alter the column `supervisorDocumentNumber` on the `OperationalServicesTeam` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(50)`.
  - You are about to alter the column `supervisorPhoneNumber` on the `OperationalServicesTeam` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(20)`.
  - You are about to drop the column `companyAccountId` on the `OrderService` table. All the data in the column will be lost.
  - You are about to drop the column `companyAccountName` on the `OrderService` table. All the data in the column will be lost.
  - You are about to drop the column `companyId` on the `OrderService` table. All the data in the column will be lost.
  - You are about to drop the column `generalCompanyId` on the `OrderService` table. All the data in the column will be lost.
  - You are about to drop the column `generalCompanyName` on the `OrderService` table. All the data in the column will be lost.
  - You are about to alter the column `orderNumber` on the `OrderService` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(100)`.
  - You are about to alter the column `userCreatorName` on the `OrderService` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(255)`.
  - You are about to drop the column `companyAccountId` on the `Payments` table. All the data in the column will be lost.
  - You are about to drop the column `companyAccountName` on the `Payments` table. All the data in the column will be lost.
  - You are about to drop the column `companyId` on the `Payments` table. All the data in the column will be lost.
  - You are about to drop the column `companyName` on the `Payments` table. All the data in the column will be lost.
  - You are about to drop the column `generalCompanyId` on the `Payments` table. All the data in the column will be lost.
  - You are about to drop the column `generalCompanyName` on the `Payments` table. All the data in the column will be lost.
  - You are about to alter the column `number` on the `Payments` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(100)`.
  - You are about to alter the column `userCreatorName` on the `Payments` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(255)`.
  - You are about to drop the column `companyAccountId` on the `PaymentsServiceAssistant` table. All the data in the column will be lost.
  - You are about to drop the column `companyAccountName` on the `PaymentsServiceAssistant` table. All the data in the column will be lost.
  - You are about to drop the column `companyId` on the `PaymentsServiceAssistant` table. All the data in the column will be lost.
  - You are about to drop the column `companyName` on the `PaymentsServiceAssistant` table. All the data in the column will be lost.
  - You are about to drop the column `generalCompanyId` on the `PaymentsServiceAssistant` table. All the data in the column will be lost.
  - You are about to drop the column `generalCompanyName` on the `PaymentsServiceAssistant` table. All the data in the column will be lost.
  - You are about to alter the column `number` on the `PaymentsServiceAssistant` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(100)`.
  - You are about to alter the column `userCreatorName` on the `PaymentsServiceAssistant` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(255)`.
  - You are about to drop the column `companyAccountId` on the `PayrollServiceAssistant` table. All the data in the column will be lost.
  - You are about to drop the column `companyAccountName` on the `PayrollServiceAssistant` table. All the data in the column will be lost.
  - You are about to alter the column `userCreatorName` on the `PayrollServiceAssistant` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(255)`.
  - You are about to drop the column `companyAccountId` on the `UserDocumentsValidation` table. All the data in the column will be lost.
  - You are about to drop the column `companyAccountName` on the `UserDocumentsValidation` table. All the data in the column will be lost.
  - You are about to alter the column `userCreatorName` on the `UserDocumentsValidation` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(255)`.
  - You are about to drop the column `companyAccountId` on the `Users` table. All the data in the column will be lost.
  - You are about to drop the column `companyAccountName` on the `Users` table. All the data in the column will be lost.
  - You are about to drop the column `companyId` on the `Users` table. All the data in the column will be lost.
  - You are about to drop the column `companyName` on the `Users` table. All the data in the column will be lost.
  - You are about to alter the column `fullName` on the `Users` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(255)`.
  - You are about to alter the column `documentIdentificationType` on the `Users` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(50)`.
  - You are about to alter the column `documentIdentificationNumber` on the `Users` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(50)`.
  - You are about to alter the column `email` on the `Users` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(320)`.
  - You are about to alter the column `phoneNumber` on the `Users` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(20)`.
  - You are about to alter the column `password` on the `Users` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(255)`.
  - You are about to alter the column `firebaseTokenId` on the `Users` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(255)`.
  - You are about to alter the column `firebaseProviderName` on the `Users` table. The data in that column could be lost. The data in that column will be cast from `Text` to `VarChar(100)`.
  - You are about to drop the `AccountGeneralCompany` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `Companies` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `InternalCompanyAccounts` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `_CargoServiceAssistants` table. If the table is not empty, all the data it contains will be lost.
  - A unique constraint covering the columns `[imageId]` on the table `Users` will be added. If there are existing duplicate values, this will fail.
  - Added the required column `accountCompanyId` to the `AssistantCompletedService` table without a default value. This is not possible if the table is not empty.
  - Added the required column `accountCompanyName` to the `AssistantCompletedService` table without a default value. This is not possible if the table is not empty.
  - Added the required column `masterCompanyAccountId` to the `AssistantCompletedService` table without a default value. This is not possible if the table is not empty.
  - Added the required column `masterCompanyAccountId` to the `CloudFiles` table without a default value. This is not possible if the table is not empty.
  - Added the required column `accountCompanyId` to the `CompletedOperationService` table without a default value. This is not possible if the table is not empty.
  - Added the required column `accountCompanyName` to the `CompletedOperationService` table without a default value. This is not possible if the table is not empty.
  - Added the required column `internalaccountCompanyId` to the `CompletedOperationService` table without a default value. This is not possible if the table is not empty.
  - Added the required column `masterCompanyAccountId` to the `CompletedOperationService` table without a default value. This is not possible if the table is not empty.
  - Added the required column `accountCompanyId` to the `Notifications` table without a default value. This is not possible if the table is not empty.
  - Added the required column `accountCompanyName` to the `Notifications` table without a default value. This is not possible if the table is not empty.
  - Added the required column `masterCompanyAccountId` to the `Notifications` table without a default value. This is not possible if the table is not empty.
  - Added the required column `accountCompanyId` to the `OperationRequirementAssistant` table without a default value. This is not possible if the table is not empty.
  - Added the required column `accountCompanyName` to the `OperationRequirementAssistant` table without a default value. This is not possible if the table is not empty.
  - Added the required column `masterCompanyAccountId` to the `OperationRequirementAssistant` table without a default value. This is not possible if the table is not empty.
  - Added the required column `accountCompanyId` to the `OperationSummaryReport` table without a default value. This is not possible if the table is not empty.
  - Added the required column `masterCompanyAccountId` to the `OperationSummaryReport` table without a default value. This is not possible if the table is not empty.
  - Added the required column `accountCompanyId` to the `OperationalServiceRequested` table without a default value. This is not possible if the table is not empty.
  - Added the required column `accountCompanyName` to the `OperationalServiceRequested` table without a default value. This is not possible if the table is not empty.
  - Added the required column `masterCompanyAccountId` to the `OperationalServiceRequested` table without a default value. This is not possible if the table is not empty.
  - Added the required column `accountCompanyId` to the `OperationalServicesTeam` table without a default value. This is not possible if the table is not empty.
  - Added the required column `accountCompanyName` to the `OperationalServicesTeam` table without a default value. This is not possible if the table is not empty.
  - Added the required column `masterCompanyAccountId` to the `OperationalServicesTeam` table without a default value. This is not possible if the table is not empty.
  - Added the required column `masterCompanyAccountId` to the `OrderService` table without a default value. This is not possible if the table is not empty.
  - Added the required column `accountCompanyId` to the `Payments` table without a default value. This is not possible if the table is not empty.
  - Added the required column `accountCompanyName` to the `Payments` table without a default value. This is not possible if the table is not empty.
  - Added the required column `masterCompanyAccountId` to the `Payments` table without a default value. This is not possible if the table is not empty.
  - Added the required column `accountCompanyId` to the `PaymentsServiceAssistant` table without a default value. This is not possible if the table is not empty.
  - Added the required column `accountCompanyName` to the `PaymentsServiceAssistant` table without a default value. This is not possible if the table is not empty.
  - Added the required column `masterCompanyAccountId` to the `PaymentsServiceAssistant` table without a default value. This is not possible if the table is not empty.
  - Added the required column `accountCompanyId` to the `PayrollServiceAssistant` table without a default value. This is not possible if the table is not empty.
  - Added the required column `accountCompanyName` to the `PayrollServiceAssistant` table without a default value. This is not possible if the table is not empty.
  - Added the required column `masterCompanyAccountId` to the `PayrollServiceAssistant` table without a default value. This is not possible if the table is not empty.
  - Added the required column `masterCompanyAccountId` to the `UserDocumentsValidation` table without a default value. This is not possible if the table is not empty.
  - Added the required column `masterCompanyAccountId` to the `Users` table without a default value. This is not possible if the table is not empty.

*/
-- DropForeignKey
ALTER TABLE "public"."AssistantCompletedService" DROP CONSTRAINT "AssistantCompletedService_assistantId_fkey";

-- DropForeignKey
ALTER TABLE "public"."CloudFiles" DROP CONSTRAINT "CloudFiles_companyId_fkey";

-- DropForeignKey
ALTER TABLE "public"."CloudFiles" DROP CONSTRAINT "CloudFiles_generalCompanyId_fkey";

-- DropForeignKey
ALTER TABLE "public"."CloudFiles" DROP CONSTRAINT "CloudFiles_userImageId_fkey";

-- DropForeignKey
ALTER TABLE "public"."Companies" DROP CONSTRAINT "Companies_companyAccountId_fkey";

-- DropForeignKey
ALTER TABLE "public"."CompletedOperationService" DROP CONSTRAINT "CompletedOperationService_companyId_fkey";

-- DropForeignKey
ALTER TABLE "public"."CompletedOperationService" DROP CONSTRAINT "CompletedOperationService_generalCompanyId_fkey";

-- DropForeignKey
ALTER TABLE "public"."CompletedOperationService" DROP CONSTRAINT "CompletedOperationService_internalCompanyId_fkey";

-- DropForeignKey
ALTER TABLE "public"."InternalCompanyAccounts" DROP CONSTRAINT "InternalCompanyAccounts_companyAccountId_fkey";

-- DropForeignKey
ALTER TABLE "public"."InternalCompanyAccounts" DROP CONSTRAINT "InternalCompanyAccounts_companyId_fkey";

-- DropForeignKey
ALTER TABLE "public"."Notifications" DROP CONSTRAINT "Notifications_companyAccountId_fkey";

-- DropForeignKey
ALTER TABLE "public"."Notifications" DROP CONSTRAINT "Notifications_companyId_fkey";

-- DropForeignKey
ALTER TABLE "public"."Notifications" DROP CONSTRAINT "Notifications_internalAccountId_fkey";

-- DropForeignKey
ALTER TABLE "public"."Notifications" DROP CONSTRAINT "Notifications_userId_fkey";

-- DropForeignKey
ALTER TABLE "public"."OperationRequirementAssistant" DROP CONSTRAINT "OperationRequirementAssistant_assistantId_fkey";

-- DropForeignKey
ALTER TABLE "public"."OperationRequirementAssistant" DROP CONSTRAINT "OperationRequirementAssistant_companyId_fkey";

-- DropForeignKey
ALTER TABLE "public"."OperationRequirementAssistant" DROP CONSTRAINT "OperationRequirementAssistant_generalCompanyId_fkey";

-- DropForeignKey
ALTER TABLE "public"."OperationSummaryReport" DROP CONSTRAINT "OperationSummaryReport_companyId_fkey";

-- DropForeignKey
ALTER TABLE "public"."OperationSummaryReport" DROP CONSTRAINT "OperationSummaryReport_generalCompanyId_fkey";

-- DropForeignKey
ALTER TABLE "public"."OperationalServiceRequested" DROP CONSTRAINT "OperationalServiceRequested_companyId_fkey";

-- DropForeignKey
ALTER TABLE "public"."OperationalServiceRequested" DROP CONSTRAINT "OperationalServiceRequested_generalCompanyId_fkey";

-- DropForeignKey
ALTER TABLE "public"."OperationalServicesTeam" DROP CONSTRAINT "OperationalServicesTeam_companyId_fkey";

-- DropForeignKey
ALTER TABLE "public"."OperationalServicesTeam" DROP CONSTRAINT "OperationalServicesTeam_generalCompanyId_fkey";

-- DropForeignKey
ALTER TABLE "public"."OperationalServicesTeam" DROP CONSTRAINT "OperationalServicesTeam_internalAccountId_fkey";

-- DropForeignKey
ALTER TABLE "public"."OperationalServicesTeam" DROP CONSTRAINT "OperationalServicesTeam_operationalRequestedId_fkey";

-- DropForeignKey
ALTER TABLE "public"."OrderService" DROP CONSTRAINT "OrderService_companyId_fkey";

-- DropForeignKey
ALTER TABLE "public"."OrderService" DROP CONSTRAINT "OrderService_generalCompanyId_fkey";

-- DropForeignKey
ALTER TABLE "public"."Payments" DROP CONSTRAINT "Payments_companyId_fkey";

-- DropForeignKey
ALTER TABLE "public"."Payments" DROP CONSTRAINT "Payments_generalCompanyId_fkey";

-- DropForeignKey
ALTER TABLE "public"."PaymentsServiceAssistant" DROP CONSTRAINT "PaymentsServiceAssistant_companyId_fkey";

-- DropForeignKey
ALTER TABLE "public"."PaymentsServiceAssistant" DROP CONSTRAINT "PaymentsServiceAssistant_generalCompanyId_fkey";

-- DropForeignKey
ALTER TABLE "public"."UserDocumentsValidation" DROP CONSTRAINT "UserDocumentsValidation_companyAccountId_fkey";

-- DropForeignKey
ALTER TABLE "public"."UserDocumentsValidation" DROP CONSTRAINT "UserDocumentsValidation_userId_fkey";

-- DropForeignKey
ALTER TABLE "public"."Users" DROP CONSTRAINT "Users_companyAccountId_fkey";

-- DropForeignKey
ALTER TABLE "public"."Users" DROP CONSTRAINT "Users_companyId_fkey";

-- DropForeignKey
ALTER TABLE "public"."_CargoServiceAssistants" DROP CONSTRAINT "_CargoServiceAssistants_A_fkey";

-- DropForeignKey
ALTER TABLE "public"."_CargoServiceAssistants" DROP CONSTRAINT "_CargoServiceAssistants_B_fkey";

-- DropIndex
DROP INDEX "public"."AssistantCompletedService_companyAccountId_assistantId_stat_idx";

-- DropIndex
DROP INDEX "public"."CloudFiles_userCreatorId_paymentId_orderServiceId_cargoServ_idx";

-- DropIndex
DROP INDEX "public"."CompletedOperationService_companyAccountId_companyId_intern_idx";

-- DropIndex
DROP INDEX "public"."OperationRequirementAssistant_companyAccountId_assistantId__idx";

-- DropIndex
DROP INDEX "public"."OperationSummaryReport_companyAccountId_companyId_dateStart_idx";

-- DropIndex
DROP INDEX "public"."OperationalServiceRequested_companyAccountId_companyId_inte_idx";

-- DropIndex
DROP INDEX "public"."OperationalServicesTeam_userCreatorId_userOpenedId_operatio_idx";

-- DropIndex
DROP INDEX "public"."OrderService_companyAccountId_companyId_orderNumber_orderSt_idx";

-- DropIndex
DROP INDEX "public"."Payments_userCreatorId_companyId_status_dueDate_createdAt_idx";

-- DropIndex
DROP INDEX "public"."PaymentsServiceAssistant_userCreatorId_companyId_status_due_idx";

-- DropIndex
DROP INDEX "public"."PayrollServiceAssistant_companyAccountId_userCreatorId_date_idx";

-- DropIndex
DROP INDEX "public"."UserDocumentsValidation_userId_userCreatorId_status_created_idx";

-- DropIndex
DROP INDEX "public"."Users_documentIdentificationNumber_email_phoneNumber_userCr_idx";

-- AlterTable
ALTER TABLE "public"."AssistantCompletedService" DROP COLUMN "companyAccountId",
DROP COLUMN "companyAccountName",
ADD COLUMN     "accountCompanyId" TEXT NOT NULL,
ADD COLUMN     "accountCompanyName" VARCHAR(255) NOT NULL,
ADD COLUMN     "masterCompanyAccountId" TEXT NOT NULL,
ADD COLUMN     "masterCompanyAccountName" VARCHAR(255),
ALTER COLUMN "assistantName" SET DATA TYPE VARCHAR(255),
ALTER COLUMN "payrollName" SET DATA TYPE VARCHAR(255);

-- AlterTable
ALTER TABLE "public"."CloudFiles" DROP COLUMN "companyAccountId",
DROP COLUMN "companyAccountName",
DROP COLUMN "companyId",
DROP COLUMN "companyName",
DROP COLUMN "generalCompanyId",
DROP COLUMN "generalCompanyName",
ADD COLUMN     "accountCompanyId" TEXT,
ADD COLUMN     "accountCompanyName" VARCHAR(255),
ADD COLUMN     "masterCompanyAccountId" TEXT NOT NULL,
ADD COLUMN     "masterCompanyAccountName" VARCHAR(255),
ALTER COLUMN "name" SET DATA TYPE VARCHAR(500),
ALTER COLUMN "fileExtension" SET DATA TYPE VARCHAR(10),
ALTER COLUMN "index" SET DEFAULT 0,
ALTER COLUMN "userCreatorName" SET DATA TYPE VARCHAR(255);

-- AlterTable
ALTER TABLE "public"."CompletedOperationService" DROP COLUMN "companyAccountId",
DROP COLUMN "companyAccountName",
DROP COLUMN "companyId",
DROP COLUMN "companyName",
DROP COLUMN "generalCompanyId",
DROP COLUMN "generalCompanyName",
DROP COLUMN "internalCompanyId",
ADD COLUMN     "accountCompanyId" TEXT NOT NULL,
ADD COLUMN     "accountCompanyName" VARCHAR(255) NOT NULL,
ADD COLUMN     "internalaccountCompanyId" TEXT NOT NULL,
ADD COLUMN     "masterCompanyAccountId" TEXT NOT NULL,
ADD COLUMN     "masterCompanyAccountName" VARCHAR(255),
ALTER COLUMN "number" SET DATA TYPE VARCHAR(100),
ALTER COLUMN "cityName" SET DATA TYPE VARCHAR(255),
ALTER COLUMN "requester" SET DATA TYPE VARCHAR(255),
ALTER COLUMN "vehiclePlate" SET DATA TYPE VARCHAR(20),
ALTER COLUMN "warehouseService" SET DATA TYPE VARCHAR(255),
ALTER COLUMN "day" SET DATA TYPE VARCHAR(50),
ALTER COLUMN "cargoAssistantName" SET DATA TYPE VARCHAR(255);

-- AlterTable
ALTER TABLE "public"."Notifications" DROP COLUMN "companyAccountId",
DROP COLUMN "companyAccountName",
DROP COLUMN "companyId",
ADD COLUMN     "accountCompanyId" TEXT NOT NULL,
ADD COLUMN     "accountCompanyName" VARCHAR(255) NOT NULL,
ADD COLUMN     "masterCompanyAccountId" TEXT NOT NULL,
ADD COLUMN     "masterCompanyAccountName" VARCHAR(255);

-- AlterTable
ALTER TABLE "public"."OperationRequirementAssistant" DROP COLUMN "companyAccountId",
DROP COLUMN "companyAccountName",
DROP COLUMN "companyId",
DROP COLUMN "companyName",
DROP COLUMN "generalCompanyId",
DROP COLUMN "generalCompanyName",
ADD COLUMN     "accountCompanyId" TEXT NOT NULL,
ADD COLUMN     "accountCompanyName" VARCHAR(255) NOT NULL,
ADD COLUMN     "masterCompanyAccountId" TEXT NOT NULL,
ADD COLUMN     "masterCompanyAccountName" VARCHAR(255),
ALTER COLUMN "cityName" SET DATA TYPE VARCHAR(255),
ALTER COLUMN "stateName" SET DATA TYPE VARCHAR(255),
ALTER COLUMN "scheduleHour" SET DATA TYPE VARCHAR(20),
ALTER COLUMN "internalOperationName" SET DATA TYPE VARCHAR(255),
ALTER COLUMN "driverName" SET DATA TYPE VARCHAR(255),
ALTER COLUMN "driverPhoneNumber" SET DATA TYPE VARCHAR(20),
ALTER COLUMN "driverDocumentNumber" SET DATA TYPE VARCHAR(50),
ALTER COLUMN "supervisorName" SET DATA TYPE VARCHAR(255),
ALTER COLUMN "supervisorPhoneNumber" SET DATA TYPE VARCHAR(20),
ALTER COLUMN "supervisorDocumentNumber" SET DATA TYPE VARCHAR(50),
ALTER COLUMN "vehiclePlate" SET DATA TYPE VARCHAR(20),
ALTER COLUMN "assistantName" SET DATA TYPE VARCHAR(255);

-- AlterTable
ALTER TABLE "public"."OperationSummaryReport" DROP COLUMN "companyAccountId",
DROP COLUMN "companyAccountName",
DROP COLUMN "companyId",
DROP COLUMN "companyName",
DROP COLUMN "generalCompanyId",
DROP COLUMN "generalCompanyName",
ADD COLUMN     "accountCompanyId" TEXT NOT NULL,
ADD COLUMN     "accountCompanyName" VARCHAR(255),
ADD COLUMN     "masterCompanyAccountId" TEXT NOT NULL,
ADD COLUMN     "masterCompanyAccountName" VARCHAR(255);

-- AlterTable
ALTER TABLE "public"."OperationalServiceRequested" DROP COLUMN "companyAccountId",
DROP COLUMN "companyAccountName",
DROP COLUMN "companyId",
DROP COLUMN "companyName",
DROP COLUMN "generalCompanyId",
DROP COLUMN "generalCompanyName",
ADD COLUMN     "accountCompanyId" TEXT NOT NULL,
ADD COLUMN     "accountCompanyName" VARCHAR(255) NOT NULL,
ADD COLUMN     "masterCompanyAccountId" TEXT NOT NULL,
ADD COLUMN     "masterCompanyAccountName" VARCHAR(255),
ALTER COLUMN "name" SET DATA TYPE VARCHAR(255),
ALTER COLUMN "scheduleHour" SET DATA TYPE VARCHAR(20),
ALTER COLUMN "userCreatorName" SET DATA TYPE VARCHAR(255),
ALTER COLUMN "internalAccountName" SET DATA TYPE VARCHAR(255),
ALTER COLUMN "contactName" SET DATA TYPE VARCHAR(255),
ALTER COLUMN "contactPhone" SET DATA TYPE VARCHAR(20),
ALTER COLUMN "vehiclePlate" SET DATA TYPE VARCHAR(20),
ALTER COLUMN "driverName" SET DATA TYPE VARCHAR(255),
ALTER COLUMN "driverDocumentNumber" SET DATA TYPE VARCHAR(50),
ALTER COLUMN "driverPhoneNumber" SET DATA TYPE VARCHAR(20),
ALTER COLUMN "supervisorName" SET DATA TYPE VARCHAR(255),
ALTER COLUMN "supervisorDocumentNumber" SET DATA TYPE VARCHAR(50),
ALTER COLUMN "supervisorPhoneNumber" SET DATA TYPE VARCHAR(20);

-- AlterTable
ALTER TABLE "public"."OperationalServicesTeam" DROP COLUMN "companyAccountId",
DROP COLUMN "companyAccountName",
DROP COLUMN "companyId",
DROP COLUMN "companyName",
DROP COLUMN "generalCompanyId",
DROP COLUMN "generalCompanyName",
ADD COLUMN     "accountCompanyId" TEXT NOT NULL,
ADD COLUMN     "accountCompanyName" VARCHAR(255) NOT NULL,
ADD COLUMN     "masterCompanyAccountId" TEXT NOT NULL,
ADD COLUMN     "masterCompanyAccountName" VARCHAR(255),
ALTER COLUMN "number" SET DATA TYPE VARCHAR(100),
ALTER COLUMN "serviceAcceptedUserName" SET DATA TYPE VARCHAR(255),
ALTER COLUMN "serviceScheduledUserName" SET DATA TYPE VARCHAR(255),
ALTER COLUMN "serviceRejectedUserName" SET DATA TYPE VARCHAR(255),
ALTER COLUMN "serviceCancellationUserName" SET DATA TYPE VARCHAR(255),
ALTER COLUMN "serviceStartUserName" SET DATA TYPE VARCHAR(255),
ALTER COLUMN "serviceEndUserName" SET DATA TYPE VARCHAR(255),
ALTER COLUMN "userOpenedName" SET DATA TYPE VARCHAR(255),
ALTER COLUMN "userCreatorName" SET DATA TYPE VARCHAR(255),
ALTER COLUMN "driverName" SET DATA TYPE VARCHAR(255),
ALTER COLUMN "driverDocumentNumber" SET DATA TYPE VARCHAR(50),
ALTER COLUMN "driverPhoneNumber" SET DATA TYPE VARCHAR(20),
ALTER COLUMN "supervisorName" SET DATA TYPE VARCHAR(255),
ALTER COLUMN "supervisorDocumentNumber" SET DATA TYPE VARCHAR(50),
ALTER COLUMN "supervisorPhoneNumber" SET DATA TYPE VARCHAR(20);

-- AlterTable
ALTER TABLE "public"."OrderService" DROP COLUMN "companyAccountId",
DROP COLUMN "companyAccountName",
DROP COLUMN "companyId",
DROP COLUMN "generalCompanyId",
DROP COLUMN "generalCompanyName",
ADD COLUMN     "accountCompanyId" TEXT,
ADD COLUMN     "accountCompanyName" VARCHAR(255),
ADD COLUMN     "masterCompanyAccountId" TEXT NOT NULL,
ADD COLUMN     "masterCompanyAccountName" VARCHAR(255),
ALTER COLUMN "orderNumber" SET DATA TYPE VARCHAR(100),
ALTER COLUMN "userCreatorName" SET DATA TYPE VARCHAR(255);

-- AlterTable
ALTER TABLE "public"."Payments" DROP COLUMN "companyAccountId",
DROP COLUMN "companyAccountName",
DROP COLUMN "companyId",
DROP COLUMN "companyName",
DROP COLUMN "generalCompanyId",
DROP COLUMN "generalCompanyName",
ADD COLUMN     "accountCompanyId" TEXT NOT NULL,
ADD COLUMN     "accountCompanyName" VARCHAR(255) NOT NULL,
ADD COLUMN     "masterCompanyAccountId" TEXT NOT NULL,
ADD COLUMN     "masterCompanyAccountName" VARCHAR(255),
ALTER COLUMN "number" SET DATA TYPE VARCHAR(100),
ALTER COLUMN "userCreatorName" SET DATA TYPE VARCHAR(255);

-- AlterTable
ALTER TABLE "public"."PaymentsServiceAssistant" DROP COLUMN "companyAccountId",
DROP COLUMN "companyAccountName",
DROP COLUMN "companyId",
DROP COLUMN "companyName",
DROP COLUMN "generalCompanyId",
DROP COLUMN "generalCompanyName",
ADD COLUMN     "accountCompanyId" TEXT NOT NULL,
ADD COLUMN     "accountCompanyName" VARCHAR(255) NOT NULL,
ADD COLUMN     "masterCompanyAccountId" TEXT NOT NULL,
ADD COLUMN     "masterCompanyAccountName" VARCHAR(255),
ALTER COLUMN "number" SET DATA TYPE VARCHAR(100),
ALTER COLUMN "userCreatorName" SET DATA TYPE VARCHAR(255);

-- AlterTable
ALTER TABLE "public"."PayrollServiceAssistant" DROP COLUMN "companyAccountId",
DROP COLUMN "companyAccountName",
ADD COLUMN     "accountCompanyId" TEXT NOT NULL,
ADD COLUMN     "accountCompanyName" VARCHAR(255) NOT NULL,
ADD COLUMN     "masterCompanyAccountId" TEXT NOT NULL,
ADD COLUMN     "masterCompanyAccountName" VARCHAR(255),
ALTER COLUMN "userCreatorName" SET DATA TYPE VARCHAR(255);

-- AlterTable
ALTER TABLE "public"."UserDocumentsValidation" DROP COLUMN "companyAccountId",
DROP COLUMN "companyAccountName",
ADD COLUMN     "masterCompanyAccountId" TEXT NOT NULL,
ADD COLUMN     "masterCompanyAccountName" VARCHAR(255),
ALTER COLUMN "userCreatorName" SET DATA TYPE VARCHAR(255);

-- AlterTable
ALTER TABLE "public"."Users" DROP COLUMN "companyAccountId",
DROP COLUMN "companyAccountName",
DROP COLUMN "companyId",
DROP COLUMN "companyName",
ADD COLUMN     "accountCompanyId" TEXT,
ADD COLUMN     "accountCompanyName" VARCHAR(255),
ADD COLUMN     "imageId" TEXT,
ADD COLUMN     "masterCompanyAccountId" TEXT NOT NULL,
ADD COLUMN     "masterCompanyAccountName" VARCHAR(255),
ADD COLUMN     "requiredDocumentsValidation" BOOLEAN NOT NULL DEFAULT true,
ALTER COLUMN "fullName" SET DATA TYPE VARCHAR(255),
ALTER COLUMN "documentIdentificationType" SET DATA TYPE VARCHAR(50),
ALTER COLUMN "documentIdentificationNumber" SET DATA TYPE VARCHAR(50),
ALTER COLUMN "email" SET DATA TYPE VARCHAR(320),
ALTER COLUMN "phoneNumber" SET DATA TYPE VARCHAR(20),
ALTER COLUMN "password" SET DATA TYPE VARCHAR(255),
ALTER COLUMN "firebaseTokenId" SET DATA TYPE VARCHAR(255),
ALTER COLUMN "firebaseProviderName" SET DATA TYPE VARCHAR(100);

-- DropTable
DROP TABLE "public"."AccountGeneralCompany";

-- DropTable
DROP TABLE "public"."Companies";

-- DropTable
DROP TABLE "public"."InternalCompanyAccounts";

-- DropTable
DROP TABLE "public"."_CargoServiceAssistants";

-- CreateTable
CREATE TABLE "public"."MasterCompanyAccount" (
    "id" TEXT NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "documentNumber" VARCHAR(50) NOT NULL,
    "nit" VARCHAR(20) NOT NULL,
    "address" TEXT,
    "city" JSONB,
    "state" JSONB,
    "phoneNumber" VARCHAR(20),
    "email" VARCHAR(320),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3),
    "userOwnerId" VARCHAR(255),
    "userOwnerName" VARCHAR(255),

    CONSTRAINT "MasterCompanyAccount_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."AccountCompanies" (
    "id" TEXT NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "nit" VARCHAR(20) NOT NULL,
    "address" TEXT,
    "city" JSONB,
    "state" JSONB,
    "phoneNumber" VARCHAR(20),
    "email" VARCHAR(320),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3),
    "rate" DOUBLE PRECISION,
    "rateType" VARCHAR(50),
    "rateValue" DOUBLE PRECISION,
    "rateDescription" TEXT,
    "masterCompanyAccountId" TEXT NOT NULL,
    "masterCompanyAccountName" VARCHAR(255),

    CONSTRAINT "AccountCompanies_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."InternalAccountCompanies" (
    "id" TEXT NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "documentNumber" VARCHAR(50) NOT NULL,
    "masterCompanyAccountId" TEXT NOT NULL,
    "masterCompanyAccountName" VARCHAR(255),
    "accountCompanyId" TEXT NOT NULL,
    "accountCompanyName" VARCHAR(255) NOT NULL,

    CONSTRAINT "InternalAccountCompanies_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."_ServiceAssistants" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ServiceAssistants_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateIndex
CREATE UNIQUE INDEX "MasterCompanyAccount_nit_key" ON "public"."MasterCompanyAccount"("nit");

-- CreateIndex
CREATE UNIQUE INDEX "MasterCompanyAccount_email_key" ON "public"."MasterCompanyAccount"("email");

-- CreateIndex
CREATE INDEX "MasterCompanyAccount_nit_idx" ON "public"."MasterCompanyAccount"("nit");

-- CreateIndex
CREATE INDEX "MasterCompanyAccount_email_idx" ON "public"."MasterCompanyAccount"("email");

-- CreateIndex
CREATE INDEX "MasterCompanyAccount_userOwnerId_idx" ON "public"."MasterCompanyAccount"("userOwnerId");

-- CreateIndex
CREATE INDEX "MasterCompanyAccount_createdAt_idx" ON "public"."MasterCompanyAccount"("createdAt");

-- CreateIndex
CREATE INDEX "MasterCompanyAccount_name_nit_idx" ON "public"."MasterCompanyAccount"("name", "nit");

-- CreateIndex
CREATE UNIQUE INDEX "AccountCompanies_nit_key" ON "public"."AccountCompanies"("nit");

-- CreateIndex
CREATE UNIQUE INDEX "AccountCompanies_email_key" ON "public"."AccountCompanies"("email");

-- CreateIndex
CREATE INDEX "AccountCompanies_masterCompanyAccountId_name_nit_email_phon_idx" ON "public"."AccountCompanies"("masterCompanyAccountId", "name", "nit", "email", "phoneNumber");

-- CreateIndex
CREATE INDEX "AccountCompanies_nit_idx" ON "public"."AccountCompanies"("nit");

-- CreateIndex
CREATE INDEX "AccountCompanies_masterCompanyAccountId_name_idx" ON "public"."AccountCompanies"("masterCompanyAccountId", "name");

-- CreateIndex
CREATE INDEX "InternalAccountCompanies_masterCompanyAccountId_name_docume_idx" ON "public"."InternalAccountCompanies"("masterCompanyAccountId", "name", "documentNumber", "accountCompanyId");

-- CreateIndex
CREATE INDEX "_ServiceAssistants_B_index" ON "public"."_ServiceAssistants"("B");

-- CreateIndex
CREATE INDEX "AssistantCompletedService_masterCompanyAccountId_assistantI_idx" ON "public"."AssistantCompletedService"("masterCompanyAccountId", "assistantId", "status", "dateStart", "dateEnd");

-- CreateIndex
CREATE INDEX "AssistantCompletedService_dateStart_dateEnd_idx" ON "public"."AssistantCompletedService"("dateStart", "dateEnd");

-- CreateIndex
CREATE INDEX "AssistantCompletedService_assistantId_dateStart_idx" ON "public"."AssistantCompletedService"("assistantId", "dateStart");

-- CreateIndex
CREATE INDEX "CloudFiles_userCreatorId_paymentId_orderServiceId_cargoServ_idx" ON "public"."CloudFiles"("userCreatorId", "paymentId", "orderServiceId", "cargoServiceId", "accountCompanyId", "masterCompanyAccountId", "type", "createdAt", "name");

-- CreateIndex
CREATE INDEX "CloudFiles_name_idx" ON "public"."CloudFiles"("name");

-- CreateIndex
CREATE INDEX "CloudFiles_type_createdAt_idx" ON "public"."CloudFiles"("type", "createdAt");

-- CreateIndex
CREATE INDEX "CloudFiles_userCreatorId_type_idx" ON "public"."CloudFiles"("userCreatorId", "type");

-- CreateIndex
CREATE INDEX "CloudFiles_userImageId_idx" ON "public"."CloudFiles"("userImageId");

-- CreateIndex
CREATE INDEX "CompletedOperationService_masterCompanyAccountId_accountCom_idx" ON "public"."CompletedOperationService"("masterCompanyAccountId", "accountCompanyId", "internalaccountCompanyId", "cargoAssistantId", "dateCompleteAt");

-- CreateIndex
CREATE INDEX "CompletedOperationService_dateCompleteAt_idx" ON "public"."CompletedOperationService"("dateCompleteAt");

-- CreateIndex
CREATE INDEX "CompletedOperationService_cargoAssistantId_dateCompleteAt_idx" ON "public"."CompletedOperationService"("cargoAssistantId", "dateCompleteAt");

-- CreateIndex
CREATE INDEX "Notifications_userId_isViewed_idx" ON "public"."Notifications"("userId", "isViewed");

-- CreateIndex
CREATE INDEX "Notifications_masterCompanyAccountId_createdAt_idx" ON "public"."Notifications"("masterCompanyAccountId", "createdAt");

-- CreateIndex
CREATE INDEX "Notifications_isViewed_createdAt_idx" ON "public"."Notifications"("isViewed", "createdAt");

-- CreateIndex
CREATE INDEX "OperationRequirementAssistant_masterCompanyAccountId_assist_idx" ON "public"."OperationRequirementAssistant"("masterCompanyAccountId", "assistantId", "status", "dateStartService", "dateEndService");

-- CreateIndex
CREATE INDEX "OperationRequirementAssistant_status_scheduleDate_idx" ON "public"."OperationRequirementAssistant"("status", "scheduleDate");

-- CreateIndex
CREATE INDEX "OperationRequirementAssistant_assistantId_status_idx" ON "public"."OperationRequirementAssistant"("assistantId", "status");

-- CreateIndex
CREATE INDEX "OperationSummaryReport_masterCompanyAccountId_accountCompan_idx" ON "public"."OperationSummaryReport"("masterCompanyAccountId", "accountCompanyId", "dateStart", "dateEnd");

-- CreateIndex
CREATE INDEX "OperationSummaryReport_dateStart_dateEnd_idx" ON "public"."OperationSummaryReport"("dateStart", "dateEnd");

-- CreateIndex
CREATE INDEX "OperationalServiceRequested_masterCompanyAccountId_accountC_idx" ON "public"."OperationalServiceRequested"("masterCompanyAccountId", "accountCompanyId", "internalAccountId", "dateCreatedAt");

-- CreateIndex
CREATE INDEX "OperationalServiceRequested_serviceType_status_idx" ON "public"."OperationalServiceRequested"("serviceType", "status");

-- CreateIndex
CREATE INDEX "OperationalServiceRequested_userCreatorId_status_dateCreate_idx" ON "public"."OperationalServiceRequested"("userCreatorId", "status", "dateCreatedAt");

-- CreateIndex
CREATE INDEX "OperationalServicesTeam_userCreatorId_userOpenedId_operatio_idx" ON "public"."OperationalServicesTeam"("userCreatorId", "userOpenedId", "operationalRequestedId", "accountCompanyId", "internalAccountId");

-- CreateIndex
CREATE INDEX "OperationalServicesTeam_masterCompanyAccountId_status_creat_idx" ON "public"."OperationalServicesTeam"("masterCompanyAccountId", "status", "createdAt");

-- CreateIndex
CREATE INDEX "OperationalServicesTeam_status_serviceType_idx" ON "public"."OperationalServicesTeam"("status", "serviceType");

-- CreateIndex
CREATE INDEX "OperationalServicesTeam_serviceStartDate_serviceEndDate_idx" ON "public"."OperationalServicesTeam"("serviceStartDate", "serviceEndDate");

-- CreateIndex
CREATE INDEX "OperationalServicesTeam_status_serviceStartDate_idx" ON "public"."OperationalServicesTeam"("status", "serviceStartDate");

-- CreateIndex
CREATE INDEX "OrderService_masterCompanyAccountId_accountCompanyId_orderN_idx" ON "public"."OrderService"("masterCompanyAccountId", "accountCompanyId", "orderNumber", "orderStatus", "userCreatorId");

-- CreateIndex
CREATE INDEX "OrderService_orderStatus_orderDate_idx" ON "public"."OrderService"("orderStatus", "orderDate");

-- CreateIndex
CREATE INDEX "OrderService_masterCompanyAccountId_orderStatus_idx" ON "public"."OrderService"("masterCompanyAccountId", "orderStatus");

-- CreateIndex
CREATE INDEX "Payments_userCreatorId_accountCompanyId_status_dueDate_crea_idx" ON "public"."Payments"("userCreatorId", "accountCompanyId", "status", "dueDate", "createdAt");

-- CreateIndex
CREATE INDEX "Payments_status_dueDate_idx" ON "public"."Payments"("status", "dueDate");

-- CreateIndex
CREATE INDEX "Payments_masterCompanyAccountId_status_idx" ON "public"."Payments"("masterCompanyAccountId", "status");

-- CreateIndex
CREATE INDEX "Payments_type_status_dueDate_idx" ON "public"."Payments"("type", "status", "dueDate");

-- CreateIndex
CREATE INDEX "PaymentsServiceAssistant_userCreatorId_accountCompanyId_sta_idx" ON "public"."PaymentsServiceAssistant"("userCreatorId", "accountCompanyId", "status", "dueDate", "createdAt");

-- CreateIndex
CREATE INDEX "PaymentsServiceAssistant_status_dueDate_idx" ON "public"."PaymentsServiceAssistant"("status", "dueDate");

-- CreateIndex
CREATE INDEX "PaymentsServiceAssistant_masterCompanyAccountId_status_idx" ON "public"."PaymentsServiceAssistant"("masterCompanyAccountId", "status");

-- CreateIndex
CREATE INDEX "PaymentsServiceAssistant_type_status_dueDate_idx" ON "public"."PaymentsServiceAssistant"("type", "status", "dueDate");

-- CreateIndex
CREATE INDEX "PayrollServiceAssistant_masterCompanyAccountId_userCreatorI_idx" ON "public"."PayrollServiceAssistant"("masterCompanyAccountId", "userCreatorId", "dateStart", "dateEnd");

-- CreateIndex
CREATE INDEX "PayrollServiceAssistant_dateStart_dateEnd_idx" ON "public"."PayrollServiceAssistant"("dateStart", "dateEnd");

-- CreateIndex
CREATE INDEX "UserDocumentsValidation_userId_userCreatorId_createdAt_idx" ON "public"."UserDocumentsValidation"("userId", "userCreatorId", "createdAt");

-- CreateIndex
CREATE INDEX "UserDocumentsValidation_masterCompanyAccountId_status_idx" ON "public"."UserDocumentsValidation"("masterCompanyAccountId", "status");

-- CreateIndex
CREATE INDEX "UserDocumentsValidation_status_validationRequiereChanges_idx" ON "public"."UserDocumentsValidation"("status", "validationRequiereChanges");

-- CreateIndex
CREATE UNIQUE INDEX "Users_imageId_key" ON "public"."Users"("imageId");

-- CreateIndex
CREATE INDEX "Users_documentIdentificationNumber_userCreatorId_accountCom_idx" ON "public"."Users"("documentIdentificationNumber", "userCreatorId", "accountCompanyId");

-- CreateIndex
CREATE INDEX "Users_isActive_type_idx" ON "public"."Users"("isActive", "type");

-- CreateIndex
CREATE INDEX "Users_email_isActive_idx" ON "public"."Users"("email", "isActive");

-- CreateIndex
CREATE INDEX "Users_phoneNumber_isActive_idx" ON "public"."Users"("phoneNumber", "isActive");

-- CreateIndex
CREATE INDEX "Users_masterCompanyAccountId_type_status_idx" ON "public"."Users"("masterCompanyAccountId", "type", "status");

-- CreateIndex
CREATE INDEX "Users_imageId_idx" ON "public"."Users"("imageId");

-- AddForeignKey
ALTER TABLE "public"."Users" ADD CONSTRAINT "Users_masterCompanyAccountId_fkey" FOREIGN KEY ("masterCompanyAccountId") REFERENCES "public"."MasterCompanyAccount"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Users" ADD CONSTRAINT "Users_accountCompanyId_fkey" FOREIGN KEY ("accountCompanyId") REFERENCES "public"."AccountCompanies"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."UserDocumentsValidation" ADD CONSTRAINT "UserDocumentsValidation_masterCompanyAccountId_fkey" FOREIGN KEY ("masterCompanyAccountId") REFERENCES "public"."MasterCompanyAccount"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."UserDocumentsValidation" ADD CONSTRAINT "UserDocumentsValidation_userId_fkey" FOREIGN KEY ("userId") REFERENCES "public"."Users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."OperationalServiceRequested" ADD CONSTRAINT "OperationalServiceRequested_masterCompanyAccountId_fkey" FOREIGN KEY ("masterCompanyAccountId") REFERENCES "public"."MasterCompanyAccount"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."OperationalServiceRequested" ADD CONSTRAINT "OperationalServiceRequested_accountCompanyId_fkey" FOREIGN KEY ("accountCompanyId") REFERENCES "public"."AccountCompanies"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."OperationalServicesTeam" ADD CONSTRAINT "OperationalServicesTeam_operationalRequestedId_fkey" FOREIGN KEY ("operationalRequestedId") REFERENCES "public"."OperationalServiceRequested"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."OperationalServicesTeam" ADD CONSTRAINT "OperationalServicesTeam_masterCompanyAccountId_fkey" FOREIGN KEY ("masterCompanyAccountId") REFERENCES "public"."MasterCompanyAccount"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."OperationalServicesTeam" ADD CONSTRAINT "OperationalServicesTeam_accountCompanyId_fkey" FOREIGN KEY ("accountCompanyId") REFERENCES "public"."AccountCompanies"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."OperationalServicesTeam" ADD CONSTRAINT "OperationalServicesTeam_internalAccountId_fkey" FOREIGN KEY ("internalAccountId") REFERENCES "public"."InternalAccountCompanies"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."CompletedOperationService" ADD CONSTRAINT "CompletedOperationService_masterCompanyAccountId_fkey" FOREIGN KEY ("masterCompanyAccountId") REFERENCES "public"."MasterCompanyAccount"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."CompletedOperationService" ADD CONSTRAINT "CompletedOperationService_accountCompanyId_fkey" FOREIGN KEY ("accountCompanyId") REFERENCES "public"."AccountCompanies"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."CompletedOperationService" ADD CONSTRAINT "CompletedOperationService_internalaccountCompanyId_fkey" FOREIGN KEY ("internalaccountCompanyId") REFERENCES "public"."InternalAccountCompanies"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."AccountCompanies" ADD CONSTRAINT "AccountCompanies_masterCompanyAccountId_fkey" FOREIGN KEY ("masterCompanyAccountId") REFERENCES "public"."MasterCompanyAccount"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."InternalAccountCompanies" ADD CONSTRAINT "InternalAccountCompanies_masterCompanyAccountId_fkey" FOREIGN KEY ("masterCompanyAccountId") REFERENCES "public"."MasterCompanyAccount"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."InternalAccountCompanies" ADD CONSTRAINT "InternalAccountCompanies_accountCompanyId_fkey" FOREIGN KEY ("accountCompanyId") REFERENCES "public"."AccountCompanies"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."OperationSummaryReport" ADD CONSTRAINT "OperationSummaryReport_masterCompanyAccountId_fkey" FOREIGN KEY ("masterCompanyAccountId") REFERENCES "public"."MasterCompanyAccount"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."OperationSummaryReport" ADD CONSTRAINT "OperationSummaryReport_accountCompanyId_fkey" FOREIGN KEY ("accountCompanyId") REFERENCES "public"."AccountCompanies"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."OrderService" ADD CONSTRAINT "OrderService_masterCompanyAccountId_fkey" FOREIGN KEY ("masterCompanyAccountId") REFERENCES "public"."MasterCompanyAccount"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."OrderService" ADD CONSTRAINT "OrderService_accountCompanyId_fkey" FOREIGN KEY ("accountCompanyId") REFERENCES "public"."AccountCompanies"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."OperationRequirementAssistant" ADD CONSTRAINT "OperationRequirementAssistant_masterCompanyAccountId_fkey" FOREIGN KEY ("masterCompanyAccountId") REFERENCES "public"."MasterCompanyAccount"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."OperationRequirementAssistant" ADD CONSTRAINT "OperationRequirementAssistant_accountCompanyId_fkey" FOREIGN KEY ("accountCompanyId") REFERENCES "public"."AccountCompanies"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."OperationRequirementAssistant" ADD CONSTRAINT "OperationRequirementAssistant_assistantId_fkey" FOREIGN KEY ("assistantId") REFERENCES "public"."Users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."AssistantCompletedService" ADD CONSTRAINT "AssistantCompletedService_masterCompanyAccountId_fkey" FOREIGN KEY ("masterCompanyAccountId") REFERENCES "public"."MasterCompanyAccount"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."AssistantCompletedService" ADD CONSTRAINT "AssistantCompletedService_accountCompanyId_fkey" FOREIGN KEY ("accountCompanyId") REFERENCES "public"."AccountCompanies"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."AssistantCompletedService" ADD CONSTRAINT "AssistantCompletedService_assistantId_fkey" FOREIGN KEY ("assistantId") REFERENCES "public"."Users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."PayrollServiceAssistant" ADD CONSTRAINT "PayrollServiceAssistant_masterCompanyAccountId_fkey" FOREIGN KEY ("masterCompanyAccountId") REFERENCES "public"."MasterCompanyAccount"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."PayrollServiceAssistant" ADD CONSTRAINT "PayrollServiceAssistant_accountCompanyId_fkey" FOREIGN KEY ("accountCompanyId") REFERENCES "public"."AccountCompanies"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Payments" ADD CONSTRAINT "Payments_masterCompanyAccountId_fkey" FOREIGN KEY ("masterCompanyAccountId") REFERENCES "public"."MasterCompanyAccount"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Payments" ADD CONSTRAINT "Payments_accountCompanyId_fkey" FOREIGN KEY ("accountCompanyId") REFERENCES "public"."AccountCompanies"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."PaymentsServiceAssistant" ADD CONSTRAINT "PaymentsServiceAssistant_masterCompanyAccountId_fkey" FOREIGN KEY ("masterCompanyAccountId") REFERENCES "public"."MasterCompanyAccount"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."PaymentsServiceAssistant" ADD CONSTRAINT "PaymentsServiceAssistant_accountCompanyId_fkey" FOREIGN KEY ("accountCompanyId") REFERENCES "public"."AccountCompanies"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."CloudFiles" ADD CONSTRAINT "CloudFiles_masterCompanyAccountId_fkey" FOREIGN KEY ("masterCompanyAccountId") REFERENCES "public"."MasterCompanyAccount"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."CloudFiles" ADD CONSTRAINT "CloudFiles_accountCompanyId_fkey" FOREIGN KEY ("accountCompanyId") REFERENCES "public"."AccountCompanies"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."CloudFiles" ADD CONSTRAINT "CloudFiles_userImageId_fkey" FOREIGN KEY ("userImageId") REFERENCES "public"."Users"("imageId") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Notifications" ADD CONSTRAINT "Notifications_masterCompanyAccountId_fkey" FOREIGN KEY ("masterCompanyAccountId") REFERENCES "public"."MasterCompanyAccount"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Notifications" ADD CONSTRAINT "Notifications_userId_fkey" FOREIGN KEY ("userId") REFERENCES "public"."Users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Notifications" ADD CONSTRAINT "Notifications_accountCompanyId_fkey" FOREIGN KEY ("accountCompanyId") REFERENCES "public"."AccountCompanies"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Notifications" ADD CONSTRAINT "Notifications_internalAccountId_fkey" FOREIGN KEY ("internalAccountId") REFERENCES "public"."InternalAccountCompanies"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."_ServiceAssistants" ADD CONSTRAINT "_ServiceAssistants_A_fkey" FOREIGN KEY ("A") REFERENCES "public"."OperationalServicesTeam"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."_ServiceAssistants" ADD CONSTRAINT "_ServiceAssistants_B_fkey" FOREIGN KEY ("B") REFERENCES "public"."Users"("id") ON DELETE CASCADE ON UPDATE CASCADE;
