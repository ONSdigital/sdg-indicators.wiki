Development is very much active on the national reporting platform. At the time of writing we have split the presentation (jekyll website) from the data and metadata. For future development these are our guiding design principles.

* Open everything
* Multi lingual support for every component
* Break things down into small functional components
* Content and presentation separated at all times
* Data can be serialised in multiple formats
* APIs conform to OAI standard
* Each component can be used independently

# Components

There are two main components for this project: **Data** and **Web**.

## Data

The data side of the project aims to support the reporting of national indicators by (optionally) managing data storage and dissemination in standard formats so it can easily be read by *machines*.

The [sdg-data](https://github.com/ONSdigital/sdg-data) repository is the home of the data component and it calls upon other supporting tools, such as the [sdg-build]([sdg-indicators](https://github.com/ONSdigital/sdg-build) component, that turns the raw data into a web service.

Road map includes:

1. RESTful API conforming to [OAI](https://www.openapis.org/) standard.
2. SDMX support.
3. Query across indicators (possibly requires new infrastructure).

## Web

The web side of the project provides a home for the national reporting, and supports presenting indicators to *human beings*. This includes data filtering, charts, mapping, as well as linking to useful resources.

The [sdg-indicators](https://github.com/ONSdigital/sdg-indicators) repository is the home of the web content for the national reporting tool. Web content includes presenting the indicators from the data repository, but it also includes news, about pages, and any information that needs to be presented.

Major items on the road map include:

1. Separation of core code and web-content. Perhaps move the Javascript and Jekyll themes into their own repository to make upgrades easier.
2. Improved mapping/GIS functionality.
3. Multi-lingual support.
