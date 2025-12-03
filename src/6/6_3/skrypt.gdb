set verbose off

b *0x08049892
run
   set $eax = 1
   continue
quit

