# Upgrade pip
echo "Upgrading pip first...."
python3 -m pip install --upgrade pip

# Download the pre-trained models (AraVec cbow_100_twitter for now)
cd backend/api/semantic/models || exit

if [[ -z "$(ls -A -I 'README.md' -I '.gitignore' ./)" ]]; then
        echo ""
        echo "Word2Vec Model not found in backend/api/semantic/models. Downloading....."
        echo ""
        wget https://bakrianoo.ewr1.vultrobjects.com/aravec/full_grams_cbow_100_twitter.zip
        echo ""
        echo "Unzipping model...."
        unzip full_grams_cbow_100_twitter.zip
fi

cd ../../../../

# Also, KSUCCA full_cbow model is light to use, however, you will need to configure it manually in the code
# First, you will need to install requirements (gdown)
# gnome-terminal -x bash -c  "pip install gdown; cd backend/api/semantic/data/processed/; \
#                             gdown https://drive.google.com/uc?id=1rZiOKy71Z_WycxnOG9bwrNoAc4ziGo_n;"

echo "Installing pip packages mentioned in backend/api/lexical/requirements.txt ...."
# Install (backend/frontend) requirements
pip install -r backend/api/lexical/requirements.txt
echo ""
echo "Installing pip packages mentioned in backend/api/semantic/requirements.txt ...."
pip install -r backend/api/semantic/requirements.txt
cd frontend || exit
echo "Installing node packages for frontend...."
npm install
echo ""
echo "Running 'npm audit fix' ...."
echo ""
echo "Script Finished....."
