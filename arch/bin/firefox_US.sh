#!/bin/sh
set -e

awk '/^\[/ {count++} count==2 {exit} {print}' /usr/share/applications/firefox.desktop > ~/.local/share/applications/firefox_US.desktop
sed -i 's/^Name=Firefox.*$/Name=Firefox-US/' ~/.local/share/applications/firefox_US.desktop
sed -i '/^Exec=/a\Timezone=America/Los_Angeles' ~/.local/share/applications/firefox_US.desktop
