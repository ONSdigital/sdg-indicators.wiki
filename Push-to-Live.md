This page includes instructions on how to push changes on the staging site to the live production site. This includes pushing changes from the sdg-data repository and the sdg-indicators repository (including publications).

Important: Before you do the push to live, make sure all relevant pull requests submitted to the staging site have been merged in - anything not merged in will be ignored and won't go live. You will need write access for both [sdg-data](https://github.com/ONSdigital/sdg-data) and [sdg-indicators](https://github.com/ONSdigital/sdg-indicators) repositories, which can be added by an admin on the repo 'Settings' > 'Collaborators & Teams' tab.
________________________________________________________________________

## How to push sdg-data to live

1. Go into the [sdg-data](https://github.com/ONSdigital/sdg-data) repository. Make sure branch is 'develop' and click 'new pull request'.

2. You will now be on the ‘Compare changes’ screen. Select master as the ‘base’ (button on the left) and ensure ‘compare’ shows develop (the button on the right). We are pushing develop (staging site) to master (production site) so these selections tell GitHub to update master by merging the changes from the develop branch.

3. You will get a green tick and ‘Able to merge’ message if these branches can be merged and the page heading becomes ‘Open a pull request’.

4. Type ‘Push to Live’ in the title box and then click ‘Create pull request’.
5. Click on the Update Branch button (to the right of the ‘This branch is out-of-date…’ message.)
6. Wait for checks to complete (usually 5-10 minutes but can be longer). While the checks are running you will see messages that the Travis CI build is in progress. Once the checks have completed, the amber dots turn into green ticks and a green ‘Merge’ button will appear. Merge the changes.

![](https://github.com/ONSdigital/sdg-indicators/blob/develop/assets/img/guidance%20push%20to%20live%204.png)
![](https://github.com/ONSdigital/sdg-indicators/blob/develop/assets/img/guidance%20push%20to%20live%205.png)
________________________________________________________________________

## How to push sdg-indcators to live

**If you only want to rebuild the site (not actually making any changes to sdg-indicators repository):**
Go to [Travis-ci.org](https://travis-ci.org/ONSdigital/sdg-indicators) and find the sdg-indicators master branch. Click on `# ... passed` to view the latest build, then click 'Restart build'.

Note: The repo is set up to rebuild automatically every evening (6pm), but this feature can be disabled by going to sdg-indicator [Settings](https://travis-ci.org/ONSdigital/sdg-indicators/settings), and turning off 'Build Pushed Branches'. Manual rebuilds will still succeed. 

**If you have made changes to sdg-indicators and want to push those to the live site:**
Click 'new pull request' in the sdg-indicators repository, then follow steps 2-6 of ‘How to push sdg-data to live’ above, ensuring that you title the pull request ‘Push to Live’.
________________________________________________________________________

## Publications

Publications can be linked to from sdg-indicators/_pages/[publications.md](https://github.com/ONSdigital/sdg-indicators/blob/develop/_pages/publications.md). These changes will appear on the live site when you follow the instructions above: 'How to push sdg-indcators to live'.
