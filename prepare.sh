echo "Updating necessary packages..."
sudo apt update -y
sudo apt upgrade -y
sudo apt full-upgrade -y
sudo apt --purge autoremove -y
sudo reboot
