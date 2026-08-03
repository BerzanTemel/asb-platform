import { PrismaClient } from '@prisma/client';

const prisma = new PrismaClient();

async function main() {
  await prisma.rolYetki.upsert({
    where: {
      rol_yetki: {
        rol: 'admin',
        yetki: 'duyuru_yonet',
      },
    },
    update: {},
    create: {
      rol: 'admin',
      yetki: 'duyuru_yonet',
    },
  });

  console.log('Başlangıç rol-yetki kaydı eklendi.');
}

main()
  .catch((hata) => {
    console.error(hata);
    process.exit(1);
  })
  .finally(async () => {
    await prisma.$disconnect();
  });