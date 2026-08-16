mkdir -p data && cd data
curl -L -o har.zip \
  "https://archive.ics.uci.edu/static/public/240/human+activity+recognition+using+smartphones.zip"
unzip -q har.zip
unzip -q "UCI HAR Dataset.zip"