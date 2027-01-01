{ lib, ... }:
let
  associate = applications: mimeTypes: lib.genAttrs mimeTypes (_: applications);
in
{
  xdg.configFile."mimeapps.list".force = true;
  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "inode/directory" = [
        "org.kde.dolphin.desktop"
        "pcmanfm.desktop"
      ];
      "x-scheme-handler/nxm" = [
        "modorganizer2-nxm-handler.desktop"
        "mo2-nxm-handler.desktop"
        "vortex-downloads-handler.desktop"
      ];
      "x-scheme-handler/mw-matlab" = [ "mw-matlab.desktop" ];
      "x-scheme-handler/mw-simulink" = [ "mw-simulink.desktop" ];
      "x-scheme-handler/zoommtg" = [ "us.zoom.Zoom.desktop" ];
      "application/pdf" = [
        "org.pwmt.zathura-pdf-mupdf.desktop"
        "org.pwmt.zathura.desktop"
        "draw.desktop"
      ];
      "application/oxps" = [ "org.pwmt.zathura-pdf-mupdf.desktop" ];
      "x-scheme-handler/calibre" = [ "calibre-gui.desktop" ];
      "x-scheme-handler/discord" = [ "discord.desktop" ];
      "x-scheme-handler/spotify" = [ "spotify.desktop" ];
      "x-scheme-handler/obsidian" = [ "md.obsidian.Obsidian.desktop" ];
      "x-scheme-handler/jami" = [ "net.jami.Jami.desktop" ];
      "x-scheme-handler/heroic" = [ "com.heroicgameslauncher.hgl.desktop" ];
      "x-scheme-handler/qute" = [ "org.qutebrowser.qutebrowser.desktop" ];
      "x-scheme-handler/google-chrome" = [ "google-chrome.desktop" ];
      "application/vnd.android.package-archive" = [ "waydroid.app.install.desktop" ];
      "application/x-blender" = [ "blender.desktop" ];
      "application/vnd.ms-htmlhelp" = [ "wine-extension-chm.desktop" ];
      "application/winhlp" = [ "wine-extension-hlp.desktop" ];
      "application/x-wine-extension-msp" = [ "wine-extension-msp.desktop" ];
      "x-scheme-handler/claude-cli" = [ "claude-code-url-handler.desktop" ];
      "x-scheme-handler/lmstudio" = [ "ai.elementlabs.lmstudio.desktop" ];
      "x-scheme-handler/market" = [ "waydroid.market.desktop" ];
      "x-scheme-handler/pttp" = [ "cisco-packet-tracer-ptsa-9.desktop" ];
      "x-scheme-handler/rustdesk" = [ "rustdesk.desktop" ];
      "x-scheme-handler/stremio" = [ "com.stremio.Stremio.desktop" ];
      "x-scheme-handler/vintagestoryjoin" = [ "at.vintagestory.VintageStory-vintagestoryjoin.desktop" ];
      "x-scheme-handler/vintagestorymodinstall" = [
        "at.vintagestory.VintageStory-vintagestorymodinstall.desktop"
      ];
      "application/clarisworks" = [
        "writer.desktop"
        "calc.desktop"
        "draw.desktop"
      ];
      "application/vnd.ms-works" = [
        "writer.desktop"
        "calc.desktop"
      ];
    }
    # Web documents and browser links
    //
      associate
        [
          "firefox.desktop"
          "google-chrome.desktop"
          "chromium-browser.desktop"
        ]
        [
          "application/rdf+xml"
          "application/rss+xml"
          "application/vnd.mozilla.xul+xml"
          "application/x-extension-htm"
          "application/x-extension-html"
          "application/xhtml+xml"
          "application/xhtml_xml"
          "text/html"
          "x-scheme-handler/http"
          "x-scheme-handler/https"
        ]
    # Telegram
    //
      associate
        [ "org.telegram.desktop.desktop" ]
        [
          "x-scheme-handler/tg"
          "x-scheme-handler/ton"
          "x-scheme-handler/tonsite"
        ]
    # Audio and video
    //
      associate
        [ "mpv.desktop" ]
        [
          "application/mxf"
          "application/ogg"
          "application/sdp"
          "application/smil"
          "application/streamingmedia"
          "application/vnd.apple.mpegurl"
          "application/vnd.ms-asf"
          "application/vnd.rn-realmedia"
          "application/vnd.rn-realmedia-vbr"
          "application/x-cue"
          "application/x-extension-m4a"
          "application/x-extension-mp4"
          "application/x-matroska"
          "application/x-mpegurl"
          "application/x-ogg"
          "application/x-ogm"
          "application/x-ogm-audio"
          "application/x-ogm-video"
          "application/x-shorten"
          "application/x-smil"
          "application/x-streamingmedia"
          "audio/3gpp"
          "audio/3gpp2"
          "audio/AMR"
          "audio/aac"
          "audio/ac3"
          "audio/aiff"
          "audio/amr-wb"
          "audio/dv"
          "audio/eac3"
          "audio/flac"
          "audio/m3u"
          "audio/m4a"
          "audio/mp1"
          "audio/mp2"
          "audio/mp3"
          "audio/mp4"
          "audio/mpeg"
          "audio/mpeg2"
          "audio/mpeg3"
          "audio/mpegurl"
          "audio/mpg"
          "audio/musepack"
          "audio/ogg"
          "audio/opus"
          "audio/rn-mpeg"
          "audio/scpls"
          "audio/vnd.dolby.heaac.1"
          "audio/vnd.dolby.heaac.2"
          "audio/vnd.dts"
          "audio/vnd.dts.hd"
          "audio/vnd.rn-realaudio"
          "audio/vnd.wave"
          "audio/vorbis"
          "audio/wav"
          "audio/webm"
          "audio/x-aac"
          "audio/x-adpcm"
          "audio/x-aiff"
          "audio/x-ape"
          "audio/x-flac"
          "audio/x-m4a"
          "audio/x-matroska"
          "audio/x-mp1"
          "audio/x-mp2"
          "audio/x-mp3"
          "audio/x-mpegurl"
          "audio/x-mpg"
          "audio/x-ms-asf"
          "audio/x-ms-wma"
          "audio/x-musepack"
          "audio/x-pls"
          "audio/x-pn-au"
          "audio/x-pn-realaudio"
          "audio/x-pn-wav"
          "audio/x-pn-windows-pcm"
          "audio/x-realaudio"
          "audio/x-scpls"
          "audio/x-shorten"
          "audio/x-tta"
          "audio/x-vorbis"
          "audio/x-vorbis+ogg"
          "audio/x-wav"
          "audio/x-wavpack"
          "video/3gp"
          "video/3gpp"
          "video/3gpp2"
          "video/avi"
          "video/divx"
          "video/dv"
          "video/fli"
          "video/flv"
          "video/mkv"
          "video/mp2t"
          "video/mp4"
          "video/mp4v-es"
          "video/mpeg"
          "video/msvideo"
          "video/ogg"
          "video/quicktime"
          "video/vnd.avi"
          "video/vnd.divx"
          "video/vnd.mpegurl"
          "video/vnd.rn-realvideo"
          "video/webm"
          "video/x-avi"
          "video/x-flc"
          "video/x-flic"
          "video/x-flv"
          "video/x-m4v"
          "video/x-matroska"
          "video/x-mpeg2"
          "video/x-mpeg3"
          "video/x-ms-afs"
          "video/x-ms-asf"
          "video/x-ms-wmv"
          "video/x-ms-wmx"
          "video/x-ms-wvxvideo"
          "video/x-msvideo"
          "video/x-ogm"
          "video/x-ogm+ogg"
          "video/x-theora"
          "video/x-theora+ogg"
        ]
    # Images
    //
      associate
        [
          "imv.desktop"
          "feh.desktop"
          "firefox.desktop"
          "org.kde.krita.desktop"
        ]
        [
          "image/avif"
          "image/bmp"
          "image/gif"
          "image/heic"
          "image/heif"
          "image/jpeg"
          "image/jpg"
          "image/jxl"
          "image/pjpeg"
          "image/png"
          "image/qoi"
          "image/svg+xml"
          "image/tiff"
          "image/tiff-fx"
          "image/vnd.microsoft.icon"
          "image/webp"
          "image/x-bmp"
          "image/x-farbfeld"
          "image/x-icon"
          "image/x-png"
        ]
    # DjVu
    //
      associate
        [ "org.pwmt.zathura-djvu.desktop" ]
        [
          "image/vnd.djvu"
          "image/vnd.djvu+multipage"
        ]
    # PostScript
    //
      associate
        [ "org.pwmt.zathura-ps.desktop" ]
        [
          "application/eps"
          "application/postscript"
          "application/x-eps"
          "image/eps"
          "image/x-eps"
        ]
    # Comic books
    //
      associate
        [ "org.pwmt.zathura-cb.desktop" ]
        [
          "application/x-cb7"
          "application/x-cbr"
          "application/x-cbt"
          "application/x-cbz"
        ]
    # Ebooks
    //
      associate
        [ "calibre-ebook-viewer.desktop" ]
        [
          "application/epub+zip"
          "application/ereader"
          "application/oebps-package+xml"
          "application/x-cbc"
          "application/x-fictionbook"
          "application/x-fictionbook+xml"
          "application/x-mobi8-ebook"
          "application/x-mobipocket-ebook"
          "application/x-mobipocket-subscription"
          "application/x-sony-bbeb"
          "text/fb2+xml"
        ]
    # Email, calendar and contacts
    //
      associate
        [ "thunderbird.desktop" ]
        [
          "message/rfc822"
          "text/calendar"
          "text/x-vcard"
          "x-scheme-handler/mailto"
          "x-scheme-handler/mid"
          "x-scheme-handler/net.thunderbird"
          "x-scheme-handler/webcal"
          "x-scheme-handler/webcals"
        ]
    # LibreOffice Writer
    //
      associate
        [ "writer.desktop" ]
        [
          "application/docbook+xml"
          "application/macwriteii"
          "application/msword"
          "application/prs.plucker"
          "application/rtf"
          "application/vnd.apple.pages"
          "application/vnd.lotus-wordpro"
          "application/vnd.ms-word"
          "application/vnd.ms-word.document.macroEnabled.12"
          "application/vnd.ms-word.template.macroEnabled.12"
          "application/vnd.oasis.opendocument.text"
          "application/vnd.oasis.opendocument.text-flat-xml"
          "application/vnd.oasis.opendocument.text-master"
          "application/vnd.oasis.opendocument.text-master-template"
          "application/vnd.oasis.opendocument.text-template"
          "application/vnd.oasis.opendocument.text-web"
          "application/vnd.openxmlformats-officedocument.wordprocessingml.document"
          "application/vnd.openxmlformats-officedocument.wordprocessingml.template"
          "application/vnd.palm"
          "application/vnd.stardivision.writer-global"
          "application/vnd.sun.xml.writer"
          "application/vnd.sun.xml.writer.global"
          "application/vnd.sun.xml.writer.template"
          "application/vnd.wordperfect"
          "application/wordperfect"
          "application/x-abiword"
          "application/x-aportisdoc"
          "application/x-doc"
          "application/x-hwp"
          "application/x-iwork-pages-sffpages"
          "application/x-mswrite"
          "application/x-pocket-word"
          "application/x-starwriter"
          "application/x-starwriter-global"
          "application/x-t602"
          "text/rtf"
        ]
    # LibreOffice Calc
    //
      associate
        [ "calc.desktop" ]
        [
          "application/csv"
          "application/excel"
          "application/msexcel"
          "application/tab-separated-values"
          "application/vnd.apache.parquet"
          "application/vnd.apple.numbers"
          "application/vnd.lotus-1-2-3"
          "application/vnd.ms-excel"
          "application/vnd.ms-excel.sheet.binary.macroEnabled.12"
          "application/vnd.ms-excel.sheet.macroEnabled.12"
          "application/vnd.ms-excel.template.macroEnabled.12"
          "application/vnd.oasis.opendocument.chart"
          "application/vnd.oasis.opendocument.chart-template"
          "application/vnd.oasis.opendocument.spreadsheet"
          "application/vnd.oasis.opendocument.spreadsheet-flat-xml"
          "application/vnd.oasis.opendocument.spreadsheet-template"
          "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"
          "application/vnd.openxmlformats-officedocument.spreadsheetml.template"
          "application/vnd.stardivision.calc"
          "application/vnd.stardivision.chart"
          "application/vnd.sun.xml.calc"
          "application/vnd.sun.xml.calc.template"
          "application/x-123"
          "application/x-dbase"
          "application/x-dbf"
          "application/x-dos_ms_excel"
          "application/x-excel"
          "application/x-gnumeric"
          "application/x-iwork-numbers-sffnumbers"
          "application/x-ms-excel"
          "application/x-msexcel"
          "application/x-quattropro"
          "application/x-starcalc"
          "application/x-starchart"
          "text/comma-separated-values"
          "text/csv"
          "text/spreadsheet"
          "text/tab-separated-values"
          "text/x-comma-separated-values"
          "text/x-csv"
        ]
    # LibreOffice Impress
    //
      associate
        [ "impress.desktop" ]
        [
          "application/mspowerpoint"
          "application/vnd.apple.keynote"
          "application/vnd.ms-powerpoint"
          "application/vnd.ms-powerpoint.presentation.macroEnabled.12"
          "application/vnd.ms-powerpoint.slideshow.macroEnabled.12"
          "application/vnd.ms-powerpoint.template.macroEnabled.12"
          "application/vnd.oasis.opendocument.presentation"
          "application/vnd.oasis.opendocument.presentation-flat-xml"
          "application/vnd.oasis.opendocument.presentation-template"
          "application/vnd.openxmlformats-officedocument.presentationml.presentation"
          "application/vnd.openxmlformats-officedocument.presentationml.slide"
          "application/vnd.openxmlformats-officedocument.presentationml.slideshow"
          "application/vnd.openxmlformats-officedocument.presentationml.template"
          "application/vnd.stardivision.impress"
          "application/vnd.sun.xml.impress"
          "application/vnd.sun.xml.impress.template"
          "application/x-iwork-keynote-sffkey"
          "application/x-starimpress"
        ]
    # LibreOffice Draw
    //
      associate
        [ "draw.desktop" ]
        [
          "application/vnd.corel-draw"
          "application/vnd.ms-publisher"
          "application/vnd.oasis.opendocument.graphics"
          "application/vnd.oasis.opendocument.graphics-flat-xml"
          "application/vnd.oasis.opendocument.graphics-template"
          "application/vnd.quark.quarkxpress"
          "application/vnd.stardivision.draw"
          "application/vnd.sun.xml.draw"
          "application/vnd.sun.xml.draw.template"
          "application/vnd.visio"
          "application/x-pagemaker"
          "application/x-stardraw"
          "application/x-wpg"
          "image/x-emf"
          "image/x-freehand"
          "image/x-wmf"
        ]
    # LibreOffice Base
    //
      associate
        [ "base.desktop" ]
        [
          "application/vnd.oasis.opendocument.base"
          "application/vnd.sun.xml.base"
        ]
    # LibreOffice Math
    //
      associate
        [ "math.desktop" ]
        [
          "application/mathml+xml"
          "application/vnd.oasis.opendocument.formula"
          "application/vnd.oasis.opendocument.formula-template"
          "application/vnd.stardivision.math"
          "application/vnd.sun.xml.math"
          "application/x-starmath"
          "text/mathml"
        ]
    # LibreOffice links and extensions
    //
      associate
        [ "startcenter.desktop" ]
        [
          "application/vnd.openofficeorg.extension"
          "x-scheme-handler/ms-access"
          "x-scheme-handler/ms-excel"
          "x-scheme-handler/ms-powerpoint"
          "x-scheme-handler/ms-visio"
          "x-scheme-handler/ms-word"
          "x-scheme-handler/vnd.libreoffice.cmis"
          "x-scheme-handler/vnd.libreoffice.command"
          "x-scheme-handler/vnd.sun.star.webdav"
          "x-scheme-handler/vnd.sun.star.webdavs"
        ]
    # Image editing
    //
      associate
        [ "gimp.desktop" ]
        [
          "image/apng"
          "image/avci"
          "image/dds"
          "image/g3-fax"
          "image/hej2k"
          "image/jp2"
          "image/openraster"
          "image/vnd.ms-dds"
          "image/vnd.wap.wbmp"
          "image/x-dcm"
          "image/x-dcx"
          "image/x-dds"
          "image/x-exr"
          "image/x-fits"
          "image/x-flic"
          "image/x-icns"
          "image/x-ico"
          "image/x-jp2-codestream"
          "image/x-pcx"
          "image/x-pixmap"
          "image/x-portable-anymap"
          "image/x-psd"
          "image/x-psp"
          "image/x-seattle-filmcamera"
          "image/x-sgi"
          "image/x-sun-raster"
          "image/x-tga"
          "image/x-xbitmap"
          "image/x-xcf"
          "image/x-xwindowdump"
        ]
    # Flashcards
    //
      associate
        [ "anki.desktop" ]
        [
          "application/vnd.anki"
          "application/x-anki"
          "application/x-ankiaddon"
          "application/x-apkg"
          "application/x-colpkg"
        ]
    # Mathematica
    //
      associate
        [ "com.wolfram.Mathematica.14.0.desktop" ]
        [
          "application/mathematica"
          "application/vnd.wolfram.cdf"
          "application/vnd.wolfram.mathematica.package"
          "application/vnd.wolfram.nb"
          "application/vnd.wolfram.player"
          "application/vnd.wolfram.wl"
          "application/x-mathematica"
          "x-scheme-handler/wolfram+cloudobject"
          "x-scheme-handler/wolframmathematica+cloudobject"
        ]
    # Certificates
    //
      associate
        [ "gcr-viewer.desktop" ]
        [
          "application/pkcs10"
          "application/pkcs10+pem"
          "application/pkcs12"
          "application/pkcs12+pem"
          "application/pkcs7-mime"
          "application/pkcs7-mime+pem"
          "application/pkix-cert"
          "application/pkix-cert+pem"
          "application/pkix-crl"
          "application/pkix-crl+pem"
          "application/x-pem-file"
          "application/x-pkcs12"
          "application/x-pkcs7-certificates"
          "application/x-spkac"
          "application/x-spkac+base64"
          "application/x-x509-ca-cert"
          "application/x-x509-user-cert"
        ]
    # Windows programs
    //
      associate
        [ "wine.desktop" ]
        [
          "application/x-bat"
          "application/x-ms-dos-executable"
          "application/x-ms-shortcut"
          "application/x-msi"
          "application/x-mswinurl"
        ]
    # Minecraft modpacks
    //
      associate
        [ "org.prismlauncher.PrismLauncher.desktop" ]
        [
          "application/x-modrinth-modpack+zip"
          "x-scheme-handler/curseforge"
          "x-scheme-handler/modrinth"
          "x-scheme-handler/prismlauncher"
        ]
    # BitTorrent
    //
      associate
        [ "org.qbittorrent.qBittorrent.desktop" ]
        [
          "application/x-bittorrent"
          "x-scheme-handler/magnet"
        ]
    # Steam
    //
      associate
        [ "steam.desktop" ]
        [
          "x-scheme-handler/steam"
          "x-scheme-handler/steamlink"
        ]
    # Kitty
    //
      associate
        [ "kitty-open.desktop" ]
        [
          "x-scheme-handler/kitty"
          "x-scheme-handler/ssh"
        ]
    # Cisco Packet Tracer
    //
      associate
        [ "cisco-packet-tracer-9.desktop" ]
        [
          "application/x-pka"
          "application/x-pks"
          "application/x-pksz"
          "application/x-pkt"
          "application/x-pkz"
        ]
    # Unity Hub
    //
      associate
        [ "unityhub.desktop" ]
        [
          "application/x-unityhub"
          "x-scheme-handler/unityhub"
        ]
    # SQL source files
    //
      associate
        [ "nvim.desktop" "nvim-qt.desktop" "dbeaver.desktop" ]
        [
          "application/sql"
          "text/x-sql"
        ]
    # Text and source code
    //
      associate
        [ "nvim.desktop" "nvim-qt.desktop" ]
        [
          "application/javascript"
          "application/json"
          "application/toml"
          "application/x-extension-txt"
          "application/x-httpd-php"
          "application/x-latex"
          "application/x-python"
          "application/x-ruby"
          "application/x-sh"
          "application/x-shellscript"
          "application/x-tex"
          "application/xml"
          "application/yaml"
          "text/css"
          "text/english"
          "text/javascript"
          "text/markdown"
          "text/plain"
          "text/vbscript"
          "text/x-bibtex"
          "text/x-c"
          "text/x-c++"
          "text/x-c++hdr"
          "text/x-c++src"
          "text/x-chdr"
          "text/x-cmake"
          "text/x-csrc"
          "text/x-diff"
          "text/x-dockerfile"
          "text/x-go"
          "text/x-haskell"
          "text/x-ini"
          "text/x-java"
          "text/x-kotlin"
          "text/x-literate-haskell"
          "text/x-log"
          "text/x-lua"
          "text/x-makefile"
          "text/x-markdown"
          "text/x-moc"
          "text/x-ms-regedit"
          "text/x-nix"
          "text/x-pascal"
          "text/x-patch"
          "text/x-perl"
          "text/x-python"
          "text/x-ruby"
          "text/x-rust"
          "text/x-scala"
          "text/x-script.python"
          "text/x-shellscript"
          "text/x-tcl"
          "text/x-tex"
          "text/x-toml"
          "text/x-typescript"
          "text/x-yaml"
          "text/xml"
          "text/yaml"
        ];
  };
}
