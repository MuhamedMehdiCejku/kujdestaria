#!/bin/bash
# Kopjon logon si ikone te aplikacionit dhe si splash ne projektin Android
set -e
RES=android/app/src/main/res
for d in assets/res/mipmap-*; do
  n=$(basename $d)
  mkdir -p $RES/$n
  cp $d/*.png $RES/$n/
done
mkdir -p $RES/mipmap-anydpi-v26 $RES/values
for f in ic_launcher ic_launcher_round; do
cat > $RES/mipmap-anydpi-v26/$f.xml <<X
<?xml version="1.0" encoding="utf-8"?>
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@color/ic_launcher_background"/>
    <foreground android:drawable="@mipmap/ic_launcher_fg"/>
</adaptive-icon>
X
done
cat > $RES/values/ic_launcher_background.xml <<X
<?xml version="1.0" encoding="utf-8"?>
<resources>
    <color name="ic_launcher_background">#1C2559</color>
</resources>
X
find $RES -name "splash.png" -exec cp assets/splash.png {} \;
echo "Ikona dhe splash u vendosen."
