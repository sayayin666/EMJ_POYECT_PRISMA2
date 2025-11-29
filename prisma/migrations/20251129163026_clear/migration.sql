-- CreateTable
CREATE TABLE `Profesores` (
    `id` INTEGER NOT NULL,
    `name` VARCHAR(191) NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Materias` (
    `id` INTEGER NOT NULL,
    `name` VARCHAR(191) NOT NULL,
    `profesorId` INTEGER NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- AddForeignKey
ALTER TABLE `Materias` ADD CONSTRAINT `Materias_profesorId_fkey` FOREIGN KEY (`profesorId`) REFERENCES `Profesores`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
