#!/bin/bash
ZDROJ="$HOME/projekt/data/"
CIL_USER="vboxuser"
CIL_IP="192.168.68.58"
CIL_DIR="/home/$CIL_USER/zalohy"

echo "--- Start zalohy: $(date) ---"

rsync -avz -e "ssh -p 2222" $ZDROJ $CIL_USER@$CIL_IP:$CIL_DIR

if [ $? -eq 0 ]; then
    echo "HOTOVO: Zaloha probehla uspesne."
else
    echo "CHYBA: Spojeni selhalo!"
fi
