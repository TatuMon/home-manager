{ config, ... }:
let
  ambitoFinanciero = {
    title = "Ámbito Financiero";
    tags = [
      "argentina"
      "ámbito"
      "economía"
    ];
    url = "https://www.ambito.com/rss/pages/home.xml";
  };
  laMira = {
    title = "La Mira";
    tags = [
      "argentina"
      "politica"
    ];
    url = "https://www.lamiradiario.com/rss.xml";
  };
  chequeado = {
    title = "Chequeado";
    tags = [
      "argentina"
      "chequeado"
    ];
    url = "https://chequeado.com/feed/?post_type=nota";
  };
  zeroDay = {
    title = "ZeroDay";
    tags = [
      "tech"
      "cyber-security"
    ];
    url = "https://www.zetter-zeroday.com/rss/";
  };
  hackerNews = {
    title = "HackerNews";
    tags = [ "tech" ];
    url = "https://news.ycombinator.com/rss";
  };
  distroWatch = {
    title = "DistroWatch";
    tags = [
      "tech"
      "linux"
    ];
    url = "https://distrowatch.com//news/dw.xml";
  };
  anytypeNews = {
    title = "Anytype News";
    tags = [
      "tech"
      "anytype"
    ];
    url = "https://community.anytype.io/c/any-news/11.rss";
  };
  fossNews = {
    title = "FOSS News";
    tags = [
      "foss"
      "tech"
      "linux"
    ];
    url = "https://itsfoss.com/rss/";
  };
  colorSchemesDir = "${config.programs.newsboat.package}/share/doc/newsboat/contrib/colorschemes";
in
{
  programs.newsboat = {
    enable = true;
    urls = [
      ambitoFinanciero
      laMira
      chequeado
      zeroDay
      hackerNews
      distroWatch
      anytypeNews
      fossNews
    ];
    extraConfig = ''
      include ${colorSchemesDir}/inkpot

      auto-reload yes
      reload-time 30
      reload-threads 50
    '';
  };
}
