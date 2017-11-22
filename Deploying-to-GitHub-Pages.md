Before reading this page, make sure you are familiar with how to build the site locally as described in the [[Development installation instructions]]

## Building

The website can be deployed using [GitHub Pages](https://pages.github.com/). To do this make sure that you have the code checked out on your development machine on the `develop` branch. If you are on Mac or Linux you can build the website by running, from the project root:

```sh
scripts/build/cibuild.sh
```

If you are in Windows you may need to run the `cibuild.sh` steps separately:

```sh
# Run the preprocessors
python scripts/build/headlines.py
python scripts/build/edge_detect.py
# Build the website
bundle exec jekyll build --config _config_prod.yml
```

This will build the website into the `_site` directory.

## Pushing to `gh-pages`

For the project root we'll make a new clone of the website in an `out` directory and copy the built website into there, replacing `<orgname>` with your GitHub organisation name.

```sh 
git clone git@github.com/<orgname>/sdg-indicators out
cd out
git checkout gh-pages
cd ..
```

Now you need to remove everything in here (except for the `.git` info itself) and copy in the recently built website:

```sh
# make sure you're in the out directory
rm -rf out/**/*
cp -r _site/* out/
```

Commit the updated version of the website

```sh
cd out
git add -A .
git commit -m "<your commit message here>"
```

Finally we push back to `gh-pages`, this will deploy the website on GitHub

```sh
git push origin gh-pages
```

Finally clean up

```sh
rm -r out
```

## Automating this process

If you are interested in automating this process, look at the documentation for [[Deploying with Travis]]