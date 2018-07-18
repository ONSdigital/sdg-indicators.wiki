This page (work in progress) will list the data scenarios and characteristics we have discovered as we go through the data acquisition process.

# Indicator _headline_ data circumstances
<sup>Please note that _headline_ refers the indicators' aggregate/highest level of data</sup>
***
### Indicators can be statistical (e.g. [17.8.1](https://sustainabledevelopment-uk.github.io/17-8-1/)) or non-statistical (e.g. [5.1.1](https://sustainabledevelopment-uk.github.io/5-1-1/))
The distinction between statistical and non-statistical indicators is not always clear cut, for example indicators [1.5.3](https://sustainabledevelopment-uk.github.io/1-5-3/) or [5.a.2](https://sustainabledevelopment-uk.github.io/5-a-2/) are statistical at a global level and non-statistical, i.e. `TRUE` or `FALSE`, for individual country reporting.
### Indicators can have a single year of data (e.g. [16.2.3](https://sustainabledevelopment-uk.github.io/16-2-3/))
In cases where we have a single year of data we need an alternative data visulisation method to line charts, which are better for time-series. We have used column charts.
### Indicators can have differences in `Geographical coverage`  
For instance: 
* Indicator [3.2.1](https://sustainabledevelopment-uk.github.io/3-2-1/) has a `Geographical coverage` of `United Kingdom`
* Indicator [3.a.1](https://sustainabledevelopment-uk.github.io/3-a-1/) has a `Geographical coverage` of `Great Britain`
* Indicator [3.4.1](https://sustainabledevelopment-uk.github.io/3-4-1/) has a `Geographical coverage` of `England and Wales`
* Indicator [3.9.1](https://sustainabledevelopment-uk.github.io/3-9-1/) has a `Geographical coverage` of `England`

### Indicators can have multiple units of measure/contain multiple indicators (e.g [9.2.1](https://sustainabledevelopment-uk.github.io/9-2-1/))
We can use a `units` column in the indicator data to separate the data. Doing this looses comparability between the `units` on the line chart but enables appropriate y and x axis scaling for the individual units, which can be very different. Here are some examples:
* Indicator [9.2.1](https://sustainabledevelopment-uk.github.io/9-2-1/), [1.a.2](https://sustainabledevelopment-uk.github.io/1-a-2/), or [2.3.1](https://sustainabledevelopment-uk.github.io/2-3-1/) contains multiple, distinct, indicators  
* Indicator [15.2.1](https://sustainabledevelopment-uk.github.io/15-2-1/) contains multiple, distinct, `units of measure`

# Indicator disaggregation data circumstances
***
### Disaggregation variables have prerequisites 
Case where disaggregation availability are only applicable when specific criteria are met. Here are some examples: 
* A specific `units` needs to be selected (e.g. [2.3.1](https://sustainabledevelopment-uk.github.io/2-3-1/))
* A disaggregation is dependent upon the selection of another disaggregation (e.g. [3.b.2](https://sustainabledevelopment-uk.github.io/3-b-2/)). This is hierarchical data.
* A combination of both (e.g. [2.3.1](https://sustainabledevelopment-uk.github.io/2-3-1/)) 
### Disaggregation values have prerequisites 
Within data there can be parent-child, grandparent-parent-child, great grandparent-grandparent-parent-child, e.t.c. relationships between the data. Here are examples: 
* In indicator [2.a.2](https://sustainabledevelopment-uk.github.io/2-a-2/) the `Aid description (CRS code)` `Rural development (43040)`is dependent upon the selection of `Other multisector (430)` from `Aid broad category description (DAC 5 code)`
* In indicator [3.1.2](https://sustainabledevelopment-uk.github.io/3-1-2/), both `Region` and `Health Board` variables are dependent upon `Country` however `Region` is only dependent upon `England` being selected from `Country` and `Health Board` is only dependent upon `Wales` being selected
* Hierarchical data can become more complicated when there also exist _grandparent-child_ relationships with no parent relationship inbetween (e.g. [10.b.1](https://sustainabledevelopment-uk.github.io/10-b-1/)) 