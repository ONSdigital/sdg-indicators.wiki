The UK version of this reporting platform uses [Travis](https://travis-ci.org/) to manage the building, checking, and deployment of the website. Setting this up requires generating and correctly placing SSH keys. As a first step you may prefer to follow the [[Deploying to GitHub Pages]] instructions. You can see [our Travis deployment here](https://travis-ci.org/datasciencecampus/sdg-indicators)

If you're just interested in the code then look at the contents of `scripts/deploy`.

Contact <a href="mailto:sustainabledevelopment@ons.gov.uk">sustainabledevelopment@ons.gov.uk.</a> with questions about this guide.

## Overview

Our setup has two deployed websites. One is "Staging" and, whilst publicly accessible, is hidden from google searches and not generally advertised. The other is "Production", where we push the public version of the website to another location. Both are serviced by a corresponding data service, built from [sdg-data](https://github.com/ONSdigital/sdg-data), which also follows a staging/production pattern. The instructions for setting up Travis for [sdg-indicators](https://github.com/ONSdigital/sdg-indicators) are identical to [sdg-data](https://github.com/ONSdigital/sdg-data).

### Staging

The `develop` branch of our repository deploys to the `gh-pages` branch of the same repository to serve a staging version of the website. This is accessible on `https:://<yourorgname>.github.io/sdg-indicators`. We build this website using the `_config.yml` configuration in the main repo. When pull requests are accepted to `develop` this triggers builds running the [deploy_staging.sh](https://github.com/datasciencecampus/sdg-indicators/blob/develop/scripts/deploy/deploy_staging.sh) script, which deploys back to your gh-pages branch. This should be the first site you get up and running.


### Production

The `master` branch is the branch that holds production code. When this branch successfully builds the results are pushed to another location via [SSH](https://en.wikipedia.org/wiki/Secure_Shell). The website builds using the `_config_prod.yml` variant of the configuration.

## Setup

The building and checking component of our setup is controlled via the [`.travis.yml`](https://github.com/datasciencecampus/sdg-indicators/blob/develop/.travis.yml) file in the root of the repository. Whenever `master` or `develop` changes, or a pull request made in to them, then a build is triggered on Travis. See [[How to set up Travis]] for how to configure Travis for your organisation.

In order to be able to push the built website back to gh-pages, or to your own web server, you will need to setup deployment keys. See [[Deployment SSH Keys]]. With these keys correctly setup the website can be automatically deployed after a successful build.

For a production site you need to [set an environment variable](https://docs.travis-ci.com/user/environment-variables/) in the Travis settings, or in the travis.yml file, with the location of your production site. This variable must be called `TARGET_REPO` and is the location of a git repository. A separate [[Deployment SSH Keys]] will also be needed for this.

## Deployment Procedure

To deploy to production from staging we want to merge the `develop` branch into `master`. From the front page make sure you have `develop` selected and choose "New Pull Request"

![New Pull Request](img/deploy01.JPG)

Because this is a fork of the [GSA](https://github.com/GSA/sdg-indicators) version you'll need to be careful to change the base fork:

![Change base fork](img/deploy02.JPG)

and branch. We're deploying to **master**

![Change base branch](img/deploy03.JPG)

Now create a new pull request

![Create Pull Request](img/deploy04.JPG)

Edit message and create

![Edit Pull Request Message](img/deploy05.JPG)

Because master has merge commits we need to add those onto develop before we can merge. Click the "Update Branch" button

![Update Branch](img/deploy06.JPG)

Wait for checks to complete (up to 10 minutes) and hit merge.

 **Caution: this will trigger the final deployment**

![Merge](img/deploy08.JPG)

This will trigger another build and when that's complete the website deploys to production. This can take ~10 minutes

![Animation of entire process](img/animation.gif)

# Deploying the Data Service

Note that all of these procedures are identical for the data service, [sdg-data](https://github.com/ONSdigital/sdg-data). Both need to be released independently and can be managed by separate teams if preferred.
