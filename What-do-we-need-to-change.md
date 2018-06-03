# Introduction

When [taking a fork](https://help.github.com/articles/fork-a-repo/) of this repository, and of the [data](https://github.com/ONSdigital/sdg-data) repository, for your own country, you will need to change several things. Some of these tasks have been automated but others are manual tasks.

Further information can be found [here](https://github.com/datasciencecampus/sdg-indicators/files/861443/How.the.UK.have.set.up.their.copy.of.the.US.SDGs.tool.v0_2.pdf) and [here](https://gsa.github.io/sdg-indicators/assets/documents/Quick%20Start%20Guide%2004.28.17.pdf).

# Data Repository

After cloning [ONSdigital/sdg-data](https://github.com/ONSdigital/sdg-data) there are two scripts written to help you deal with some of the changes automatically. These are detailed below.

## Requirements

The user should first ensure their system has `python3` installed. Open the command line and type

```
python --version
```

If it is not installed, go and install it [from here](https://www.python.org/downloads/), otherwise, at the command line change directory (`cd`) into the `scripts` folder of the repository and run

```
pip install -r requirements.txt
```

This will install the relevant Python modules needed. If you're in Windows you may find that the python3 alias doesn't exist. So long as your installed version is python 3 then you can replace `python3` with `python` everywhere below.

## Resetting the Data

Once the requirements are installed, the user can reset the csv files stored in `/data`. This can be done by typing

```
python3 ./reset_csvs.py
```

We use a default dataset as a temporary placeholder.

## Resetting the metadata

The following script keeps only the `page` and `global` scope items from the metadata. All other fields tend to be nation specific. The `reporting_status` is set to `notstarted`.

```
python3 ./reset_metadata.py
```

# Web Repository

The web respository is this one, [sdg-indicators](https://github.com/ONSdigital/sdg-indicators). There are some manual changes required in this repository.

## Resetting the `_config.yml` File

The repository contains a [`_config.yml`](https://github.com/ONSdigital/sdg-indicators/blob/develop/_config.yml) and [`_config_prod.yml`](https://github.com/ONSdigital/sdg-indicators/blob/develop/_config_prod.yml), which contain various configurations for the website. Some of these settings are country specific. 

In both `_config.yml` and `_config_prod.yml` the following entries should be changed (all near the top). It's easy to do this manually using a text editor:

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


In order to reset the config file in a more automated way, the user can use the `reset_configs` script. The only downside is that this will not preserve comments and changes the order. The usage is as follows:

For the file, at the command line type from the project root.

```
python3 scripts/reset_configs.py ...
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

> Note: The file name should be `_config.yml` or `_config_prod.yml`

An example would be

```
python3 ./reset_configs.py -f _config.yml -n Kenya -a Kenyan -o my_org -r my_repo
```
Once you had made these changes, don't forget to `commit` and `push` them to GitHub to kick of the website build.

# Manual Changes

The following additional changes require more manual input.

* Change [footer.html](https://github.com/datasciencecampus/sdg-indicators/blob/develop/_includes/footer.html)
* [Change favicons](https://github.com/datasciencecampus/sdg-indicators/tree/develop/assets/img/favicons) to your country's flag
* Change the [development disclaimer](https://github.com/datasciencecampus/sdg-indicators/blob/develop/_includes/components/dev-disclaimer.html)
* [Set up Travis](https://github.com/datasciencecampus/sdg-indicators/wiki/How-to-set-up-Travis)
* Various files in the [_pages directory](https://github.com/datasciencecampus/sdg-indicators/tree/develop/_pages)
