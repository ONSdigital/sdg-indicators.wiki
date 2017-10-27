The UK version of this reporting platform uses [Travis](https://travis-ci.org/) to manage the building, checking, and deployment of the website. Setting this up requires generating and correctly placing SSH keys. As a first step you may prefer to follow the [[Deploying to GitHub Pages]] instructions.

## Overview

### Staging

### Production

## Setup

.travis.yml

[GitHub on deploy keys](https://developer.github.com/v3/guides/managing-deploy-keys/#deploy-keys)

[Travis encrypt file](https://github.com/alrra/travis-scripts/blob/master/doc/github-deploy-keys.md)

## Deployment Procedure

To deploy to production from staging we want to merge the `develop` branch into `master`. From the front page make sure you have `develop` selected and choose "New Pull Request"

![New Pull Request](img/deploy01.JPG)

Because this is a fork of the [GSA](https://github.com/GSA/sdg-indicators) version you'll need to be careful to change the base fork:

![Change base fork](img/deploy02.JPG)

and branch

![Change base branch](img/deploy03.JPG)