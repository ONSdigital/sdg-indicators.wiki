# Feature branches
## What is a feature branch?
A feature branch is a branch dedicated to a single feature and only work relating to this single feature is carried out on the branch
## Why use feature branches?
In the past we have used the staging site to test features before pushing them to the live site, using feature branches to test these features will mean that we are following best practice but there are also other advantages:

* We don’t have to wait for all features that are being tested on the staging site to be ready so that we can push to live
* All work relating to one feature is isolated from all other feature work and the main branch
* When merging the feature branch into the develop branch (staging site) commits can be squashed and merged making the commit history of the develop branch cleaner and easier to follow
* Less chance of incorrect code/data being pushed to the live site as the feature should be more thoroughly checked/tested

## How do you use a feature branch?
### Creating a new feature branch<sup>[1](#myfootnote1)</sup>
1. Go to the repository that you wish to make changes to
2. Click the drop-down button as if you were going to change to a different branch, type the name of the branch you want to create and click 'Create branch: ...'

### Making changes to the feature branch<sup>[2](#myfootnote2)</sup>
Whenever you want to make changes relating to this feature, make sure you're on the correct feature branch 

### Viewing the built feature branch<sup>[3](#myfootnote3)</sup>
Once you have made some changes to the feature branch, a new version of the NRP will be built [here](http://sdg.mango-solutions.com/) where you can view and test your changes

### Testing changes to the feature branch<sup>[4](#myfootnote4)</sup>

* If you have uploaded data make sure that it appearing as it should
* If you have made changes to code test all aspects of the site that you expect to have changed
* Use CTRL+SHIFT+I to inspect the web page to make sure no errors are being generated with the code

### Merging the feature branch into the develop branch<sup>[5](#myfootnote5)</sup>
Once you are happing that your new feature is fully working and not producing any errors, create a pull request to merge your feature branch to the develop branch:
1. Go to the base of the repository and click ‘New pull request’
2. Make sure that the base branch is set to ‘develop’ and the compare branch is set to your feature branch and click ‘Create pull request’
3. Check that the Travis checks have passed and then wait for someone to review your pull request (please note that even though you can merge the pull request without approval, please try not to do so unless it is urgent). Once someone has approved your changes the 'Merge pull request' button will turn green.
4. Instead of clicking ‘Merge pull request’, select ‘Squash and merge’ from the drop-down menu (using squash and merge means that all of the commits will come under ‘Test search (#2901)’ in the develop branch history)
5. Once you have successfully merged and closed the feature branch to the develop branch, delete the feature branch

**note: please don’t use squash and merge when pushing the develop branch to the master branch as we need to keep all of the history for that branch**

### Merging the develop branch into the master branch
Once your feature is on the develop branch i.e. visible on the staging site, carry out some final checks then push to the master branch (to live) as you usually would.

## Example
<a name="myfootnote1">1</a>. Creating a new feature branch
 
![alt text ](https://github.com/ONSdigital/sdg-indicators/blob/develop/public/image1.png)

<a name="myfootnote2">2</a>. Making changes to the feature branch 

![](https://github.com/ONSdigital/sdg-indicators/blob/develop/public/image2.png)

<a name="myfootnote3">3</a>. Viewing the built feature branch

![](https://github.com/ONSdigital/sdg-indicators/blob/develop/public/image3.png)

<a name="myfootnote4">4</a>. Testing changes to the feature branch

image
<a name="myfootnote5">5</a>. Merging the feature branch into the develop branch

![](https://github.com/ONSdigital/sdg-indicators/blob/develop/public/image5.png)