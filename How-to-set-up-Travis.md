# Introduction

Once you have forked the repository, you will want to get [Travis](https://travis-ci.org/) up and running. We use Travis as a continuous integration service to run tests on the code each time a change to the NRP is made and to ensure these tests successfully run. Each time a commit to the code is made (and pushed to GitHub if you make those changes on a local machine), Travis detects this change and begins to build a fresh virtual environment. Within this environment, the code needed to build the website is cloned and from that, the website is built. Tests are then ran on this code to ensure no errors occurred. Performing this process enables us to pick up any errors with the website quicker than we would otherwise.

# Setup

To set up Travis:

* [Sign in to Travis CI](https://travis-ci.org/auth) with your GitHub account, accepting the GitHub [access permissions confirmation](https://docs.travis-ci.com/user/github-oauth-scopes).
* Once you’re signed in, and we’ve synchronized your repositories from GitHub, go to your [profile page](https://travis-ci.org/profile) and enable Travis CI builds for your fork of the `sdg-indicators` repository.
* If you're just using Travis for checks only, remove the `deploy` section from the [travis file](https://github.com/datasciencecampus/sdg-indicators/blob/develop/.travis.yml) .
* If you're using Travis to deploy then see [[Deploying with Travis]].
* Update the URL on the GitHub README badge

> Note: You can only enable Travis CI builds for repositories you have admin access to.

And that's it! We have already written the [yaml file](https://github.com/datasciencecampus/sdg-indicators/blob/develop/.travis.yml) that deals with the build so you don't have to! Now, every time you make a change to the code and `push` it to GitHub, Travis will pick up these changes and then build and test the website. You just need to wait for Travis to finish the build and you will find out the [build status](https://travis-ci.org/repositories) via email.

> Note: there is no need to make a pull request to the original repository, the build is run on your fork.