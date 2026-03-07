def feld-apply [] {
    let name = pwd | path basename
    let git = "C:/Users/disco/.feld/packages/" + $name + "/.git"
    cp "." "C:/Users/disco/.feld/packages" --recursive
    rm $git --recursive
}