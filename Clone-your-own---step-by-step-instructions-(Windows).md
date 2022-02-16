## Steps
1. Create a new GitHub user and organisation **(5 minutes)**
2. Fork the repositories **(1-2 minutes)**
3. Create a local copy of the SDG repositories **(5 minutes)**
4. Making changes to the repositories for your country **(10-20 minutes)**
5. Install Ruby and Gems **(5-10 minutes)** - *IF NOT INSTALLED*
6. Install Linux Subsystem **(5 minutes)** - *IF NOT INSTALLED*
7. Install Ruby on Unbuntu  **(10 minutes)** - *IF NOT INSTALLED*
8. Set up Travis - part 1: activate forked repositories **(5 minutes)**
9. Set up Travis - part 2: generate deploy keys **(10-20 minutes)**
10. Set up Travis - part 3: uploading deploy keys **(5-10 minutes)**
11. Set up Travis - part 4: set up live/production site **(5-15 minutes)**
12. Stage, Commit, and Push changes to Github **(5 minutes)**

_______________

<table style="border: 1px solid black">
<tr>
<td>
<b>Prerequisites</b>:  Windows 10 (64-bit)  

To complete the Cloning of the UK National Reporting Platform you will need to install Git, Ruby, Python, Windows Subsystem for Linux, Ubuntu App, and Ruby for Linux. You will be prompted to install software as needed whilst progressing through the step-by-step guide below, which may aid understanding of its use, or, alternatively, these can all be installed before.

**Note**: If you are using a Virtual Machine (VM), it is recommended to have Windows 10 / Windows Server 2019, in order to install the Linux Subsystem.

</td>
</tr>
</table>

<sub> <b>Technical Note:</b> Using the Windows subsystem for Linux is only necessary to run <code>travis encrypt</code> as <a href="https://docs.travis-ci.com/user/encrypting-files/#Caveat">this step errors in Windows</a>

## 1. Create a new GitHub user and [organisation](https://help.github.com/articles/creating-a-new-organization-from-scratch/) **(5 minutes)**

## 2. [_Fork_](https://guides.github.com/activities/forking/) the repositories **(1-2 minutes)**

Make a fork of [ONSdigital/sdg-data](https://github.com/ONSdigital/sdg-data) (metadata / CSVs), [ONSdigital/sdg-indicators](https://github.com/ONSdigital/sdg-indicators) (layout scripts) and [ONSdigital/sdg-build](https://github.com/ONSdigital/sdg-build) (build scripts) by navigating to each repository, and selecting '**Fork**'.

In GitHub, go to the 'Settings' tab in the forked repo, and scroll down to the 'GitHub Pages' section. Update the 'Source' option for the three repositories as follows:
- sdg-data: change 'Source' to gh-pages branch
- sdg-indicators: change 'Source' to gh-pages branch
- sdg-build: change 'Source' to master

## 3. Create a local copy of the SDG repositories **(5 minutes)**

Creating a local repository (a copy onto your PC) allows you to run scripts using python which save a lot of time in making bulk changes such as removing the UK's data and metadata.

   - Install [Git](https://git-scm.com/) (select the default editor 'Vim' and the 'Git Bash' terminal when prompted).
   - Open Git Bash (Search for 'Git' using the window key - it's often the 1st option)
     - Run `git config --global user.name "XXXX"`, where XXXX is your GitHub username.
     - Run `git config --global user.email "XXXX"` where XXXX is the email you used to set up your GitHub account.
     - Navigate to area on your PC you would like to save your repository using the `cd` command (e.g. `cd c\users\user`)

To refer to a branch from your current filepath, you can use the cd ./ shortcut (e.g. `cd .\sdg-data` to update the file path to the 'sdg-data' folder in your current location). This is shorthand for typing the entire filepath.
   - Clone the online repositories locally by using git clone in Git Bash with each of the SSH URLs in turn...
     - `git clone git@github.com:{#NAME}/sdg-data.git`
     - `git clone git@github.com:{#NAME}/sdg-indicators.git`
     - `git clone git@github.com:{#NAME}/sdg-build.git`
     - {#NAME} is your GitHub username
   - You can find these by opening each forked repo, clicking the green 'Clone or download' button, and copying the SSH URL. To paste into Git Bash, use **SHIFT + INSERT**.
   - **Note**: you might get the error "fatal: Could not read from remote repository" - this can occur if you are using a VM. Resolve the problem by using the **HTTPS URL** instead of the **SSH URL** from the 'Clone or download' button. Before running `git clone ...` you will need to set the proxies as follows:
     - `git config --global http.proxy http://10.173.132.9:8080`
     - `git config --global https.proxy http://10.173.132.9:8080`

## 4. Making changes to the repositories for your country **(10-20 minutes)**

- If you haven't already, install Python through [Anaconda](https://www.anaconda.com/download/). Now using Python we can run scripts *in Git Bash* to reset data and metadata.
  - Ensure your working directory is in `sdg-data`
  - Run `cd ./scripts`
  - Run `python3 ./reset_csvs.py` OR `python ./reset_csvs.py`
  - Run `python3 ./reset_metadata.py` OR `python ./reset_csvs.py`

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
  - Country > adjective:  [COUNTRY]
- Clear the Google Analytics UA code ('ga_prod') in _config_prod.yml
- Go to the sdg-indicators repo on GitHub, navigate to the ‘Settings’ tab and change the GitHub Pages ‘Source’ section to ‘gh-pages’

**SDG-data**
- .travis.yml: Install > Pip install: git+git://github.com/{#NAME}/sdg-build@${SDG_REF}
**Note: this is the SSH / HTTPS URL you cloned it with in Step 3

**SDG-build**
- setup.py:  url= 'https://github.com/{#NAME}/sdg-build'

**Other manual edits (optional)**
  - Change footer in [sdg-indicators/_includes/footer.html](https://github.com/ONSdigital/sdg-indicators/blob/develop/_includes/footer.html)
  - Change favicons to your country's flag in [sdg-indicators/assets/img/favicons](https://github.com/ONSdigital/sdg-indicators/tree/develop/assets/img/favicons) 
  - Change the development disclaimer in [/sdg-indicators/_includes/components/dev-disclaimer.html](https://github.com/ONSdigital/sdg-indicators/blob/develop/_includes/components/dev-disclaimer.html)
  - There are various files in the [_pages directory](https://github.com/ONSdigital/sdg-indicators/tree/develop/_pages) of sdg-indicators which you may wish to update using [markdown](https://guides.github.com/features/mastering-markdown/) (e.g. [Publications](https://onsdigital.github.io/sdg-indicators/publications/)) 

## 5. Install [Ruby](https://rubyinstaller.org/) and Gems **(5-10 minutes)**

If you already have Ruby installed, skip this step.

You must install **Ruby** to use the **Jekyll** [_gem_](http://guides.rubygems.org/what-is-a-gem/) which is a static site generator used for hosting the National Reporting Platform on GitHub. There will be two stages to the installation: Basic and MSYS2 (for MSYS2 installation, press Enter to select all options). Once Ruby is installed, open the Ruby Command Prompt...

- Change your working directory in Git Bash to your clone of sdg-indicators by running `cd [PATH]/sdg-indicators` (see **Step 3**)
- Run `gem install bundler`
- Run `bundle install` - this will install [html proofer](https://github.com/gjtorikian/html-proofer) and [Jekyll](https://jekyllrb.com/) Gems for Ruby

**Note**: If you're using a VM, or encountering errors, try these alternate instructions...

- Run `gem install bundler`
- Specify the proxy with `gem install --http-proxy http://proxy.dsc.dmz:8080 bundler`
- Open [sdg-indicators/Gemfile](https://github.com/ONSDigital/sdg-indicators/blob/develop/Gemfile) and change the source https://rubygems.org to http://rubygems.org
- Enter `http_proxy=http://proxy.dsc.dmz:8080 bundle install` in the Ruby Command Prompt

If a gem isn't recognised, try adding Ruby > bin to your Computer's [Environmental Variables](http://www.oxfordmathcenter.com/drupal7/node/13). You can check if a command or gem is recognised using --version.
- For example, `git --version` will show the version of git currently being used by the Git Bash console

## 6. Install Linux Subsystem for Windows **(5 minutes)**

If you already have Linux for Windows, skip this step. If you are using a VM, it is recommended to have Windows 10 / Windows Server 2019, in order to install the Linux Subsystem.

- Go to Control Panel > Programs > Turn Windows Features On Or Off. Enable the “Windows Subsystem for Linux” option in the list, and then click the “OK” button.
  - Click “Restart now” when you’re prompted to restart your computer. The feature won’t work until you reboot.
- After your computer restarts, open the Microsoft Store from the Start menu, and search for and install “Unbuntu"
- Launch the Unbuntu environment
  - Enter a UNIX username and password
  - These don’t have to match your Windows username and password, but will be used within the Linux environment

**Note**: On a VM, you may not have access to the Windows Store unless you're using Windows 10. If this is the case, you can install Ubuntu [here](https://docs.microsoft.com/en-us/windows/wsl/install-manual).

## 7. Install Ruby on Unbuntu  **(10 minutes)**

If you already have Ruby on Ubuntu, skip this step.

- Open Ubuntu
- Run `sudo apt-get install software-properties-common`
- Run `sudo apt-add-repository ppa:brightbox/ruby-ng`
- Run `sudo apt-get update`
- Run `sudo apt-get install build-essential ruby2.4 ruby2.4-dev`

**Note**: If you encounter errors or are using a VM, first set the Proxy and then add the repository using a slightly different command (sudo -E) to preserve the environment...

- Open Ubuntu
- Run `sudo apt-get install software-properties-common`
- Run `export http_proxy=http://proxy.dsc.dmz:8080`
- Run `export https_proxy=https://proxy.dsc.dmz:8080`
- Run `sudo -E apt-add-repository ppa:brightbox/ruby-ng`
- Run `sudo -E apt-get update`
- Run `sudo -E apt-get install build-essential ruby2.4 ruby2.4-dev`

## 8. Set up [Travis](https://travis-ci.org/) - part 1: activate forked repositories **(5 minutes)**

We use Travis as a continuous integration service to run tests on the code each time a change to the NRP is made and to ensure these tests successfully run.

- [Sign in to Travis CI](https://travis-ci.org/auth) with your GitHub account, accepting the GitHub [access permissions confirmation](https://docs.travis-ci.com/user/github-oauth-scopes).
  - Go to your [profile page](https://travis-ci.org/profile)
  - Grant Travis access to your organisation
  - Enable Travis CI builds for your fork of the `sdg-indicators` and `sdg-data` repositories by clicking the toggle next to your forked repo. If you don't see them yet, click 'Sync with GitHub' and they should appear.
  - For `sdg-data` go to the the Travis settings and limit 'concurrent jobs' to `1`

## 9. Set up [Travis](https://travis-ci.org/) - part 2: generate deploy keys **(10-20 minutes)**

We use [SSH keys](https://help.ubuntu.com/community/SSH/OpenSSH/Keys), instead of passwords, to authenticate and securely transfer the website files from Travis back to GitHub, or to a production web server. You need to generate a separate deploy key pair for each deployment (preview/staging and live/production).

__________

Here is an overview of the deploy keys you will produce...

**Sdg-data deploy keys**
* deploy_key_ds.pub – copy this public (.pub) key for the staging site (_ds) into Settings > Deploy keys of {#USER}/sdg-data (**Step 9**)
* deploy_key_ds + deploy_key – merge these private keys into a single private key, encode (.enc) and delete the original. Save one .enc file in scripts/deploy of {#USER}/sdg-data and the other in the root of {#USER}/sdg-data (**Step 10**)
* deploy_key.pub – copy this public (.pub) key for the live site into Settings > Deploy keys of sustainabledevelopment-{#USER}/sdg-data-pub (**Step 11**)

**Sdg-indicators deploy keys**
* deploy_key_ds.pub – copy this public (.pub) key for the staging site (_ds) into Settings > Deploy keys of {#USER}/sdg-indicators (**Step 9**)
* deploy_key_ds + deploy_key – merge these into a single key, encode (.enc) and delete the original. Save one .enc file in scripts/deploy of {#USER}/sdg-indicators and the other in the root of {#USER}/sdg-indicators (**Step 10**)
* deploy_key.pub – copy this public (.pub) key for the live site into Settings > Deploy keys of sustainabledevelopment-{#USER}/sustainabledevelopment-germany.github.io (**Step 11**)


**Sdg-build deploy keys**
* No keys required

__________

To generate these keys, perform these steps in your local clone of `sdg-data`:

1. Open Git Bash and change directory to scripts/deploy - `cd ./scripts/deploy`

2. Edit and run `ssh-keygen -t rsa -b 4096 -C "your_email@example.com"`. Ensure that this matches your GitHub email exactly. This creates a new SSH key, and you will see the following message:   
```
Generating public/private rsa key pair.
```
3. When you're prompted to "Enter a file in which to save the key" you should not accept the default is the file name. For our test/staging site we call it `deploy_key_ds` and for live/production we call it `deploy_key`. You will save each of these in scripts/deploy. Begin by typing deploy_key_ds when prompted:
```
Enter a file in which to save the key (/c/Users/you/.ssh/id_rsa): `deploy_key_ds`
```
4. At the password prompt, press ENTER twice to proceed. You can enter a password, but this is not required.
```
Enter passphrase (empty for no passphrase):
Enter same passphrase again:
```
5. You need to add deploy_key_ds.pub to your GitHub account. Copy it using the Git Bash terminal:
- `clip < [#PATH]/deploy_key_ds.pub` or just open the file in notepad and copy it manually
Open Github 'Settings' for this repo (sdg-data/sdg-indicators) and go to 'SSH and GPG keys'.
- Add a new SSH key, and then paste the key into the textbox. Be sure to 'Allow write access'. If it says '**...RSA PRIVATE KEY**' then do not save it - you have copied the private key by mistake. Otherwise, save the SSH key as 'Deploy Key'. It will turn green once you start making changes through Travis.

6. When this has completed, repeat the process from stage 2, simply changing `deploy_key_ds` to `deploy_key`. you can save time by pressing the UP arrow on your keyboard to revisit previous commands.

You now have a pair of public (`.pub`) and private keys for `deploy_key` and `deploy_key_ds` for one of the repos! Be careful with the private key. If it accidentally ends up in the GitHub repository then revoke access and create a new pair.

Now we are going to tar our private keys together, ready for encryption, and delete the originals:

- Run `tar cvf keys.tar deploy_key deploy_key_ds` to join your two private keys together
- Run `rm deploy_key deploy_key_ds` to delete the two original private keys

Finally, you must repeat this entire process from stage 1 for `sdg-indicators`, updating the directory accordingly.

### &#8634;

***

The next step, encrypting the tar file, requires us to use the Linux Subsystem for Windows and Ubuntu (**Steps 6 + 7**).

## 10. Set up [Travis](https://travis-ci.org/) - part 3: uploading deploy keys **(5-10 minutes)**

- In Unbuntu install Travis gem - `gem install travis` 
- Run `travis login`, and enter your Github username and password

**Note**: For a VM, instead open Ubuntu and use...

- `sudo gem install –http-proxy http://proxy.dsc.dmz:8080 travis`
- `https_proxy=http://proxy.dsc.dmz:8080 travis login`

***

To generate these keys, repeat these steps in your local clone of `sdg-indicators` and `sdg-data`. Note that Ubuntu uses `cd /mnt/c/ ...` to define the file path:

1. Change directory to the **sdg-data** scripts/deploy folder, and run `cd /mnt/c/Users/[User]/**sdg-data**/scripts/deploy`
2. Run `travis encrypt-file keys.tar --add` (or for a VM, `https_proxy=http://proxy.dsc.dmz:8080 travis encrypt -file keys.tar --add`).

This will generate your encrypted key, and you will get an output which looks like this (where 'XXXXXXXXXXXX' is your unique key identifier code):

*openssl aes-256-cbc -K $encrypted_XXXXXXXXXXXX_key -iv $encrypted_XXXXXXXXXXXX_iv -in keys.enc -out keys.tar -d*

**Note**: If using a VM, you may have to navigate to config.yml or _travis.yml to find the unique key identifier code (it will have been added automatically).

3. Copy the key identifier code (XXXXXXXXXXXX) and replace the code in the following files...
  - scripts/deploy/deploy_staging.sh
  - scripts/deploy/deploy.sh
4. Run `rm keys.tar` to delete the unencrypted key !
5. Check that `keys.tar.enc` is saved in scripts/deploy, and also copy a version to the repository root (e.g. sdg-data/).
5. Repeat from Step 1, changing the directory to **sdg-indicators**

## 11. Set up [Travis](https://travis-ci.org/) - part 4: set up live/production site **(5-15 minutes)**

1. Create two new repositories which will be used to host your live/production site. Go to Github, and create a new organisation with the name: **sustainabledevelopment-[Country]**.
2. Next, create two [new repositories](https://help.github.com/articles/create-a-repo/), being sure to 'initialize this repository with a README file' when prompted...
  - **sustainabledevelopment-[Country].github.io** (the live equivalent of sdg-indicators)
  - **sdg-data-pub** (the live equivalent of sdg-data)
3. After each repo is created, copy its SSH URL - you can find this by clicking the green 'Clone or download' button in the repository root page, and selecting 'SSH' (**see Step 3**) - and then go to the [Travis](https://travis-ci.org/) Settings of the corresponding repo (sdg-data/sdg-indicators).
4. [Set an environmental variable](https://docs.travis-ci.com/user/environment-variables/#Defining-Variables-in-Repository-Settings) with the SSH URL of your production site. Call this variable `TARGET_REPO`, and make the value the SSH URL of its corresponding live repository.
  - `TARGET_REPO` value for `sdg-indicators`: sustainabledevelopment-[Country].github.io **SSH URL**
  - `TARGET_REPO` value for `sdg-data`: sdg-data-pub **SSH URL**
5. You need to add deploy_key.pub to your GitHub account (**see Step 9**). Open the corresponding repo in Git Bash, and copy it using:
- `clip < [#PATH]/deploy_key.pub` or just open the file in notepad and copy it manually
Open Github 'Settings' for this repo (sustainabledevelopment-[Country]/sdg-data-pub) and go to 'SSH and GPG keys'. Add a new SSH key, and then paste the key into the textbox. If it says '...RSA PRIVATE KEY' then do not save it - you have copied the private key by mistake. Otherwise, save the SSH key as 'Deploy Key'. It will turn green once you start making changes through Travis.

Test/staging repos use `deploy_key_ds.pub`
Live/production repos use `deploy_key.pub`

>> [**Guidance on deploy keys**](https://developer.github.com/v3/guides/managing-deploy-keys/#deploy-keys)

### &#8634;

***

## 12. Stage, Commit, and Push changes to Github **(5 minutes)**

Remember you will need to `stage`, `commit` and `push` these changes to your remote branches on GitHub for others to view them. Do this for sdg-data, sdg-indicators, and sdg-build.

- To stage your changes run one of the options below in Git Bash
  - `git status` - optional, but shows you the changes that have been made to that repo
  - `git add -A` stages all of the above changes
  - `git add .` stages new and modified, without deleted
  - `git add -u` stages modified and deleted, without new
- To commit your changes edit and run `git commit -m "Commit message"`
- To push your changes run `git push` (you may have to use `git push -f` the first time).

Congratulations! You should now be able to see all of your changes online in your GitHub repository and staging website (`https://[UserName/OrgName].github.io/sdg-indicators/`). your deploy keys in sdg-data should have turned green.

To deploy to live/production from test/staging we want to merge the `develop` branch into `master`. This process need to be completed for both `sdg-indicators` and `sdg-data`:

1. From the front page make sure you have `develop` selected and choose ["New Pull Request"](img/deploy01.JPG). 

2. Ensure the [base fork](img/deploy02.JPG) is your repository:

3. [Change base branch](img/deploy03.JPG) to **master**

4. Now [create a new pull request](img/deploy04.JPG)

5. Because master has merge commits we need to add those onto develop before we can merge. Click the ["Update Branch"](img/deploy06.JPG) button

6. Wait for checks to complete and then click [merge](img/deploy08.JPG)

