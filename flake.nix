{
  description = "NixOS configuration with zapret-discord-youtube for Sincore";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    zapret-discord-youtube.url = "github:kartavkun/zapret-discord-youtube";
  };

  outputs = { self, nixpkgs, zapret-discord-youtube, ... }: {
    # Заменили your-hostname на твой реальный хостнейм "nixos"
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ./hardware-configuration.nix
        ./configuration.nix

        # Подключаем модуль Запрета
        zapret-discord-youtube.nixosModules.default
        {
          services.zapret-discord-youtube = {
            enable = true;
            
            # "general(ALT)" — самая ходовая стратегия обхода для РФ
            configName = "general(ALT)";  

            # Отключаем фильтр для игр, чтобы не портить пинг в Steam
            gameFilter = "all";  

            # Сюда можно будет дописывать другие заблокированные сайты
            listGeneral = [ "static.cdninstagram.com" "instagram.feed.com" "cdninstagram.com" "instagram.com"
                "facebook.com" "fbcdn.net" "fbsbx.com" "accountkit.com" "facebookauth.com" "facebook.net" "fb.com" "fb.me"
                "x.com" "api.x.com" "twitter.com" "api.tweetdeck.com" "abs.twimg.com" "pbs.twimg.com" "video.twimg.com" "t.co" "abs-0.twimg.com"
                "asia.genshin.mihoyo.com" "hk4e-api.mihoyo.com" "hk4e-api.mihoyo.com.cn" "api-takumi.mihoyo.com" "download.genshin.mihoyo.com" "genshin.hoyoverse.com" "genshin.hoyoverse.com.hk" "genshin.hoyoverse.com.tw" "genshin.hoyoverse.com.sg" "genshin.hoyoverse.com.cn" "genshin.hoyoverse.com.my" "genshin.hoyoverse.com.ph" "genshin.hoyoverse.com.id" "genshin.mihoyo.com" "hk4e-api-os.mihoyo.com" "hk4e-sdk-os.mihoyo.com" "log-upload-os.mihoyo.com" "dispatchosglobal.mihoyo.com" "osasiadispatch.mihoyo.com" "oseurodispatch.mihoyo.com" "osusadispatch.mihoyo.com" "webstatic-sea.mihoyo.com" "sdk-os-static.mihoyo.com" "api-static.mihoyo.com" "minor-api-os.hoyoverse.com" "sg-public-data-api.hoyoverse.com" "log-upload-os.hoyoverse.com" "apm-log-upload-os.hoyoverse.com" "sentry.eks.hoyoverse.com" "ys-log-upload-os.hoyoverse.com" "ad-log-upload-os.hoyoverse.com" "hkrpg-log-upload-os.hoyoverse.com"
                "privacy.xboxlive.com" "api.epicgames.dev" "api-gateway.europe.es-pio.net" "client2pubsub.europe.es-pio.net" "es-pio.net" "es-cf.net"
                "speedtest.net" "modrinth.com" "rutracker.org" "static.rutracker.cc" "fastpic.org"
                "soundcloud.cloud" "soundcloud.com" "sndcdn.com" "essential.gg" "imagedelivery.net"
                "roblox.com" "rbxcdn.com" "rbxinfra.net" "rbxtrk.com" "roblox.co.uk" "roblox.net" "roblox.us"];

            # Сайты-исключения, которые не нужно трогать Запрету
            listExclude = [ "ubisoft.com" "origin.com" ];

            ipsetAll = [ ];
            ipsetExclude = [ ];
          };
        }
      ];
    };
  };
}
