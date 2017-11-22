# Setup GitHub Pages

## Enable GitHub Pages

To turn on GitHub Pages for your copy of the repository: 

1. Go into the Settings for the repository.
2. Under "Source", choose `gh-pages branch` from the options.
3. Click "Save".

`jekyll` will now render your website which will become available at https://{#NAME}.github.io/sdg-indicators, where {#NAME} is the name of your GitHub account, for example, the web link for the UK NRP is https://datasciencecampus.github.io/sdg-indicators/.

## Pushing the website to GitHub Pages

The main website code is in the `develop` branch of the repository. You will need to build the website on your own computer and push the resulting site back to the `gh-pages` branch. We have a guide for this on the page [[Deploying to GitHub Pages]]