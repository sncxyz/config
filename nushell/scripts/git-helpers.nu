module sub { 
    export def unwrap-or-pwd [x] {
        if ($x == null) {
            pwd | path basename
        } else {
            $x
        }
    }
}

def commit [msg] {
    git add .
    git commit -m $msg
}

def init [repo?] {
    use sub unwrap-or-pwd
    let repo = unwrap-or-pwd $repo
    git remote add origin $"https://github.com/sncxyz/($repo).git"
    git push -u origin master
}

def push [msg] {
    commit $msg
    git push
}

def gh [repo?] {
    use sub unwrap-or-pwd
    let repo = unwrap-or-pwd $repo
    start $"https://github.com/sncxyz/($repo)" 
}