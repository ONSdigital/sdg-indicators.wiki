# Welcome to the `sdg-indicators` Wiki!

The purpose of this Wiki is to disseminate information on the UK National Reporting Platform (NRP).

The details in this Wiki have been inspired by, and complement, the documentation [already provided](https://gsa.github.io/sdg-indicators/training/) by the U.S. General Services Administration.

The SDG National Reporting Platform has both a [staging](https://onsdigital.github.io/sdg-indicators/) and [live](https://sustainabledevelopment-uk.github.io/) website, allowing web/data developments to be tested on our unadvertised staging site. The code for these websites is split across 5 repositories which ensures the NRP is modular and interoperable.

- [ONS Digital: sdg-data](https://github.com/ONSdigital/sdg-data) holds CSV and YAML files which contain data and metadata. 
  - It also contains some python scripts to aid cloning and the removal of country specific data/metadata.
- [ONS Digital: sdg-indicators](https://github.com/ONSdigital/sdg-indicators) holds CSS, Javascript, and HTML which controls website styling and data/metadata display.
- [ONS Digital: sdg-build](https://github.com/ONSdigital/sdg-build) contains python which controls and checks the build of the data and metadata.
 
- [Sustainable Development UK: sdg-data](https://github.com/sustainabledevelopment-uk/sdg-data) holds CSV and JSON files which contain data and metadata for the live site.
- [Sustainable Development UK: sustainabledevelopment-uk.github.io](https://github.com/sustainabledevelopment-uk/sustainabledevelopment-uk.github.io) contains HTML for the styling and data/metadata display of live site.