## 1. Overview
The site has the capacity to display data geographically, through the use of [Leaflet maps](https://sustainabledevelopment-uk.github.io/3-a-1/). These maps will display non-disaggregated data over time, and allow users to zoom in to uncover lower-level boundaries (for example, City, District or Local Authority level). They also have basic search functionality, and display the data of all selected boundaries graphically for easy comparison.
## 2. Requirements
* A link to the geojson boundary files for your chosen geography (for example, UK [Local Authority](https://hub.arcgis.com/datasets/686603e943f948acaa13fb5d2b0f1275_4)).
* A [CSV file](https://github.com/ONSdigital/sdg-indicators/wiki/Raw-data-format) with at least one geographical disaggregation, and associated GeoCodes - these can be found in the geojson file. For an example of a GeoCoded CSV file, see UK indicator [3.a.1](https://sustainabledevelopment-uk.github.io/sdg-data/data/3-a-1.csv): **CSV download [0.6MB]**.
* Write access of your `SDG-data` and `SDG-indicators` repositories.
## 3. Generating the map
**Locating the geojson**

Geographical boundaries in geojson format are often stored by the Country's National Statistical Office. You will need to ensure that the boundaries are recent enough to be informative, and that the geojson download is not blocked by your admin.

**Creating the CSV**

Open the geojson file, and search for one of the boundary names. It should be stored within the geojson along with an associated GeoCode: the typical format is a 'name' value (for example, `"cty18nm":"Buckinghamshire"`) and an 'ID' value (for example, `"cty18cd":"E10000002"`). Make a note of both field names (`cty18nm` and `cty18cd` in this example), and then record each of the value pairs for every boundary in the geojson (`Buckinghamshire` and `E10000002` in this example).

When you have a list of the boundaries and their associated GeoCodes, Create a new column in your CSV data file titled `GeoCode`, just before the `Value` column (you can refer to the GeoCoded CSV file example from Section 2: 'Requirements'). Add the codes in the relevant rows under the 'GeoCodes' column. You do not need to GeoCode non-geographical or disaggregated data, as these will not display on the map.

Save the CSV file with a correctly formatted title (for example, `indicator_3-a-1.csv`).

**Editing SDG-indicators**

To display maps, your site must link to the relevant boundaries in GitHub. Open the sdg-indicators repository in GitHub (`develop` branch, or a feature branch if you have one set up) and open `_config.yml`. Scroll down until you read the `remote_theme` field - below that should be a `# Mapping` section. If you don't see it, you can copy the relevant section from the [UK config file](https://github.com/ONSdigital/sdg-indicators/blob/develop/_config.yml) into your own `_config.yml` file.

you will need to make the following edits to your file
- **map_layers/serviceUrl**: Enter the link to your geojson file (it should end `.geojson`).
- **map_layers/nameProperty**: The 'name' field name for your boundary (see '**Creating the CSV**' above)
- **map_layers/idProperty**: The 'ID' field name for your boundary (see '**Creating the CSV**' above)
- **map_layers/staticBorders**: Set this to `true`, but only for your first (highest level) boundary.
- **map_layers/max_zoom & min_zoom**: Tweak these once the map is displaying to define the boundary zoom levels
- **map_options/minZoom**: Tweak these once the map is displaying to define the initial zoom levels

If you have copied the code from the [UK config file](https://github.com/ONSdigital/sdg-indicators/blob/develop/_config.yml), remember to delete the UK boundaries from your own file before making a pull request.

**Editing SDG-data**

Now you will upload the CSV you created earlier. Open the sdg-data repository in GitHub (`develop` branch, or a feature branch if you have one set up), then open the 'data' folder. Click 'Upload' and drag your CSV file into the upload window. Proceed to make a pull request and merge it if it passes the checks. If it fails the checks, refer to the '#guidance' folder in your sdg-data repository. If you have named the file correctly, it will over-write the existing CSV.

Next, you must edit the indicator metadata in the 'meta' folder. Search for the relevant file (for example, `3-a-1.md`) and ensure that `reporting_status` is marked `complete`. Now update the `data_show_map` field to `true`. Make a pull request.

## 4. Viewing the map
Once you have completed the above steps, and your changes have passed the required checks in Travis/Circle CI, your map should be ready to view on the site. Navigate to the 'Staging' or 'feature' branch (depending on which branch you used) and go to the indicator page. If you see a 'Map' tab, click on it. Otherwise, open the terminal in Chrome using `CTRL+SHIFT+I` and right-click on the refresh icon (top-left of the page) to 'Empty cache and hard reload'.

If you can see the map, congratulations! If it is failing to zoom to the correct place, try another hard reload within the map tab to refresh it. If this doesn't work, read the error messages given in the console: your CSV may be formatted incorrectly, or you may have made a mistake in the config file. Double-check that your firewall allows the geojson to be downloaded from your chosen location. Remember that non-geographical disaggregations and multiple unit types are not currently allowed on the map, so ensure that your geocoded rows only contain geographical categories.

Once you have completed this preparatory work, maps of the same boundary can be added fairly simply by uploading a GeoCoded CSV and making the required metadata changes. Multiple boundaries are possible too: please refer to the [UK config file](https://github.com/ONSdigital/sdg-indicators/blob/develop/_config.yml) for an example.