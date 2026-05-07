function extract --description "Extract any common archive format"
    if not test -f $argv[1]
        echo "'$argv[1]' is not a file"
        return 1
    end

    switch $argv[1]
        case "*.tar.bz2"
            tar xjf $argv[1]
        case "*.tar.gz"
            tar xzf $argv[1]
        case "*.tar.xz"
            tar xJf $argv[1]
        case "*.zip"
            unzip $argv[1]
        case "*.gz"
            gunzip $argv[1]
        case "*.rar"
            unrar x $argv[1]
        case "*.7z"
            7z x $argv[1]
        case "*"
            echo "'$argv[1]' cannot be extracted"
            return 1
    end
end
