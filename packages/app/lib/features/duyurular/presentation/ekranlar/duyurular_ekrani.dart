import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'duyuru_detay_ekrani.dart';

class DuyurularEkrani extends StatelessWidget {
  const DuyurularEkrani({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text('Duyurular'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.go('/');
          },
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _DuyuruKarti(
            baslik: 'Sistem Bakım Duyurusu',
            kategori: 'Genel',
            tarih: '29 Temmuz 2026',
            kisaIcerik:
                'Sistem pazar günü kısa süreli bakımda olacaktır...',
            tamIcerik:
                'Sistem pazar günü saat 10.00 ile 12.00 arasında bakım çalışması nedeniyle kısa süreli olarak kullanıma kapalı olacaktır.',
          ),
          const SizedBox(height: 12),
          _DuyuruKarti(
            baslik: 'Yeni Hizmet Duyurusu',
            kategori: 'Hizmet',
            tarih: '28 Temmuz 2026',
            kisaIcerik:
                'Yeni hizmetimiz kullanıcıların erişimine açıldı...',
            tamIcerik:
                'Yeni hizmetimiz kullanıcıların erişimine açılmıştır. Ayrıntılı bilgi için ilgili hizmet sayfasını ziyaret edebilirsiniz.',
          ),
        ],
      ),
    );
  }
}

class _DuyuruKarti extends StatelessWidget {
  const _DuyuruKarti({
    required this.baslik,
    required this.kategori,
    required this.tarih,
    required this.kisaIcerik,
    required this.tamIcerik,
  });

  final String baslik;
  final String kategori;
  final String tarih;
  final String kisaIcerik;
  final String tamIcerik;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DuyuruDetayEkrani(
                baslik: baslik,
                icerik: tamIcerik,
                kategori: kategori,
                tarih: tarih,
              ),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.campaign_outlined,
                size: 28,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      baslik,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '$kategori • $tarih',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      kisaIcerik,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}