/^\/\/Population effective sizes/ {readN=1; next}
readN && /^\/\// {readN=0}
readN && NF {name[n++]=$1; next}
/^\/\/Migration matrix/ {mat=$NF; row=0; inmat=1; print "\n== Matrix " mat " =="; next}
inmat && /^\/\// {inmat=0}
inmat && NF==n {
  for (c=1; c<=NF; c++) if ($c!="0" && row<c-1) printf "  %-5s <-> %-5s : %s\n", name[row], name[c-1], $c
  row++
}
