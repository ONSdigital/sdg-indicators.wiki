## What is SDMX?
SDMX aims to standardise data and metadata exchange between international organisations e.g UN and member countries. A data structure definition (DSD) and metadata structure definition (MSD) are used to describe how data and metadata should be structured, allowing different types of data to be mapped to SDMX-ML format (XML but with the advantage of having a recognisable, standardised structure).

## Why would I want to make data available in SDMX-ML format?
* SDMX is becoming a standard way to transfer data (seven international agency sponsors)
* SDMX provides a common way of structuring data and metadata so that any system or application that received the data (or metadata) will know what format to expect
* Applications that take-in your data only have to be set up once (as data is always in same format)
* Less error-prone as data doesn't have to be transformed or reformatted

## The conversion process
![Conversion process](https://github.com/ONSdigital/sdg-indicators/blob/develop/public/sdmx_conversion.PNG)

We are currently working on building these Python scripts in to [open-sdg](https://open-sdg.readthedocs.io/en/latest/).

## Data preparation
There are a few steps to take when preparing your data so that it can be converted to SDMX-ML:

### Data standardisation
Before a mapping can be made data needs to be standardised so that there is only one unique name for each disaggregation and breakdown:
#### Disaggregation name example
Age group & Age, Country of birth & Country of Birth
#### Breakdown name example 
Under 18, 17 and under, 0 to 18

In these cases you should decide which one you want to use and make sure it is the same across all indicators.

### Required attributes
The SDG-DSD has 3 required attributes (at value level) - Unit measure, Unit multiplier and Observation status

#### Unit measure examples
* Percentage (%)
* Rate per 1,000 population
* Number
* Currency

#### Unit multiplier examples
* Units
* Thousands
* Thousandths

#### Observation status examples
* Normal value
* Missing value
* Estimated value

If your data doesn't already have these columns some work will need to be done to add them to all indicators. This step could be time consuming as they apply at the value level and not an the indicator level so you could have quite a few different types in one data set.

### Custom disaggregations/breakdowns
You may have some custom disaggregations e.g. Relationship status or unusual breakdowns e.g. 1.5 to 3 years old (under the Age disaggregation) that are not in the SDG-DSD. To edit the DSD we use [ILOSTAT's DSD Constructor](https://www.ilo.org/ilostat/tools/dsdConstructor/Install.htm) - this allows you to add concepts<sup>[1]</sup> and code lists<sup>[2]</sup>.

To edit a DSD, open the DSD Constructor and click 'Edit DSD' in the toolbar. Then to edit a code list (to add extra breakdowns), double click on the dimension that you want to edit.

We are currently waiting for further guidance from UNSD on how to add custom disaggregations to the SDG-DSD. Once this has been made available, we will link to the guidance here.

1. **Concepts** are dimensions e.g. time, frequency, sex, age and other disaggregations and attributes e.g. observation status, unit of measure, unit multiplier, etc.
2. Each concept has a **code list** e.g. the code list for the age concept is CL_AGE, which has things such as code T0T4, name: under 5 years old.

## Creating a mapping
We created a mapping using [ILOSTAT's SMART tool](https://www.ilo.org/ilostat/tools/smart/index.html) but this could also be done manually. Here is an example of a small scale mapping made with the SMART tool:

![mapping_example](https://github.com/ONSdigital/sdg-indicators/blob/develop/public/mapping.png)

To make something similar manually, you would just need four columns - one each for the column names and breakdown names that are in your data and one each for the dimension and breakdown it would be mapped to in the DSD.

## Converting data
You can also use the SMART tool to convert a CSV into SDMX-ML format but we have written a Python script which we will be building in to [open-sdg](https://open-sdg.readthedocs.io/en/latest/).

You can view the script [here](https://github.com/LucyGwilliamAdmin/SDMX/blob/master/csv2xml.py), but should keep in mind that it is a work in progress.

## Exporting data