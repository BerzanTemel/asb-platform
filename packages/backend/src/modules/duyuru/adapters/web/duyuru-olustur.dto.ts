import {
  IsISO8601,
  IsOptional,
  IsString,
  MaxLength,
  MinLength,
} from 'class-validator';
import {
  ApiProperty,
  ApiPropertyOptional,
} from '@nestjs/swagger';

export class DuyuruOlusturDto {
  @ApiProperty({
    example: 'Sistem Bakım Duyurusu',
    description: 'Duyurunun başlığı',
  })
  @IsString()
  @MinLength(3)
  @MaxLength(200)
  baslik!: string;

  @ApiProperty({
    example: 'Sistem pazar günü bakım nedeniyle kullanılamayacaktır.',
    description: 'Duyurunun ayrıntılı içeriği',
  })
  @IsString()
  @MinLength(5)
  icerik!: string;

  @ApiPropertyOptional({
    example: 'Genel',
    description: 'Duyurunun kategorisi',
  })
  @IsOptional()
  @IsString()
  @MaxLength(60)
  kategori?: string;

  @ApiPropertyOptional({
    example: '2026-08-03T09:00:00.000Z',
    description:
      'Duyurunun yayın tarihi. Gönderilmezse mevcut tarih kullanılır.',
  })
  @IsOptional()
  @IsISO8601()
  yayinTarihi?: string;
}