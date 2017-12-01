If you need to change parts of the website on the live site but don't want to release everything that's on develop, you can do what is known as a [**"hotfix"**](https://danielkummer.github.io/git-flow-cheatsheet/), or a "patch". We won't be using a full git-flow workflow, but this is the inspiration.

## Open the Master Branch

1. Go to the [front page for the repository](https://github.com/datasciencecampus/sdg-indicators)
2. Click the branch dropdown and select ["master"](https://github.com/datasciencecampus/sdg-indicators/tree/master)

**IMPORTANT** You must make sure you are on **master**.

## Make your changes

Now that you're in the master branch you can [edit the files](https://github.com/datasciencecampus/sdg-indicators/edit/master/_pages/faq.md) in the `_pages` directory as normal. DO NOT CLICK COMMIT JUST YET.

![Edit the page](img/hotfix02.jpg)

Make sure that the option "Create a **new branch** for this commit and start a pull request." is selected. Branch protections should prevent you accidentally pushing directly to master. 

Once you're happy all looks well, write an informative message and click "Commit". This will automatically create a pull request.

## Creating the pull request

After you click commit it will take you to a new pull request screen. You can update your message. Check that it's merging onto the master branch and click the "Create pull request" button.

![Create the pull request](img/hotfix03.jpg)

## Complete merge

Once the pull request is submitted it will have to pass build checks like any other. Once checks are passed you can merge the changes onto the master branch. Once on the master branch the live site will be built and redeployed with your new changes in. These changes must be merged back in to the develop branch, this currently happens by default next time the staging site is released.

