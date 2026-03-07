def loc [...dirs: string] {
    loc-inner $dirs
}

def loc-inner [dirs: list<string>] {
    let empty = $dirs | is-empty
    if ($empty) {
        all-loc
    } else {
        mut total = 0
        let subdirs = ls | where type == dir | each {|it| $it.name }
        for $subdir in $subdirs {
            if ($dirs.0 == "*" or $subdir == $dirs.0) {
                cd $subdir
                let x = $dirs | skip 1 | loc-inner $in
                $total += $x
                cd ..
            }
        }
        $total
    }
}

def all-loc [dir?: path] {
    if ($dir != null) {
        cd $dir
    }
    let x = ls | where type == file | each {|it| open --raw $it.name | decode utf-8 | lines | length } | append 0 | math sum
    let y = ls | where type == dir | each {|it| loc $in.name } | append 0 | math sum
    $x + $y
}