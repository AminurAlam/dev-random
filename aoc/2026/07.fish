function search -a var
    set file 07.txt
    if rg '^'$var' is between ([A-Z]+) and ([A-Z]+)$' -r '$1'\n'$2' $file | read -L A B
        echo "$var = $A <-> $B" 1>&2
        set p1 (search $A)
        set p2 (search $B)
        printf '%d\n' (math -s0 "($p1[1] + $p2[1])/2") (math "($p1[2] + $p2[2])/2")
    else if rg '^'$var' is (.\d+),(.\d+) from ([A-Z]+)$' -r '$1'\n'$2'\n'$3' $file | read -L xo yo new_var
        echo "$var = $new_var -> $xo,$yo" 1>&2
        set coord (search $new_var)
        printf '%d\n' (math $coord[1] $xo) (math $coord[2] $yo)
    else if rg '^'$var' is at (\d+),(\d+)$' -r '$1'\n'$2' $file | read -L x y
        echo "$var = $x,$y" 1>&2
        printf "%d\n" $x $y
    else
        echo "VAR $var not in file, see this rg output:"
        rg "^$var" $file
    end
end

search SHOVEL | string join ,
