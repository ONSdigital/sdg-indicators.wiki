# Feature branches
## What is a feature branch?
A feature branch is a branch dedicated to a single feature and only work relating to this single feature is carried out on the branch. For example, edits to a specific indicator or a mapping feature might be trialed on a specific feature branch.
## Why use feature branches?
In the past we have used Staging or 'Sandpit' sites to test features before pushing them to the Live site. Using feature branches to test these features will mean that we are following best practice but there are also other advantages:

* All work relating to one feature is isolated from all other feature work and the main branch. This means that we don’t have to wait for all features being tested on the Staging site to be approved before we can push to Live.
* When merging the feature branch into the develop branch (Staging site), commits can be 'squashed' before merging them, making the history of the develop branch cleaner and easier to follow.
* Reduced time spent preparing, as the feature branches are much quicker to set up than a seperate 'Sandpit' repo.
* Reduced chance of incorrect code/data being pushed to the Live site, as designated feature branches help testers to focus on very specific changes.

## How do you use a feature branch?
### Creating a new feature branch<sup>[1](#myfootnote1)</sup>
1. Go to the 'develop' branch of the repository that you wish to make changes to (usually sdg-data).
2. Click the drop-down button as if you were going to change to a different branch, type the name of the branch you want to create and click 'Create branch: ...'. 

**Note**: Don't use dots, spaces or uppercase - for example, '1.2.1 MAP' could be formatted '1-2-1-map'.

### Making changes to the feature branch<sup>[2](#myfootnote2)</sup>
Make edits as usual, ensuring that you are on the correct feature branch (the selected branch can sometimes reset when you return to the root directory).

When committing changes, select `Commit directly to the ##### branch.`

### Viewing the built feature branch (sdg-indicators)<sup>[3](#myfootnote3)</sup>
If you made this branch in the 'sdg-indicators' repository, a new version of the NRP will be built [here](http://sdgdev-813006012.eu-west-1.elb.amazonaws.com/) where you can view your changes. If you made this branch in the 'sdg-data' repository, then there is an additional step.

* [Example pull request](https://github.com/ONSdigital/sdg-indicators/pull/2940)

### Viewing the built feature branch (sdg-data)

Edits made in 'sdg-data' (that includes any data and metadata changes) need to be staged in an 'sdg-indicators' branch. This can be achieved by creating a related deploy branch in 'sdg-indicators' (formatted '[sdg-data branch]-deploy'), and then pointing the four relevant '_config.yml' fields to your 'sdg-data' branch, as in the example below.

- remote_data_prefix: `http://sdgdev-813006012.eu-west-1.elb.amazonaws.com/data/[**sdg-data branch**]`

Every time you upload/change something in a sdg-data feature branch, the corresponding sdg-indicator feature branch will need to be rebuilt so that the changes can be viewed. You can do this by going to the sdg-indicators repo on Github, checking out the feature branch you're working on and making a small change to force a rebuild. Usually just adding a blank line on README.md will do.

**Note**: When you have merged the changes from the sdg-data feature branch into the sdg-data 'develop' branch (see 'Merging the feature branch into the develop branch'), this sdg-indicators deploy branch can be deleted. 

* [Example pull request](https://github.com/ONSdigital/sdg-data/pull/607)

### Testing changes to the feature branch<sup>

* If you have uploaded data make sure that it is appearing as expected.
* If you have made changes to code test all aspects of the site that you expect to have changed.
* Use CTRL+SHIFT+I to inspect the web page to make sure no errors are being generated with the code. Right-clicking on the 'Refresh' icon on the top left will allow you to 'Empty Cache and Hard Reload', displaying your most recent edits. 

### Merging the feature branch into the develop branch<sup>[5](#myfootnote5)</sup>
Once you are happy that your new feature is fully working and not producing any errors, create a pull request to merge your feature branch to the develop branch:
1. Go to the base of the repository and click ‘New pull request’.
2. Make sure that the base branch is set to ‘develop’ and the compare branch is set to your feature branch and click ‘Create pull request’.
3. Check that the Travis checks have passed and then wait for someone to review your pull request (please note that even though you can merge the pull request without approval, please try not to do so unless it is urgent). Once someone has approved your changes the 'Merge pull request' button will turn green.
4. Instead of clicking ‘Merge pull request’, select ‘Squash and merge’ from the drop-down menu (using squash and merge means that all of the commits from the feature branch will come under a single commit in the develop branch history).
5. Once you have successfully merged and squashed the feature branch to the develop branch, delete the feature branch.

**Note**: Please don’t use squash and merge when pushing the develop branch to the master branch as we need to keep all of the history for that branch.

### Merging the develop branch into the master branch
Once your feature is on the develop branch i.e. visible on the staging site, carry out some final checks then push to the master branch (to live) as you usually would.

## Example
<a name="myfootnote1">1</a>. Creating a new feature branch
 
![alt text ](https://github.com/ONSdigital/sdg-indicators/blob/develop/public/image1.png)

<a name="myfootnote2">2</a>. Making changes to the feature branch 

![](https://github.com/ONSdigital/sdg-indicators/blob/develop/public/image2.png)

<a name="myfootnote3">3</a>. Viewing the built feature branch

![](https://imgur.com/RK6qxnY.png)

<a name="myfootnote4">4</a>. Merging the feature branch into the develop branch

![](https://github.com/ONSdigital/sdg-indicators/blob/develop/public/image5.png)

## Use Slack to track your branch builds

If you are on the [SDG workspace](https://ons-sdgs.slack.com) on Slack, you can be notified when your branch build is ready by joining the `#feature-branch-deployment` channel. A message will be posted with the branch details, last commit, and a link to visit the branch.

![](https://imgur.com/s5K5PwY.png)