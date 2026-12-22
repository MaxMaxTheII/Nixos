{pkgs, ...}:
{
    home.packages = [
        pkgs.libreoffice-qt
        pkgs.hunspell # libre office- spellchecker
    ];
}
