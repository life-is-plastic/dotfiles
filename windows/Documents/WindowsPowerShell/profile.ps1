chcp 65001 > $null

$Env:PATH += ";$HOME\Apps"

Set-Alias g git

Function Profile() {
    & 'C:\Program Files\Notepad++\notepad++.exe' $PROFILE.CurrentUserAllHosts
}

Function Update() {
    uv self update
    uv python upgrade

    rustup update
    cargo-install-update install-update --all
}

Function Touch($filepath) {
    New-Item -ItemType File $filepath
}

Function Disp($index = 1) {
    nircmdc setprimarydisplay $index
}

Function C($key, $subdir = '') {
    $mapping = [ordered]@{
        dev = "$HOME\Coding"
    }
    if ($null -eq $key) {
        return $mapping
    }
    $base = $mapping[$key]
    if ($null -eq $base) {
        return $mapping
    }
    Set-Location $base\$subdir
}
