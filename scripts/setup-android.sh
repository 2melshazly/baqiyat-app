#!/bin/bash
set -e
# 1) صّلَآحًيَآتٌ آلَتٌطِبًيَقُ فُيَ AndroidManifest
python3 - <<'PY'
p='android/app/src/main/AndroidManifest.xml'
s=open(p,encoding='utf-8').read()
perms=['POST_NOTIFICATIONS','SCHEDULE_EXACT_ALARM','RECEIVE_BOOT_COMPLETED','VIBRATE','WAKE_LOCK','ACCESS_COARSE_LOCATION','ACCESS_FINE_LOCATION']
add=''.join(f'    <uses-permission android:name="android.permission.{x}" />\n' for x in perms if f'android.permission.{x}' not in s)
s=s.replace('</manifest>',add+'</manifest>')
open(p,'w',encoding='utf-8').write(s)
PY
# 2) صّوٌتٌ آلَأذِآنِ دٍآخِلَ آلَتٌطِبًيَقُ
mkdir -p android/app/src/main/res/raw
if [ -f adhan.mp3 ]; then cp adhan.mp3 android/app/src/main/res/raw/adhan.mp3; fi
if [ -f adhan-fajr.mp3 ]; then cp adhan-fajr.mp3 android/app/src/main/res/raw/adhan_fajr.mp3; elif [ -f adhan.mp3 ]; then cp adhan.mp3 android/app/src/main/res/raw/adhan_fajr.mp3; fi
mkdir -p android/app/src/main/res/drawable
cat > android/app/src/main/res/drawable/ic_stat_baqiyat.xml <<'XML'
<vector xmlns:android="http://schemas.android.com/apk/res/android" android:width="24dp" android:height="24dp" android:viewportWidth="24" android:viewportHeight="24"><path android:fillColor="#FFFFFF" android:pathData="M20 14.5A8 8 0 1 1 9.5 4a6.5 6.5 0 0 0 10.5 10.5z"/></vector>
XML
echo "setup done"
