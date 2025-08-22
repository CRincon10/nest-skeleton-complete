/*
  Warnings:

  - Added the required column `generalCompanyId` to the `CloudFiles` table without a default value. This is not possible if the table is not empty.
  - Added the required column `generalCompanyName` to the `CloudFiles` table without a default value. This is not possible if the table is not empty.
  - Added the required column `generalCompanyId` to the `CompletedOperationService` table without a default value. This is not possible if the table is not empty.
  - Added the required column `generalCompanyName` to the `CompletedOperationService` table without a default value. This is not possible if the table is not empty.
  - Added the required column `generalCompanyId` to the `OperationRequirementAssistant` table without a default value. This is not possible if the table is not empty.
  - Added the required column `generalCompanyName` to the `OperationRequirementAssistant` table without a default value. This is not possible if the table is not empty.
  - Added the required column `generalCompanyId` to the `OperationSummaryReport` table without a default value. This is not possible if the table is not empty.
  - Added the required column `generalCompanyName` to the `OperationSummaryReport` table without a default value. This is not possible if the table is not empty.
  - Added the required column `generalCompanyId` to the `OperationalServiceRequested` table without a default value. This is not possible if the table is not empty.
  - Added the required column `generalCompanyName` to the `OperationalServiceRequested` table without a default value. This is not possible if the table is not empty.
  - Added the required column `generalCompanyId` to the `OperationalServicesTeam` table without a default value. This is not possible if the table is not empty.
  - Added the required column `generalCompanyName` to the `OperationalServicesTeam` table without a default value. This is not possible if the table is not empty.
  - Added the required column `generalCompanyId` to the `OrderService` table without a default value. This is not possible if the table is not empty.
  - Added the required column `generalCompanyName` to the `OrderService` table without a default value. This is not possible if the table is not empty.
  - Added the required column `generalCompanyId` to the `Payments` table without a default value. This is not possible if the table is not empty.
  - Added the required column `generalCompanyName` to the `Payments` table without a default value. This is not possible if the table is not empty.
  - Added the required column `generalCompanyId` to the `PaymentsServiceAssistant` table without a default value. This is not possible if the table is not empty.
  - Added the required column `generalCompanyName` to the `PaymentsServiceAssistant` table without a default value. This is not possible if the table is not empty.

*/
-- AlterTable
ALTER TABLE "public"."CloudFiles" ADD COLUMN     "companyId" TEXT,
ADD COLUMN     "companyName" TEXT,
ADD COLUMN     "generalCompanyId" TEXT NOT NULL,
ADD COLUMN     "generalCompanyName" TEXT NOT NULL;

-- AlterTable
ALTER TABLE "public"."CompletedOperationService" ADD COLUMN     "generalCompanyId" TEXT NOT NULL,
ADD COLUMN     "generalCompanyName" TEXT NOT NULL;

-- AlterTable
ALTER TABLE "public"."OperationRequirementAssistant" ADD COLUMN     "companyId" TEXT,
ADD COLUMN     "companyName" TEXT,
ADD COLUMN     "generalCompanyId" TEXT NOT NULL,
ADD COLUMN     "generalCompanyName" TEXT NOT NULL;

-- AlterTable
ALTER TABLE "public"."OperationSummaryReport" ADD COLUMN     "generalCompanyId" TEXT NOT NULL,
ADD COLUMN     "generalCompanyName" TEXT NOT NULL;

-- AlterTable
ALTER TABLE "public"."OperationalServiceRequested" ADD COLUMN     "generalCompanyId" TEXT NOT NULL,
ADD COLUMN     "generalCompanyName" TEXT NOT NULL,
ALTER COLUMN "companyId" DROP NOT NULL,
ALTER COLUMN "companyName" DROP NOT NULL;

-- AlterTable
ALTER TABLE "public"."OperationalServicesTeam" ADD COLUMN     "generalCompanyId" TEXT NOT NULL,
ADD COLUMN     "generalCompanyName" TEXT NOT NULL;

-- AlterTable
ALTER TABLE "public"."OrderService" ADD COLUMN     "generalCompanyId" TEXT NOT NULL,
ADD COLUMN     "generalCompanyName" TEXT NOT NULL;

-- AlterTable
ALTER TABLE "public"."Payments" ADD COLUMN     "generalCompanyId" TEXT NOT NULL,
ADD COLUMN     "generalCompanyName" TEXT NOT NULL;

-- AlterTable
ALTER TABLE "public"."PaymentsServiceAssistant" ADD COLUMN     "generalCompanyId" TEXT NOT NULL,
ADD COLUMN     "generalCompanyName" TEXT NOT NULL;

-- AddForeignKey
ALTER TABLE "public"."OperationalServiceRequested" ADD CONSTRAINT "OperationalServiceRequested_generalCompanyId_fkey" FOREIGN KEY ("generalCompanyId") REFERENCES "public"."AccountGeneralCompany"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."OperationalServiceRequested" ADD CONSTRAINT "OperationalServiceRequested_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "public"."Companies"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."OperationalServicesTeam" ADD CONSTRAINT "OperationalServicesTeam_generalCompanyId_fkey" FOREIGN KEY ("generalCompanyId") REFERENCES "public"."AccountGeneralCompany"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."CompletedOperationService" ADD CONSTRAINT "CompletedOperationService_generalCompanyId_fkey" FOREIGN KEY ("generalCompanyId") REFERENCES "public"."AccountGeneralCompany"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."CompletedOperationService" ADD CONSTRAINT "CompletedOperationService_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "public"."Companies"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."OperationSummaryReport" ADD CONSTRAINT "OperationSummaryReport_generalCompanyId_fkey" FOREIGN KEY ("generalCompanyId") REFERENCES "public"."AccountGeneralCompany"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."OrderService" ADD CONSTRAINT "OrderService_generalCompanyId_fkey" FOREIGN KEY ("generalCompanyId") REFERENCES "public"."AccountGeneralCompany"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."OperationRequirementAssistant" ADD CONSTRAINT "OperationRequirementAssistant_generalCompanyId_fkey" FOREIGN KEY ("generalCompanyId") REFERENCES "public"."AccountGeneralCompany"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."OperationRequirementAssistant" ADD CONSTRAINT "OperationRequirementAssistant_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "public"."Companies"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Payments" ADD CONSTRAINT "Payments_generalCompanyId_fkey" FOREIGN KEY ("generalCompanyId") REFERENCES "public"."AccountGeneralCompany"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."PaymentsServiceAssistant" ADD CONSTRAINT "PaymentsServiceAssistant_generalCompanyId_fkey" FOREIGN KEY ("generalCompanyId") REFERENCES "public"."AccountGeneralCompany"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."CloudFiles" ADD CONSTRAINT "CloudFiles_generalCompanyId_fkey" FOREIGN KEY ("generalCompanyId") REFERENCES "public"."AccountGeneralCompany"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."CloudFiles" ADD CONSTRAINT "CloudFiles_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "public"."Companies"("id") ON DELETE SET NULL ON UPDATE CASCADE;
