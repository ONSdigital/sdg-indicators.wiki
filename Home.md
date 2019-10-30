# Welcome to the `sdg-indicators` Wiki!

The purpose of this Wiki is to disseminate information on the UK National Reporting Platform (NRP).

The details in this Wiki have been inspired by, and complement, the documentation already provided in the [Open SDG readthedocs](https://open-sdg.readthedocs.io/en/latest/).

Open SDG is a reporting platform developed for managing and publishing data and statistics related to the UN Sustainable Development Goals (SDGs). It is built exclusively with open-source libraries and tools and can be hosted and maintained using free services. Though the platform itself is available at no cost, it can be modified to fit a variety of user needs, and comes with many customizable tools and features

The UK SDG National Reporting Platform has feature branches, a [staging](https://onsdigital.github.io/sdg-indicators/) and [live](https://sustainabledevelopment-uk.github.io/) website, allowing web/data developments to be tested on our unadvertised feature branches before being merged into the staging site for final checks. The code for these websites is split across 5 repositories which ensures the NRP is modular and inter-operable.

- [ONS Digital: sdg-data](https://github.com/ONSdigital/sdg-data) contains all the data and metadata for your implementation. A starter template is available here. Data and metadata imports, validation, and pre-processing are all handled here. 
  - It also contains some python scripts to aid cloning and the removal of country specific data/metadata.
- [ONS Digital: sdg-indicators](https://github.com/ONSdigital/sdg-indicators) contains all the content, configuration, and customisations that are specific to our implementation. A starter template is available [here](https://github.com/open-sdg/open-sdg-site-starter). This functions as our own custom Jekyll site.
- [Open SDG: open-sdg](https://github.com/open-sdg/open-sdg) provides the core layouts, styling, and functionality for your site. This is a Jekyll theme designed to be easily customised if needed.
- [Open SDG: sdg-build](https://github.com/open-sdg/sdg-build) handles the requisite pre-processing of your data and metadata. This is a stand-alone library which does not require customisation.
- [Open SDG: sdg-translations](https://github.com/open-sdg/sdg-translations) provides translations of all the text used on the site. This is a stand-alone project which can be forked and extended to translate any implementation-specific text as needed. Even though the UK site only uses English, a lot of the code in open-sdg points at the translations within sdg-translations so thought that the code is general. This means that sdg-translations is still required for English.

There are also two repositories which are updated automatically when the live site is deployed:  
- [Sustainable Development UK: sdg-data](https://github.com/sustainabledevelopment-uk/sdg-data) holds CSV and JSON files which contain data and metadata for the live site.
- [Sustainable Development UK: sustainabledevelopment-uk.github.io](https://github.com/sustainabledevelopment-uk/sustainabledevelopment-uk.github.io) contains HTML for the styling and data/metadata display of live site.