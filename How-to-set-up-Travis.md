Once you have forked the repository, you will want to get Travis up and running to ensure the tests for the website are ran. To do this:

* [Sign in to Travis CI](https://travis-ci.org/auth) with your GitHub account, accepting the GitHub [access permissions confirmation](https://docs.travis-ci.com/user/github-oauth-scopes).
* Once you’re signed in, and we’ve synchronized your repositories from GitHub, go to your [profile page](https://travis-ci.org/profile) and enable Travis CI builds for your fork of the `sdg-indicators` repository.

> Note: You can only enable Travis CI builds for repositories you have admin access to.

And that's it! We have already written the [yaml file](https://github.com/datasciencecampus/sdg-indicators/blob/gh-pages/.travis.yml) that deals with the build so you don't have to! Now, every time you make a change to the code and `push` it to GitHub, Travis will pick up these changes and then build and test the website. You just need to wait for Travis to finish the build and you will find out the [build status](https://travis-ci.org/repositories) via email.

> Note: there is no need to make a pull request to the original repository, the build is run on your fork.