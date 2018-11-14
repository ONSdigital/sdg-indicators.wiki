<table style="border: 1px solid black">
<tr>
<td>
<b>Prerequisites</b>:  Windows 10 (64-bit)  

To complete the Cloning of the UK National Reporting Platform you will need to install Git, Ruby, Python, Windows Subsystem for Linux, Ubuntu App, and Ruby for Linux. You will be prompted to install software as needed whilst progressing through the step-by-step guide below, which may aid understanding of its use, or, alternatively, these can all be installed before.
</td>
</tr>
</table>


<sub> <b>Technical Note:</b> Using the Windows subsystem for Linux is only necessary to run <code>travis encrypt</code> as <a href="https://docs.travis-ci.com/user/encrypting-files/#Caveat">this step errors in Windows</a>

## 1. Create a new github user and [organisation](https://help.github.com/articles/creating-a-new-organization-from-scratch/)

## 2. [_Fork_](https://guides.github.com/activities/forking/) the repositories **(2 minutes)**

Make a fork of [ONSdigital/sdg-data](https://github.com/ONSdigital/sdg-data) (metadata / CSVs), [ONSdigital/sdg-indicators](https://github.com/ONSdigital/sdg-indicators) (layout scripts) and [ONSdigital/sdg-build](https://github.com/ONSdigital/sdg-build) (build scripts) by navigating to each repository, and selecting '**Fork**'.

## 3. Create a local copy of the SDG repositories **(5 minutes)**

Creating a local repository (a copy onto your PC) allows you to run scripts using python which save a lot of time in making bulk changes such as removing the UK's data and metadata.

   - Install [Git](https://git-scm.com/) (select the default editor 'Vim' and the 'Git Bash' terminal when prompted).
   - Open Git Bash (Search for 'Git' using the window key - it's often the 1st option)
     - Edit, to your GitHub username, and run `git config --global user.name "Mona Lisa"`
     - Edit, to your GitHub email, and run `git config --global user.email "email@example.com"`
     - Navigate to area on your PC you would like to save your repository using the `cd` command (e.g. `cd c\users\user`)

To refer to a branch from your current filepath, you can use the cd ./ shortcut (e.g. `cd .\sdg-data` to update the file path to the 'sdg-data' folder in your current location). This is shorthand for typing the entire filepath.
   - Clone the online repositories locally by using git clone in Git Bash with each of the SSH URLs in turn...
     - `git clone git@github.com:{#NAME}/sdg-data.git`
     - `git clone git@github.com:{#NAME}/sdg-indicators.git`
     - `git clone git@github.com:{#NAME}/sdg-build.git`
     - {#NAME} is your GitHub username
   - You can find these by opening each forked repo, clicking the green 'Clone or download' button, and copying the SSH URL. To paste into Git Bash, use **SHIFT + INSERT**.
  
### 4. Making changes to the repositories for your country **(15-30 minutes)**

- If you haven't already, install Python through [Anaconda](https://www.anaconda.com/download/). Now using Python we can run scripts in Git Bash to reset data and metadata.
  - Ensure your working directory is in `sdg-data`
  - Run `cd ./scripts`
  - Run `python3 ./reset_csvs.py`
  - Run `python3 ./reset_metadata.py`

If you have errors using the Git Bash method above, try running the same code in the Anaconda Prompt. If that doesn't work, simply run them manually (they are stored in the 'scripts' folder in sdg-data). Using 'Spyder' will detail any errors that occur in the console output. 

The `sdg-indicators` repository contains [`_config.yml`](https://github.com/ONSdigital/sdg-indicators/blob/develop/_config.yml) and [`_config_prod.yml`](https://github.com/ONSdigital/sdg-indicators/blob/develop/_config_prod.yml) files, which contain various configurations for the website. Some of these settings are country specific. For the three cloned repositories, the following files need to be changed in Notepad.

**SDG-indicators**
- _config.yml + _config_prod.yml
  - title:  change UK to [COUNTRY]
  - remotedatabaseurl:  https://{#NAME}.github.io/sdg-data
  - Jekyll_get_data > json:  https://{#NAME}.github.io/sdg-data/meta/all.json
  - Jekyll_get_data > json:  https://{#NAME}.github.io/sdg-data/headline/all.json
  - Jekyll_get_data > json:  https://{#NAME}.github.io/sdg-data/meta/schema.json
  - Org_name:  [COUNTRY]
  - Country > name:  [COUNTRY]
  - Country > name:  [COUNTRY]
- Clear the Google Analytics UA code ('ga_prod') in _config_prod.yml
- Go to sdg-indicators ‘Settings’ and change the GitHub Pages ‘Source’ to ‘gh-pages’

**SDG-data**
- Travis.yml: Install > Pip install: git+git://github.com/{#NAME}/sdg-build@${SDG_REF} (the SSH URL you cloned it with)

**SDG-build**
- Setup.py:  url= 'https://github.com/{#NAME}/sdg-build'

- Other manual edits (optional)
  - Change [footer.html](https://github.com/ONSdigital/sdg-indicators/blob/develop/_includes/footer.html)
  - Change [favicons](https://github.com/ONSdigital/sdg-indicators/tree/develop/assets/img/favicons) to your country's flag
  - Change the [development disclaimer](https://github.com/ONSdigital/sdg-indicators/blob/develop/_includes/components/dev-disclaimer.html)
  - Various files in the [pages directory](https://github.com/ONSdigital/sdg-indicators/tree/develop/_pages) which fill additional pages using [markdown](https://guides.github.com/features/mastering-markdown/) (e.g. [Publications](https://onsdigital.github.io/sdg-indicators/publications/)) 

Finally (in GitHub), go to 'Settings' and update the GitHub Pages Source for the three repositories
- sdg-data: change 'Source' to gh-pages branch
- sdg-indicators: change 'Source' to gh-pages branch
- sdg-build: change 'Source' to master

### 5. Install [Ruby](https://rubyinstaller.org/) and Gems **(5-10 minutes)**
<sub> Please note <sub>  

If you haven't already, you must install **Ruby** to use the **Jekyll** [_gem_](http://guides.rubygems.org/what-is-a-gem/) which is a static site generator used for hosting the National Reporting Platform on GitHub. There will be two stages to the installation: Basic and MSYS2 (for MSYS2 installation, press Enter to select all options). Once Ruby is installed...

- Change your working directory to your clone of sdg-indicators by running `cd [PATH]/sdg-indicators` (see **Step 3**)
- Run `gem install bundler`
- Run `bundle install`
  - This will install [html proofer](https://github.com/gjtorikian/html-proofer) and [Jekyll](https://jekyllrb.com/) Gems for Ruby

If a gem isn't recognised, try adding Ruby > bin to your Computer's [Environmental Variables](http://www.oxfordmathcenter.com/drupal7/node/13). You can check if a command or gem is recognised using --version.
- For example, `git --version` will show the version of git currently being used by the Git Bash console

### 6. Set up [Travis](https://travis-ci.org/) [Part 1]
We use Travis as a continuous integration service to run tests on the code each time a change to the NRP is made and to ensure these tests successfully run.

- [Sign in to Travis CI](https://travis-ci.org/auth) with your GitHub account, accepting the GitHub [access permissions confirmation](https://docs.travis-ci.com/user/github-oauth-scopes).
  - Go to your [profile page](https://travis-ci.org/profile)
  - Grant Travis access to your organisation
  - Enable Travis CI builds for your fork of the `sdg-indicators` and `sdg-data` repositories. 
    - For `sdg-data` go the the Travis settings and limit concurrent jobs to `1`

We use [SSH keys](https://help.ubuntu.com/community/SSH/OpenSSH/Keys), instead of passwords, to authenticate and securely transfer the website files from Travis back to GitHub, or to a production web server. You need to generate a separate key pair for each deployment (staging and production).

***

 **Repeat these steps for `sdg-indicators` and `sdg-data`:**

- Open Git Bash and change directory to scripts/deploy
  - Run `cd scripts/deploy`  

 **A)**  Edit and run `ssh-keygen -t rsa -b 4096 -C "your_email@example.com"`.This creates a new ssh key, using the provided email as a label:   
```
Generating public/private rsa key pair.
```
**B)**  When you're prompted to "Enter a file in which to save the key" you should not accept the default is the file name. For our staging site we call it `deploy_key_ds` and for live we call it `deploy_key`:  
```
Enter a file in which to save the key (/c/Users/you/.ssh/id_rsa):deploy_key_ds
```
**C)**  At the prompt, type a secure passphrase:  
```
Enter passphrase (empty for no passphrase): [Type a passphrase]
Enter same passphrase again: [Type passphrase again]
```
Repeat from step **A)** changing the file name at step **B)**

You will then end up with a pair of public (`.pub`) and private keys for `deploy_key` and `deploy_key_ds`. Be very careful with the private key! If it accidentally ends up in the GitHub repository then revoke access and create a new pair.

Now we are going to Tar our private keys together, ready for encryption, and delete the originals:

- Run `tar cvf keys.tar deploy_key deploy_key_ds`
- Run `rm deploy_key deploy_key_ds`

### &#8634;

***

The next step, encrypting the Tar file, requires us to install and use the Linux Subsystem for Windows.

### 7. Install Linux Subsystem for Windows

- Go to Control Panel > Programs > Turn Windows Features On Or Off. Enable the “Windows Subsystem for Linux” option in the list, and then click the “OK” button.
  - Click “Restart now” when you’re prompted to restart your computer. The feature won’t work until you reboot.
- After your computer restarts, open the Microsoft Store from the Start menu, and search for and install “Unbuntu"
- Launch the Unbuntu environment
  - Enter a UNIX username and password
  - These don’t have to match your Windows username and password, but will be used within the Linux environment

### 8. Install Ruby on Unbuntu
- Run `sudo apt-get install software-properties-common`
- Run `sudo apt-add-repository ppa:brightbox/ruby-ng`
- Run `sudo apt-get update`
- Run `sudo apt-get install build-essential ruby2.4 ruby2.4-dev`

### 9. Set up [Travis](https://travis-ci.org/) [Part 2]

- In Unbuntu install Travis gem
  - Run `gem install travis` 
- Run `travis login`
  - Enter your Github username and password

***

**Repeat these steps for `sdg-indicators` and `sdg-data`:**
- Change directory to your repository scripts/deploy/ folder
  - Run `cd /mnt/c/Users/[User]/sdg-[indicators/data]/scripts/deploy`
- Run `travis encrypt-file keys.tar`
  - This will paste a line of code to your screen that looks like: 

```
openssl aes-256-cbc -K $encrypted_XXXXXXXXXXXX_key -iv $encrypted_XXXXXXXXXXXX_iv -in keys.enc -out keys.tar -d
```
  - Note down the names of the `_key` and `_iv` variables and replace the versions in [scripts/deploy/deploy_staging.sh](https://github.com/ONSdigital/sdg-indicators/blob/develop/scripts/deploy/deploy_staging.sh), and [scripts/deploy/deploy.sh](https://github.com/ONSdigital/sdg-indicators/blob/develop/scripts/deploy/deploy.sh) for both sdg-indicators and sdg-data.

At this point we need to create two new repositories which will be used to host your public site.
- Using Github [Create a new repository](https://help.github.com/articles/create-a-repo/) in your organisation for your public site HTML, called sustainabledevelopment-[Country].github.io, and another for data, called sdg-data-pub.
  -  Initialize this repository with a README file (make sure to commit the file)
- For a production site you need to [set an environment variable](https://docs.travis-ci.com/user/environment-variables/#Defining-Variables-in-Repository-Settings) in the [Travis](https://travis-ci.org/) settings with the location of your production site. 
  - This variable must be called `TARGET_REPO` and its value is the location of a git repository (SSH URL).
    - `TARGET_REPO` for `sdg-indicators` &#8594; sustainabledevelopment-[Country].github.io SSH URL
    - `TARGET_REPO` for `sdg-data` &#8594; sdg-data-pub SSH URL
- Place the **public** (`.pub`) key text (`deploy_key_ds.pub` above) into the target repository for both the staging and public repository. 
  - You can follow this guide from [GitHub on deploy keys](https://developer.github.com/v3/guides/managing-deploy-keys/#deploy-keys).

### &#8634;

***

### 10. `Stage`, `Commit`, and `Push` changes to Github (staging/develop site)

Remember you will need to `stage`, `commit` and `push` these changes to your remote branches on GitHub for others to view them. You will need to do this for both repositories.

- To stage your changes run one of the options below in Git Bash
  - `git add -A` stages All
  - `git add .` stages new and modified, without deleted
  - `git add -u` stages modified and deleted, without new
- To commit your changes edit and run `git commit -m "Commit message"`
- To push your changes run `git push`

You should now be able to see all of your changes online in your GitHub repository and staging website (`https://[UserName/OrgName].github.io/sdg-indicators/`)

### 11. Pushing to Public/Production Site

To deploy to production from staging we want to merge the `develop` branch into `master`. This process need to be completed for both `sdg-indicators` and `sdg-data`:

1. From the front page make sure you have `develop` selected and choose ["New Pull Request"](img/deploy01.JPG). 

2. Ensure the [base fork](img/deploy02.JPG) is your repository:

3. [Change base branch](img/deploy03.JPG) to **master**

4. Now [create a new pull request](img/deploy04.JPG)

5. Because master has merge commits we need to add those onto develop before we can merge. Click the ["Update Branch"](img/deploy06.JPG) button

6. Wait for checks to complete and then click [merge](img/deploy08.JPG)

