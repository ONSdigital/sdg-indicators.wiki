# Introduction

When [taking a fork](https://help.github.com/articles/fork-a-repo/) of this repository for your own country, you will need to change several things. Some of these tasks have been automated but others are manual tasks.

Further information can be found [here](https://github.com/datasciencecampus/sdg-indicators/files/861443/How.the.UK.have.set.up.their.copy.of.the.US.SDGs.tool.v0_2.pdf) and [here](https://gsa.github.io/sdg-indicators/assets/documents/Quick%20Start%20Guide%2004.28.17.pdf).

# Scripted Changes

There are two scripts written to help you deal with some of the changes automatically. These are detailed below.

## Requirements

The user should first ensure their system has `python3` installed. Open the command line and type

```
python --version
```

If it is not installed, go and install it [from here](https://www.python.org/downloads/), otherwise, at the command line change directory (`cd`) into the `scripts` folder of the repository and run

```
pip install -r requirements.txt
```

This will install the relevant Python modules needed. 

## Resetting the Data

Once the requirements are installed, the user can reset the csv files stored in `/data`. This can be done by typing

```
python3 ./reset_csvs.py
```

We use a default dataset as a temporary placeholder.

## Resetting the `_config*` Files

The repository contains three separate `_config*` files ([`_config.yml`](https://github.com/datasciencecampus/sdg-indicators/blob/gh-pages/_config.yml), [`_config_prod.yml`](https://github.com/datasciencecampus/sdg-indicators/blob/gh-pages/_config_prod.yml) and [`_config_staging.yml`](https://github.com/datasciencecampus/sdg-indicators/blob/gh-pages/_config_staging.yml)) which contain various configurations for the website. Within the `_config*` files, we must change the following:

* The global country name
* The global country adjective
* The repository name (optional)
* The GitHub organisation name

In order to reset the 3 config files ([`_config.yml`](https://github.com/datasciencecampus/sdg-indicators/blob/gh-pages/_config.yml), [`_config_prod.yml`](https://github.com/datasciencecampus/sdg-indicators/blob/gh-pages/_config_prod.yml) and [`_config_staging.yml`](https://github.com/datasciencecampus/sdg-indicators/blob/gh-pages/_config_staging.yml)), the user can use the `reset_yaml` function. The usage is as follows:

```
reset_yaml [-h] -f FILE [-r REPO] [-n NAME] [-a ADJECTIVE] [-o ORG]
```

For each `_config*.yml` file, at the command line type

```
python3 ./change_configs.py ...
```

where `...` represents some of the following options:

```
-h, --help                           show this help message and exit
-f FILE, --file FILE                 str: The file name.
-r REPO, --repo REPO                 str: The new repository name
-n NAME, --name NAME                 str: The new country name
-a ADJECTIVE, --adjective ADJECTIVE  str: The new country adjective
-o ORG, --org ORG                    str: The new organisation name
```

> Note: The `FILE` argument will need to be specified as the folder level above, e.g. `../_config.yml`.

An example would be

```
python3 ./change_configs.py -f ../_config.yml -n Kenya -a Kenyan -o my_org -r my_repo
```

Once you had made these changes, don't forget to `commit` and `push` them to GitHub to kick of the website build.

# Manual Changes

The following additional changes require more manual input.

* Change [footer.html](https://github.com/datasciencecampus/sdg-indicators/blob/gh-pages/_includes/footer.html)
* [Change favicons](https://github.com/datasciencecampus/sdg-indicators/tree/gh-pages/assets/img/favicons) to your country's flag
* Change the [development disclaimer](https://github.com/datasciencecampus/sdg-indicators/blob/gh-pages/_includes/components/dev-disclaimer.html)
* [Set up Travis](https://github.com/datasciencecampus/sdg-indicators/wiki/How-to-set-up-Travis)