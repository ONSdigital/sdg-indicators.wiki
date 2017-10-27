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

