time=60
p=$HOME/Pictures/wallpaper
#swww-daemon
cd $p
while true; do
for i in $(ls | shuf); do
  swww img $p/$i
  sleep $time
done
done
