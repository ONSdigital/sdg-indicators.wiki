## Who can submit new data

Anyone with a GitHub account can submit pull requests with new data from the Prose content management system. You do not need to be part of the datasciencecampus organisation. This works by creating a fork of the repository in that user's account and submitting a pull request back to the main development branch (gh-pages) on GitHub.

The one exception is any user who has write or admin access on the `datasciencecampus/sdg-indicators` repository. Due to the way Prose is configured, instead of a pull request they will simply merge the data. If branch protection is on this merge will fail. 

## Permission Levels

For the repository itself you can setup _collaborators_. These are people who, with varying permissions levels, can change the code in the `sdg-indicators` repository.

* Admin: Can merge changes, and can override checks.
* Write: Can merge changes, so long as all checks passed.
* Read: Can checkout branches and submit pull requests but cannot perform merges.

For data entry from Prose, you must use an account that has read level access, or one that is not a collaborator.

