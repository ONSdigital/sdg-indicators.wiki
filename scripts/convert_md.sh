# This script was created to convert a directory full of markdown files into 
# html equivalents. It uses pandoc to do the conversion.

echo "\n     Converting files\n"

FILES=*.md
for f in $FILES
do
  # extension="${f##*.}"
  filename="${f%.*}"
  echo "Converting $f to $filename.html"
  `pandoc $f -t html -o $filename.html`
done

echo "\n     Running htmlproofer\n"
htmlproofer . --extension .html --url-ignore Home

echo "\n     Deleting html files\n"
rm *.html