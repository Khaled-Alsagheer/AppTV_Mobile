import '../../domain/entities/channel.dart';

class ChannelRepository {
  static List<Channel> getChannels() {
    return [
      Channel(
        id: '1',
        name: 'قناة القرآن الكريم',
        logoUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTAs0XJ7j18n7OUw4u7ofDhIl5po21E977nTQ&s',
        streamUrl: 'https://www.elahmad.com/tv/m3u8/online_live_14_tv.m3u8?id=qoran_tv&t=11111111',
        category: 'ديني',
        description: 'بث مباشر لقناة القرآن الكريم.',
      ),

      Channel(
        id: '2',
        name: 'قناة السنة النبوية',
        logoUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSGjDdfbRMmLYR-VFs7YKWhyBKuMv-uV-SXAw&s',
        streamUrl: 'https://www.elahmad.com/tv/m3u8/online_live_14_tv.m3u8?id=sunna_tv&t=11111111',
        category: 'ديني',
        description: 'بث مباشر لقناة السنة النبوية.',
      ),

      Channel(
        id: '3',
        name: 'ماجد',
        logoUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQrOiQLomy7thp63pVIRSaOz_qh2NuvRrtaoQ&s',
        streamUrl: 'https://admn-live-cdn-lb.starzplayarabia.com/out/v1/admn_tv_enc/majid/majid_hls_nd/index.m3u8',
        category: 'أطفال',
        description: 'قناة أطفال وترفيه عائلي.',
      ),

      Channel(
        id: '4',
        name: 'MBC 1',
        logoUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRcpehNMdWvzfNsUS3b5-j6N0ZElFNCqVpvxQ&s',
        streamUrl: 'https://mbc1-enc.edgenextcdn.net/out/v1/0965e4d7deae49179172426cbfb3bc5e/index.m3u8',
        category: 'ترفيه',
        description: 'قناة ترفيه ومنوعات.',
      ),

      Channel(
        id: '5',
        name: 'MBC Bollywood',
        logoUrl: 'https://yt3.googleusercontent.com/ytc/AIdro_nFIE_Rq0Gi2tddySlxx5GVMSKZoVwaOeTjl4chErkZdw=s900-c-k-c0x00ffffff-no-rj',
        streamUrl: 'https://shd-gcp-live.edgenextcdn.net/live/bitmovin-mbc-bollywood/546eb40d7dcf9a209255dd2496903764/index.m3u8',
        category: 'Movies',
        description: 'أفلام ومسلسلات بوليوود.',
      ),

      Channel(
        id: '6',
        name: 'Al Jazeera',
        logoUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQVNVhyEwYufQjhE49rjKod_J23Cxw5IJgdtQ&s',
        streamUrl: 'https://live-hls-web-aja-gcp.thehlive.com/AJA/index.m3u8',
        category: 'أخباري',
        description: 'قناة إخبارية.',
      ),

      Channel(
        id: '7',
        name: 'Spacetoon',
        logoUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTCiwv-EQB0PZCpJzP5wqN0RvELoh7CsKxkIQ&s',
        streamUrl: 'https://shd-gcp-live.edgenextcdn.net/live/bitmovin-spacetoon/d8382fb9ab4b2307058f12c7ea90db54/index.m3u8',
        category: 'أطفال',
        description: 'قناة رسوم متحركة للأطفال.',
      ),

      Channel(
        id: '8',
        name: 'Saudi TV',
        logoUrl: 'https://upload.wikimedia.org/wikipedia/en/thumb/d/d6/Al-Saudia_TV_Logo_2018.png/250px-Al-Saudia_TV_Logo_2018.png',
        streamUrl: 'https://www.elahmad.com/tv/m3u8/online_live_14_tv.m3u8?id=saudi_tv&t=11111111',
        category: 'عام',
        description: 'قناة تلفزيونية رسمية سعودية.',
      ),

      Channel(
        id: '9',
        name: 'Dubai One',
        logoUrl: 'https://static.wikia.nocookie.net/logopedia/images/e/e8/Dubai_One_tv_Logo_2021.png/revision/latest/scale-to-width-down/250?cb=20241204032112',
        streamUrl: 'https://dminnvllta.cdn.mgmlcdn.com/dubaione/smil:dubaione.stream.smil/chunklist.m3u8',
        category: 'ترفيه',
        description: 'ترفيه وبرامج عالمية.',
      ),

      Channel(
        id: '10',
        name: 'اليمن اليوم',
        logoUrl: 'https://suhail.net/userimages/2019/07/1562596495blobid0.jpg',
        streamUrl: 'https://video.yementdy.tv/hls/yementoday.m3u8',
        category: 'عام',
        description: 'قناة عامة',
      ),
      // Channel(
      //   id: '10',
      //   name: 'Cartoon Network',
      //   logoUrl: 'https://cdn.dribbble.com/userupload/29466076/file/original-ba33901121ed678c59f90d9a6fca0438.gif',
      //   streamUrl: 'https://vsd123.okcdn.ru/hls/7724315052618.m3u8/sig/oxIDATmG-qM/expires/1737979620137/srcIp/78.172.216.124/urls/185.226.52.53/clientType/1/srcAg/CHROME_ANDROID/mid/9356968468042/video.m3u8?p',
      //   category: 'أطفال',
      //   description: 'قناة رسوم متحركة عالمية.',
      // ),

      Channel(
        id: '11',
        name: 'MBC 4',
        logoUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSfThGLNUvzMuROa55l3hfqWfdv5L_TkGMQcQ&s',
        streamUrl: 'https://shd-gcp-live.edgenextcdn.net/live/bitmovin-mbc-4/24f134f1cd63db9346439e96b86ca6ed/index.m3u8',
        category: 'ترفيه',
        description: 'مسلسلات وبرامج ترفيهية.',
      ),

      Channel(
        id: '12',
        name: 'Al Jazeera Documentary',
        logoUrl: 'https://yt3.googleusercontent.com/KIFchyPKtitq9qjQnvmiCgh3M_3DIP_hL2xga_6SpQeJgWaU3lPnnH4tyEBy-z06x5o89y9nVyA=s900-c-k-c0x00ffffff-no-rj',
        streamUrl: 'https://live-hls-web-ajd-gcp.thehlive.com/AJD/index.m3u8',
        category: 'وثائقي',
        description: 'قناة وثائقية معرفية.',
      ),
      Channel(
        id: '13',
        name: 'MBC 3',
        logoUrl: 'https://static.wikia.nocookie.net/corneilandbernie/images/d/d6/MBC3_logo_HQ.png/revision/latest?cb=20230903201239',
        streamUrl: 'https://shd-gcp-live.edgenextcdn.net/live/bitmovin-mbc-3-usa/5d58265a862a476dc7f97694addb5ded/index.m3u8',
        category: 'أطفال',
        description: 'MBC 3 قناة مخصصة للأطفال',
      ),
      Channel(
        id: '14',
        name: 'يمن شباب',
        logoUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSeW-pLnBfIcC5hNerBw8PWa7xTAQrLKmC3gQ&s',
        streamUrl: 'https://starmenajo.com/hls/yemenshabab/index.m3u8',
        category: 'عام',
        description: 'قناة عامة',
      ),


      // Channel(
      //   id: '14',
      //   name: 'MBC 2',
      //   logoUrl: 'https://iconape.com/wp-content/files/ur/20647/png/mbc2-01.png',
      //   streamUrl: 'http%3a//livecdnh3.tvanywhere.ae%3a80/hls/mbc2/05.m3u8',
      //   category: 'أكشن',
      //   description: 'قناة مخصصة للأكشن',
      // ),
    ];
  }
}