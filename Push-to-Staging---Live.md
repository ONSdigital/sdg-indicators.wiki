# How to Push to Staging
## This will push all data and metadata to the [Staging](https://onsdigital.github.io/sdg-indicators/) site. Note that changes can take 1-2 days to appear on the NRP.
1. Go into the [sdg-data](https://github.com/ONSdigital/sdg-data) repository, make sure ‘Branch: ’ shows develop and then click on New pull request 
2. You will now be on the ‘Compare changes’ screen. Select master as the ‘base’ (button on the left) and ensure ‘compare’ shows develop (the button on the right). We are pushing develop (staging site) to master (production site) so these selections tell GitHub to update master by merging the changes from the develop branch.
3. You will get a green tick and ‘Able to merge’ message if these branches can be merged and the page heading becomes ‘Open a pull request’.
4. Type ‘Push to Staging’ in the title box and then click ‘Create pull request’.
5. Click on the Update Branch button (to the right of the ‘This branch is out-of-date…’ message.
6. Wait for checks to complete (5-10 minutes). While the checks are running you will see messages that the Travis CI build is in progress. Once the checks have completed, the amber dots turn into green ticks and a green ‘Merge’ button will appear. Merge the changes.

# How to Push to Live
## This will push all data and metadata to the [Live](https://sustainabledevelopment-uk.github.io/) site. Note that changes can take 1-2 days to appear on the NRP.
1.	Go to [Travis-ci.org](https://travis-ci.org/ONSdigital/sdg-indicators) and find the sdg-indicators branch. If the most recent commit is ‘Push to Live’ and it passed, then click ‘Restart Build’ and you’re done. If this isn’t the case, then follow the steps below.
 
2.	Go to [sdg-indicators](https://github.com/ONSdigital/sdg-indicators), and make sure ‘Branch: ’ button shows develop. Add/delete an empty line at the bottom of [Readme.md](https://github.com/onsdigital/sdg-indicators/edit/develop/README.md) and merge this change to the develop branch. Develop is now a change ahead of master, allowing you to merge them.
3.	Click on New pull request, then follow steps 2-6 of ‘Push to Staging’ above, ensuring that you title the pull request ‘Push to Live’ rather than ‘Push to Staging’.
