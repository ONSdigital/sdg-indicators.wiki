Instructions on how to push changes to the Live/Production site.
1. **How to Push to Staging** - https://onsdigital.github.io/sdg-indicators/
2. **How to Push to Live** - https://sustainabledevelopment-uk.github.io/

________________________________________________________________________

# How to Push to Staging

Changes to the develop branch of [sdg-data](https://github.com/ONSdigital/sdg-data) will appear on the [Staging](https://onsdigital.github.io/sdg-indicators/) site after a delay of 10 minutes to several hours. If no changes are visible after 1 day, try clearing your browser cache.

# How to Push to Live

1. Go into the [sdg-data](https://github.com/ONSdigital/sdg-data) repository. Make sure branch is 'develop' and click 'new pull request'.

![](https://github.com/ONSdigital/sdg-indicators/blob/develop/assets/img/guidance%20push%20to%20live%201.png)

2. You will now be on the ‘Compare changes’ screen. Select master as the ‘base’ (button on the left) and ensure ‘compare’ shows develop (the button on the right). We are pushing develop (staging site) to master (production site) so these selections tell GitHub to update master by merging the changes from the develop branch.

![](https://github.com/ONSdigital/sdg-indicators/blob/develop/assets/img/guidance%20push%20to%20live%202.png)

3. You will get a green tick and ‘Able to merge’ message if these branches can be merged and the page heading becomes ‘Open a pull request’.

![](https://github.com/ONSdigital/sdg-indicators/blob/develop/assets/img/guidance%20push%20to%20live%203.png)

4. Type ‘Push to Live’ in the title box and then click ‘Create pull request’.
5. Click on the Update Branch button (to the right of the ‘This branch is out-of-date…’ message.
6. Wait for checks to complete (5-10 minutes). While the checks are running you will see messages that the Travis CI build is in progress. Once the checks have completed, the amber dots turn into green ticks and a green ‘Merge’ button will appear. Merge the changes.

![](https://github.com/ONSdigital/sdg-indicators/blob/develop/assets/img/guidance%20push%20to%20live%204.png)
![](https://github.com/ONSdigital/sdg-indicators/blob/develop/assets/img/guidance%20push%20to%20live%205.png)
________________________________________________________________________

Changes to the master branch of [sdg-data](https://github.com/ONSdigital/sdg-data) will appear on the [Live](https://sustainabledevelopment-uk.github.io/) site after a delay of 10 minutes to several hours. If no changes are visible after 1 day, proceed to the instructions below. 

1.	Go to [Travis-ci.org](https://travis-ci.org/ONSdigital/sdg-indicators) and find the sdg-indicators branch. If the most recent commit is ‘Push to Live’ and it passed, then click ‘Restart Build’ and the live site will rebuild. If this isn’t the case, then follow the steps below.
Note: The repo is set up to rebuild automatically every evening (6pm), but this feature can be disabled by going to sdg-indicator [Settings](https://travis-ci.org/ONSdigital/sdg-indicators/settings), and turning off 'Build Pushed Branches'. Manual rebuilds will still succeed. 

![](https://github.com/ONSdigital/sdg-indicators/blob/develop/assets/img/guidance%20push%20to%20live%206.png)

2.	Go to [sdg-indicators](https://github.com/ONSdigital/sdg-indicators), and make sure branch is 'develop'. Add/delete an empty line at the bottom of [Readme.md](https://github.com/onsdigital/sdg-indicators/edit/develop/README.md) and merge this change to the develop branch. Develop is now a change ahead of master, allowing you to merge them.
3.	Click 'new pull request', then follow steps 2-6 of ‘Push to Staging’ below, ensuring that you title the pull request ‘Push to Live’ rather than ‘Push to Staging’.