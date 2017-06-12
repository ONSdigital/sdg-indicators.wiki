# Is the NRP really free? Or are there hidden fees for "enhancements?"

The NRP is absolutely free, and there are no hidden fees. The code is available for anyone and everyone to copy and adapt for her/his own use. Any enhancements that are made can be
added into the code on the website for all to use freely. There are some organizations that offer to add more bells and whistles for a fee, but what we have generated is free and will
continue to be so. 

# Who owns the NRP?
The US were the developers of the [original code base](https://github.com/GSA/sdg-indicators) which the UK have [since adapted](https://github.com/datasciencecampus/sdg-indicators) but because the NRP is open source, the US Government, nor the UK government, own it. Again, the code is freely available for all to make and edit a local copy. GitHub allows multiple providers to simultaneously track changes by user through secure access. 

# Why open source and why free?

Both the UK and US governments are interested in working with other countries for all of us to reduce reporting burdens, promote interoperability and ease report
preparation. We also look forward to collaboration across national statistical offices as countries customize their own NRP. To this end, the UK and US governments are in active collaboration to develop future enhancements to the NRP. The open source nature of the NRP is what inspired the UK to take a copy of the US version and develop it in the first place. The US has provided [additional training materials](https://gsa.github.io/sdg-indicators/training/) which complement this Wiki nicely since the code base is so similar. It’s a great way to collaborate across countries. 

# What kind of staff and workload are necessary to launch and maintain an NRP?

There are three tasks with launching and managing an NRP: 

1. Building the platform
2. Inputting statistics and metadata into the platform
3. Managing updates to the functionality and data in the platform. 

To build the platform (fork and customize), you will need one full time web developer familiar with GitHub and Ruby for at least one week. If the developer is new to these programs, then double the time needed. This is fairly straight forward and tools are being written to automate some of these processes.

To input the statistics and metadata into the platform, you will need at least one statistician to identify available data and key in the statistics and national metadata. This can be done on a flow basis, and the work load will vary based on the statistics available. In the UK, we split this role into two: data providers and data managers. Data providers are those individuals entering the data into the website; this could be statisticians, organisations, charities, etc. If the data had already been determined, it takes roughly an hour per indicator to upload data. Data managers then assess the uploaded data for its quality and [`merge`](https://git-scm.com/docs/git-merge) the changes into the website when they are happy. The manager should have authority to report official statistics on behalf of the country. This is an ongoing task that takes about a 1/4 full time senior statistician, depending on the rate of updates. 

In order to develop or add features to the website, you will need a web developer comfortable using Ruby and GitHub. In the UK, we have set aside a certain number of days to add particular features that suit our needs.

Overall, on average, management and updates require very minimal time of full time staff. 

# Can the NRP feature more than one source of data for a given indicator?

Yes. The UK version of the NRP allows the data providers to indicate multiple data sources within the metadata which is in turn displayed on the NRP.

# Can dashboards and other data visualizations be added?

Yes, a dashboard describing reporting status has been added recently to the US NRP which automatically updates the reporting status of indicators using provided metadata. The UK is working on a similar tool. The NRP code has been designed to easily incorporate other data visualizations as they become available. 

# Can the NRP be adapted to disaggregate by sub-national units?

Yes. You can simply add a column which contains geographical data and the subsequent subnational statistic value in the Value column. Graphs can be adjusted to display subnational statistics. See [here](https://github.com/datasciencecampus/sdg-indicators/wiki/Raw-data-format) for more details.

# Is the NRP available in languages other than English?

At the moment, only the US version of the NRP has support for other languages.

# Can I fork the US NRP, too? Which version of the NRP should I fork? 

Yes absolutely - that's what we did! Deciding which version of the NRP to fork depends on your country needs. The US and UK are exploring incorporating some features that the other country has developed, but currently each version of the NRP has a few unique features.

# What are the differences between the UK and US NRPs?

These are listed in more detail [here](https://github.com/datasciencecampus/sdg-indicators/wiki/Differences-between-the-US-and-UK-website).