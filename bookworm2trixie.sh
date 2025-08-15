echo "Welcome to Bookworm2Trixie!"
echo ""
echo "Before starting the upgrade from Debian 12 to Debian 13, please make sure you have a backup important data"
echo "Before upgrading, you need to make sure you've run prepared.sh"
echo "During the upgrade, make sure your Internet connection is stable. Please DO NOT unplug the power unless you are retard"
echo ""
echo "The upgrade will start in 15 seconds. The upgrade will take about 30 - 35 minutes."
echo "If you are on Debian 12.11 or newer, you can continue. Otherwise, please stop this by pressing Ctrl-C"
echo "Go make yourself a cup of coffee and grab a snack"
cat /etc/os-release
neofetch
sleep 15
clear
echo "During the upgrade, apt-listchange will pop out of nowhere. If you see it, just press 'q' to skip it."
echo "During the upgrade, you will be asked if you want to restart services. Select 'Yes' and hit Enter"
sleep 15
clear
sudo sed -i 's/bookworm/trixie/g' /etc/apt/sources.list
sudo sed -i 's/bookworm/trixie/g' /etc/apt/sources.list.d/*
sudo apt update -y
sudo apt upgrade --without-new-pkgs -y
sudo apt full-upgrade -y
clear
echo "Done! The system will reboot in 30 seconds"
sleep 30
sudo reboot
