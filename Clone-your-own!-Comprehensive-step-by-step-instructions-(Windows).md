**Prerequisites**:  Windows 10 (64-bit)  

To complete the Cloning of the UK National Reporting Platform you will need to install Git, Ruby, Python, Windows Subsystem for Linux, Ubuntu App, and Ruby for Linux. You will be prompted to install software as needed whilst progressing through the step-by-step guide below, which may aid understanding of its use, or, alternatively, these can all be installed before.

<sub> <b>Technical Note:</b> Using the Windows subsystem for Linux is only necessary to run <code>travis encrypt</code> as <a href="https://docs.travis-ci.com/user/encrypting-files/#Caveat">this step errors in Windows</a>

## 1. Create a new github user and [organisation](https://help.github.com/articles/creating-a-new-organization-from-scratch/)
## 2. [_Fork_](https://guides.github.com/activities/forking/) the [ONSdigital/sdg-indicators](https://github.com/ONSdigital/sdg-indicators) and  [ONSdigital/sdg-data](https://github.com/ONSdigital/sdg-data) repositories 
## 3. Create a local copy of both directories 
Creating a local repository (a copy onto your PC) allows you to run scripts using python which save a lot of time in making bulk changes such as removing the UK's data and metadata.
   - Install [Git](https://git-scm.com/)
   - Open Git Bash
     - Edit, to your username, and run `git config --global user.name "Mona Lisa"`
     - Edit, to your email, and run `git config --global user.email "email@example.com"`
     - Navigate to area on your pc you would like to save your repository using the `cd` command (e.g. `cd c\users\user`)
     - Clone the online repository locally by editing and running `git clone https://github.com/{#NAME}/sdg-indicators.git` and `git clone https://github.com/{#NAME}/sdg-data.git`
  
### 4. Making changes to the repositories for your country
- Install [Python](https://www.anaconda.com/download/)
  - Now using python we can run scripts to remove all UK metadata and data in bulk. 
- Running Python scripts  
<sub> If you have errors using the Git Bash method below please note that this step can be done with any python interface of your choice instaled with Anaconda (e.g. Spyder) <sub>  

  - Ensure your working directory is in `sdg-data`
  - Run `cd scripts` (still in Git Bash)
  - Run `python3 ./reset_csvs.py`
  - Run `python3 ./reset_metadata.py`

- Resetting the `_config.yml` files
  - The `sdg-indicators` repository contains a [`_config.yml`](https://github.com/ONSdigital/sdg-indicators/blob/develop/_config.yml) and [`_config_prod.yml`](https://github.com/ONSdigital/sdg-indicators/blob/develop/_config_prod.yml), which contain various configurations for the website. Some of these settings are country specific. 
  - In both `_config.yml` and `_config_prod.yml` the following entries need to be changed (all near the top). It's easy to do this manually using a text editor:

| Name | Description |UK Value |
|:--------|:----------------|:------------------------------|
| `title` | Page title in browser | U.K. Indicators For The Sustainable Development Goals |
| `description` | Not currently used | Data Platform Prototype |
| `analytics:  ga_prod: ` | Links your site to Google Analytics. Only in _config_prod.yml | UK-specific code|
| `remotedatabaseurl` | The base URL of the data service | "https://ONSdigital.github.io/sdg-data"
| `jekyll_get_data` | URL of the data service | e.g. "https://ONSdigital.github.io/sdg-data/meta/all.json" |
| `repo_name` | The repo name on GitHub for the *data* | sdg-data |
| `branch` | Which branch is the development branch |develop |
| `org_name` | Your GitHub org name | ONSdigital |
| `country: name`  | eg. France. Used in text in various parts of the site | UK |
| `country: adjective` | eg. French | UK |

- Other manual edits  

  - Change [footer.html](https://github.com/ONSdigital/sdg-indicators/blob/develop/_includes/footer.html)
  - Change [favicons](https://github.com/ONSdigital/sdg-indicators/tree/develop/assets/img/favicons) to your country's flag
  - Change the [development disclaimer](https://github.com/ONSdigital/sdg-indicators/blob/develop/_includes/components/dev-disclaimer.html)
  - Various files in the [pages directory](https://github.com/ONSdigital/sdg-indicators/tree/develop/_pages) which fill additional pages using [markdown](https://guides.github.com/features/mastering-markdown/) (e.g. [Publications](https://,atasciencecampus.github.io/sdg-indicators/publications/)) 

### 5. Install [Ruby](https://www.ruby-lang.org/en/downloads/) and Gems
<sub> Please note when you get to the MSYS2 Installation Window you can press Enter to select all options <sub>  

We need to install Ruby to use the Jekyll [_gem_](http://guides.rubygems.org/what-is-a-gem/) which is a static site generator used for hosting the National Reporting Platform on Github. Once Ruby is installed...
- Change your working directory to your clone of sdg-indicators by running `cd sdg-indicators` (still in Git Bash)
- Run `gem install bundler`
- Run `bundle install`
  - This will install [html proofer](https://github.com/gjtorikian/html-proofer) and [Jekyll](https://jekyllrb.com/) Gems for Ruby

***

### OPTIONAL
We are now ready to build and run the site locally using:

`bundle exec jekyll serve`

You should see that `jekyll` provides us with a server address from which we can access the site. Copy and paste this URL into any web browser to see your changes.

<sub> Data changes may not display without `sdg-indicators` being updated with `sdg-data` <sub>

Remember you will need to `stage`, `commit` and `push` these changes to your remote branch on GitHub for others to view them. You will need to do this for both repositories.

- To stage your changes run one of the options below
  - `git add -A` stages All
  - `git add .` stages new and modified, without deleted
  - `git add -u` stages modified and deleted, without new
- To commit your changes edit and run `git commit -m "Commit message"`
- To push your changes run `git push`

***

### 6. Set up [Travis](https://travis-ci.org/) [Part 1]
We use Travis as a continuous integration service to run tests on the code each time a change to the NRP is made and to ensure these tests successfully run.

- [Sign in to Travis CI](https://travis-ci.org/auth) with your GitHub account, accepting the GitHub [access permissions confirmation](https://docs.travis-ci.com/user/github-oauth-scopes).
  - Go to your [profile page](https://travis-ci.org/profile)
  - Grant Travis access to your organisation
  - Enable Travis CI builds for your fork of the `sdg-indicators` and `sdg-data` repositories.  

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
- Place the **public** (`.pub`) key text (`deploy_key_ds.pub` above) into the target repository for both the staging and production repository. 
  - You can follow this guide from [GitHub on deploy keys](https://developer.github.com/v3/guides/managing-deploy-keys/#deploy-keys).

### 10. `Stage`, `Commit`, and `Push` changes to Github (staging/develop site)
- In Git Bash ensure you are working within the sd-indicators directory
  - Edit and run `cd c\users\[User]\sdg-indicators`
- Run `git add .`
- Edit and run `git commit -m "Insert message"`
- Run `git push`

You should now be able to see all of your changes online in your GitHub repository and staging website (`https://[UserName/OrgName].github.io/sdg-indicators/`)

### 11. Pushing to Production Site

To deploy to production from staging we want to merge the `develop` branch into `master`. From the front page make sure you have `develop` selected and choose "New Pull Request"

![New Pull Request](img/deploy01.JPG)

Because this is a fork of the [GSA](https://github.com/GSA/sdg-indicators) version you'll need to be careful to change the base fork:

![Change base fork](img/deploy02.JPG)

and branch. We're deploying to **master**

![Change base branch](img/deploy03.JPG)

Now create a new pull request

![Create Pull Request](img/deploy04.JPG)

Edit message and create

![Edit Pull Request Message](img/deploy05.JPG)

Because master has merge commits we need to add those onto develop before we can merge. Click the "Update Branch" button

![Update Branch](img/deploy06.JPG)

Wait for checks to complete (up to 10 minutes) and hit merge.

 **Caution: this will trigger the final deployment**

![Merge](img/deploy08.JPG)

This will trigger another build and when that's complete the website deploys to production. This can take ~10 minutes