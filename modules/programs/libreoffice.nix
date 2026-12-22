{pkgs, ...}:
{
    home.packages = [
        pkgs.libreoffice-qt
        hunspell # libre office- spellchecker
    ];
}
