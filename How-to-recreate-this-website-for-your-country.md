When [taking a fork](https://help.github.com/articles/fork-a-repo/) of this repository for your own country, you will need to change several things. Eventually a script [will be written](https://github.com/datasciencecampus/sdg-indicators/issues/144) to handle a lot of these issues for you but until then, it is a very manual process.

* Change any mentions of “UK” to your country - this can be done using the [global country field](https://github.com/datasciencecampus/sdg-indicators/blob/gh-pages/_config.yml#L35)
* Change [footer.html](https://github.com/datasciencecampus/sdg-indicators/blob/gh-pages/_includes/footer.html)
* [Change favicons](https://github.com/datasciencecampus/sdg-indicators/tree/gh-pages/assets/img/favicons) to your country's flag
* Reset [data](https://github.com/datasciencecampus/sdg-indicators/tree/gh-pages/data) and [metadata](https://github.com/datasciencecampus/sdg-indicators/tree/gh-pages/_indicators) so they are blank
* Possibly change the repository name [here](https://github.com/datasciencecampus/sdg-indicators/blob/gh-pages/_config.yml#L23), [here](https://github.com/datasciencecampus/sdg-indicators/blob/gh-pages/_config_prod.yml#L23) and [here](https://github.com/datasciencecampus/sdg-indicators/blob/gh-pages/_config_staging.yml#L23) if you rename it
* Change the organisation name [here](https://github.com/datasciencecampus/sdg-indicators/blob/gh-pages/_config.yml#L25), [here](https://github.com/datasciencecampus/sdg-indicators/blob/gh-pages/_config_prod.yml#L25) and [here](https://github.com/datasciencecampus/sdg-indicators/blob/gh-pages/_config_staging.yml#L25)
* Change the [development disclaimer](https://github.com/datasciencecampus/sdg-indicators/blob/gh-pages/_includes/components/dev-disclaimer.html)
* Set up Travis

Further information can be found [here](https://github.com/datasciencecampus/sdg-indicators/files/861443/How.the.UK.have.set.up.their.copy.of.the.US.SDGs.tool.v0_2.pdf) and [here](https://gsa.github.io/sdg-indicators/assets/documents/Quick%20Start%20Guide%2004.28.17.pdf).