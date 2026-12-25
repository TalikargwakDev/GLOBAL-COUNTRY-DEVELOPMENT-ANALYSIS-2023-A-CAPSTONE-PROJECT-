# GLOBAL COUNTRY DEVELOPMENT ANALYSIS, 2023 (A CAPSTONE PROJECT)
A comparative analysis of economic performance, population, health, education, environmental sustainability and cost of living


![](introductory_image.png)
## Executive Summary
This project examines country-level development patterns using the Global Country Information Dataset 2023. It considers six themes: Global Economic Performance; Population and Urbanisation; Global Health and Well-being; Education and Human Development; Environmental Sustainability; and Cost of Living and Economic Pressure. The work follows a data-analysis workflow involving data preparation in Microsoft Excel, querying and statistical comparison in SQLite, and visual communication through Tableau dashboards.
The analysis uses descriptive queries to identify countries with relatively high or low values for selected indicators, and correlation calculations to explore linear associations between selected pairs of variables. The findings are intended to support cross-country comparison and generate evidence-informed observations. They should not be interpreted as proof of causation, and the limitations of missing data, indicator definitions, measurement differences and currency units are considered throughout the report.
## Introduction
Countries differ in their economic structures, population sizes, health outcomes, education systems, environmental conditions and cost pressures. These dimensions are interconnected, and a country's performance in one area does not automatically mean that it performs equally well in other areas. For example, a country may have a large gross domestic product while continuing to experience unemployment, unequal access to healthcare or environmental pressures.
The availability of country-level indicators makes it possible to compare development conditions across nations, identify notable differences and explore relationships between selected measures. This project uses the Global Country Information Dataset 2023 to turn raw country-level information into organised findings and visual summaries. Excel supports preparation of the dataset, SQLite supports structured analysis, and Tableau supports the presentation of findings through dashboards.
## Background
The Global Country Information Dataset 2023 contains indicators for countries around the world. Its fields cover population and geography, economic activity, employment and taxation, education, healthcare, environmental conditions and urbanisation. The dataset therefore provides a broad basis for examining development from more than one perspective.
The cleaned working dataset used in this project contains 195 country records and 35 columns. The analysis focuses on selected indicators relevant to the six capstone themes rather than treating every column as an independent research topic.
## Problem Statement
Countries across the world experience varying levels of development across economic, social, environmental, demographic, healthcare, education and employment dimensions. Strong performance in one area may coexist with challenges in another. However, examining individual indicators in isolation can make it difficult to understand the broader development picture or identify countries that show contrasting strengths and challenges.
Researchers, policymakers and development organisations require reliable comparisons and clear evidence to understand these differences. The problem addressed by this project is how to prepare, analyse and communicate country-level indicators in a way that reveals meaningful patterns, highlights selected disparities and supports informed discussion. The project uses the Global Country Information Dataset 2023 to investigate these issues through data cleaning, SQL analysis and visualisation.
## Aim and Objectives
The main aim of this project is to analyse selected global development indicators and communicate cross-country patterns using data-analysis tools.

The specific objectives are to:

•	prepare and clean the Global Country Information Dataset 2023 for analysis;


•	examine differences between countries across six development themes;

•	identify countries with comparatively high or low values for selected indicators;

•	explore relationships between selected variables using correlation analysis;

•	create Tableau visualisations and dashboards to communicate important patterns;

•	draw evidence-informed conclusions and propose recommendations while recognising the limitations of the data.

## Dataset Description
This comprehensive dataset provides a wealth of information about all countries worldwide, covering a wide
range of indicators and attributes. It encompasses demographic statistics, economic indicators, environmental
factors, healthcare metrics, education statistics, and much more. With every country represented, this dataset
offers a complete global perspective on various aspects of nations, enabling in-depth analyses and crosscountry comparisons.

[Link to dataset: Global Country Information Dataset 2023 ](https://www.kaggle.com/datasets/nelgiriyewithana/countries-of-the-world-2023)

Below are the columns present in the dataset.

• Country: Name of the country.

• Density (P/Km2): Population density measured in persons per square kilometer.

• Abbreviation: Abbreviation or code representing the country.

• Agricultural Land (%): Percentage of land area used for agricultural purposes.

• Land Area (Km2): Total land area of the country in square kilometers.

• Armed Forces Size: Size of the armed forces in the country.

• Birth Rate: Number of births per 1,000 population per year.

• Calling Code: International calling code for the country

• Capital/Major City: Name of the capital or major city.

• CO2 Emissions: Carbon dioxide emissions in tons.

• CPI: Consumer Price Index, a measure of inflation and purchasing power.

• CPI Change (%): Percentage change in the Consumer Price Index compared to the previous year.

• Currency Code: Currency code used in the country.

• Fertility Rate: Average number of children born to a woman during her lifetime.

• Forested Area (%): Percentage of land area covered by forests.

• Gasoline Price: Price of gasoline per liter in local currency.

• GDP: Gross Domestic Product, the total value of goods and services produced in the country.

• Gross Primary Education Enrollment (%): Gross enrollment ratio for primary education.

• Gross Tertiary Education Enrollment (%): Gross enrollment ratio for tertiary education.

• Infant Mortality: Number of deaths per 1,000 live births before reaching one year of age.

• Largest City: Name of the country's largest city.

• Life Expectancy: Average number of years a newborn is expected to live.

• Maternal Mortality Ratio: Number of maternal deaths per 100,000 live births.

• Minimum Wage: Minimum wage level in local currency.

• Official Language: Official language(s) spoken in the country.

• Out of Pocket Health Expenditure (%): Percentage of total health expenditure paid out-of-pocket by individuals.


• Physicians per Thousand: Number of physicians per thousand people.

• Population: Total population of the country.

• Population Labor Force Participation (%): Percentage of the population that is part of the labor force.

• Tax Revenue (%): Tax revenue as a percentage of GDP.

• Total Tax Rate: Overall tax burden as a percentage of commercial profits.

• Unemployment Rate (%): Percentage of the labor force that is unemployed.

• Urban Population (%): Percentage of the population living in urban areas.

• Latitude: Latitude coordinate of the country's location.

• Longitude: Longitude coordinate of the country's location.

| S/N | THEME | SUGGESTED INDICATORS | POSSIBLE DIRECTION |
|-----|--------|----------------------|-------------------|
| 1   |   Global Economic Performance and Cost of Living & Economic Pressure |     GDP, unemployment, labour force participation, tax revenue, total tax rate, CPI, CPI change, CPI, CPI change, gasoline prices, minimum wage, unemployment, currency limitations | Economic comparisons, employment patterns, and relationships between indicators, Price-related indicators and economic pressures; careful currency interpretation              |
| 2   |  Population & Urbanisation and Environmental Sustainability    |             Population, density, urban population, land area, birth rate, fertility rate , CO₂ emissions, forested area, agricultural land, population, land area     | Population distribution, urbanisation, and demographic contrasts, Environmental indicator patterns and country contrasts
| 3   |     Global Health & Wellbeing and Education & Human Development               |       Life expectancy, infant mortality, maternal mortality, physicians, out-of pocket health expenditure, Primary and tertiary enrolment, life expectancy, GDP, demographics   |   Health indicator comparisons and possible associations, Education participation and comparisons with selected development indicator


## Tools Used
Tool	Application in the project

**Microsoft Excel**:	Used to inspect, clean and prepare the raw dataset, standardize field names, review missing values and save analysis-ready data.

**SQLite**:	Used to query the cleaned dataset, filter valid records, rank countries, compare indicators and calculate correlations.

**Tableau**:	Used to build charts and dashboards that communicate comparisons, distributions and relationships in a visual format.


## Data Analysis Questions and Interpretation
The following questions were organised according to the six themes in the capstone brief.

**Global Economic Performance**

**1. Which countries have the highest and lowest GDP among valid records?**

This analysis identifies countries with the largest and smallest reported economic output among records with available GDP values. GDP reflects the size of an economy, but it does not measure income distribution or living standards on its own.


![](image_1.png)![](image_2.png)


**2. Which countries have the highest unemployment rates?**

This ranking highlights countries with the largest reported shares of the labour force that are unemployed. It helps identify where employment challenges may be more pronounced, subject to differences in reporting and definitions.
![Top 10 Highest Unemployment Rate](image_3.png)
![Lowest Unemployment Rate](image_4.png)

**3. What relationship, if any, is observed between GDP and unemployment?**

The correlation calculated for GDP and unemployment was 0.0312. This is very close to zero and indicates a negligible positive linear association in the available records. It does not show that GDP has no possible connection with employment; it only indicates that this dataset does not show a meaningful linear relationship between these two measures.
![](image_5.png)

**4. How do labour force participation and tax indicators differ across selected countries?**

This comparison examines labour-force participation alongside tax revenue and total tax rate. It shows how participation in the labour market and selected measures of taxation vary between countries. The indicators measure different concepts and should not be treated as interchangeable.

![](image_6.png)
![](image_7.png)
![](image_8.png)
![](image_9.png)
![](image_10.png)
![](image_11.png)


**5. Which countries stand out across more than one economic indicator?**

This analysis identifies countries that appear notable across multiple economic measures. Looking across indicators provides a broader picture than relying on a single ranking, although a high or low position does not automatically imply an overall development advantage.

![](image_12.png)


**Population and Urbanisation**

**1. Which countries have the largest populations and highest population densities?**

The population ranking identifies countries with the greatest total number of residents, while the density ranking identifies countries with the greatest number of people per square kilometre. These measures describe different aspects of population distribution.

![](image_37.png) ![](image_38.png)

**2. Do the most populous countries also have the highest population density?**

The comparison showed that the most populous countries do not necessarily have the highest population density. For example, the results included Bangladesh with a density of 1,265 people per km², compared with China at 153 and the United States at 36. A country's total population is influenced by its overall size, while density also depends on land area.

![](image_39.png)


**3. Which countries have the highest urban population percentages?**

This question is intended to identify countries where the largest proportion of residents live in urban areas. 

![](image_50.png)

**4. How do population, density, and urbanisation vary across the dataset?**

This question brings together population size, population density and urbanisation to show how demographic conditions differ across countries. The reported population–urbanisation correlation was -0.0388, indicating an almost non-existent negative relationship between total population and urbanisation rate. This suggests that population size alone does not explain the level of urbanisation accross countries.

![](image_51.png)

**Global Health and Well-being**

**1. Which countries have the highest and lowest life expectancy?**

This analysis compares expected lifespan across countries and highlights differences in population health outcomes. Life expectancy is a broad indicator influenced by many social, economic, environmental and healthcare factors.

![](image_13.png) ![](image_14.png)

**2. Which countries have the highest infant and maternal mortality indicators?**

This question examines countries with high reported infant mortality and maternal mortality ratios. These indicators can reveal serious maternal and child health challenges.

![](image_53.png) ![](image_54.png)

**3. What association is observed between physicians per thousand and life expectancy?**

This analysis explores whether countries with more physicians per thousand residents tend to report higher life expectancy. The correlation analysis produced a value of 0.7037, indicating a strong positive relationship between between physician availability and life expectancy. This suggests that countries with higher physician availability tend to experience better life expectancy outcomes. However, this association does not establish causation, as other factors, including healthcare infrastructure, income levels, nutrition and sanitation, may also influence life expectancy.

![](image_55.png)

**4. How does out-of-pocket health expenditure vary across countries?**
![](image_56.png)
![](image_57.png)

This comparison examines the proportion of health expenditure paid directly by individuals or households. Higher out-of-pocket shares may indicate a greater direct financial burden, although interpretation also depends on health financing systems and service availability.
Out-of-pocket health expenditure varies considerably across countries. Armenia (81.6%), Yemen (81.0%) and Azerbaijan (78.6%) recorded particularly high values, while Kiribati (0.2%), Tuvalu (0.7%) and Micronesia (2.5%) recorded very low values. This highlights differences in how healthcare is financed and the extent to which households bear direct healthcare costs.

**Education and Human Development**

**1. Which countries have the highest primary and tertiary gross enrolment ratios?**

The rankings identify countries with high reported gross enrolment ratios at primary and tertiary levels. Gross enrolment ratios can exceed 100 per cent because the numerator may include students outside the official age group.
![](image_19.png)![](image_21.png)

**2. How do primary and tertiary enrolment compare?**

This comparison examines participation at two different stages of education. Primary enrolment generally reflects access to foundational schooling, while tertiary enrolment reflects participation in post-secondary education. Differences between the two levels can point to contrasting patterns of access and progression.


![](enrollment_corelation.png)

There is almost no linear association between primary and tertiary gross enrolment rates across the countries analysed.


**3. Are there countries with high primary enrolment but relatively low tertiary enrolment?**

This analysis is intended to identify countries where broad participation in primary education is not matched by similarly high tertiary enrolment. Such a pattern may suggest a need to investigate transition, affordability, capacity and access barriers; the data alone cannot identify the cause.

![](enrollment_gap.png)

**4. What patterns are observed between education indicators and selected other indicators?**

The project calculated correlations between GDP and primary enrolment (-0.0041), GDP and tertiary enrolment (0.2119), primary enrolment and life expectancy (0.0949), and tertiary enrolment and life expectancy (0.7225). These values indicate, respectively, negligible, weak positive, very weak positive and strong positive linear associations in the analysed records. They do not establish causation.
![](image_23.png) ![](image_24.png)


**Environmental Sustainability**

**1. Which countries have the highest reported CO₂ emissions?**

This ranking identifies countries with the largest reported total CO₂ emissions. Total emissions are influenced by population, industrial activity, energy use and economic structure. They should not be confused with per-capita emissions.

![](image_32.png)

**2. Which countries have the highest forested area percentages?**

This analysis identifies countries where forests account for a large share of total land area. A high forested-area percentage can be relevant to conservation discussions, but it does not by itself measure forest quality, biodiversity or the rate of deforestation.

![](image_33.png)

**3. How do agricultural land and forested area compare across countries?**

This comparison shows how the reported shares of land used for agriculture and covered by forests differ between countries. The two measures describe separate land-use categories and should not automatically be assumed to add up to 100 per cent.

![](image_34.png) 


**4. What patterns or associations are observed between emissions and selected land indicators?**

The calculated correlation between CO₂ emissions and agricultural land percentage was 0.0611, indicating an extremely weak positive linear association. The correlation between CO₂ emissions and forested area percentage was -0.2880, indicating a weak negative linear association. These results describe associations in the dataset and do not demonstrate that land coverage causes changes in emissions.

![](image_35.png)
![](image_36.png)

**Cost of Living and Economic Pressure**

**1. Which countries have the highest and lowest reported CPI change?**

This analysis ranks countries by the reported percentage change in the Consumer Price Index. CPI change is used as an indicator of changes in the general price level, but it does not show that every household experiences the same change in its cost of living.

![](IMAGE_26.png) ![](image_27.png)

**2. How do gasoline prices compare, and what currency limitations affect interpretation?**

This comparison identifies differences in reported gasoline prices. The dataset description specifies gasoline price per litre in local currency, so direct cross-country comparisons can be misleading unless the values have been converted consistently to a common currency and reference date. Subsidies, taxes and price controls may also influence reported prices.

 ![](image_28.png) ![](image_29.png)


**3. What relationship, if any, is observed between CPI change and unemployment?**

The calculated correlation was 0.1119, indicating a very weak positive linear association between CPI change and unemployment in the available records. This is not strong evidence of a meaningful relationship and does not establish causation.
![](image_30.png)

**4. Which countries show notable differences across selected price indicators?**

This comparison places CPI change alongside gasoline prices to identify countries where the two indicators differ notably. For example, the results shared included Venezuela (CPI change 254.9; gasoline price 0) and South Sudan (187.9; 0.28). A reported zero gasoline price should not automatically be interpreted as fuel being free; it may reflect a subsidy, price-control arrangement, missing or rounded data, or a reporting issue that needs verification.

![](image_31.png)

## Tableau Dashboard and Visualisation

Tableau was used to present selected findings from the SQL analysis in a visual and accessible format. The dashboards are intended to help viewers compare countries, identify high and low values, and observe relationships between indicators without having to read every SQL result table. Visualisation also supports communication of the project's findings to audiences who may not work directly with SQL.
These interactive dashboards visualise global development indicators across 195 countries using the 2023 dataset. Built in Tableau, they complement the SQL analysis by highlighting country rankings, geographical differences and associations between economic, social and environmental indicators.
The dashboards cover global development, economic performance and cost of living, population and urbanisation, and environmental sustainability. They make it easier to compare countries and explore patterns that may not be immediately apparent in the raw data.
![](global_economic_performance_2023.png)
![](population_urbanisation_1.png)
![](population_urbanisation_2.png)
![](global_development_overview_2023.png)


## Recommendations

•	Economic planning should consider several indicators together, including GDP, unemployment, labour-force participation and taxation, rather than using GDP alone as a measure of development.

•	Employment policies should be informed by country-specific labour-market conditions and by the quality and comparability of unemployment data.

•	Countries should strengthen access to essential healthcare, including the availability of health professionals and measures that reduce excessive direct household health costs.

•	Education planning should examine progression from primary to tertiary education and investigate barriers that may prevent students from continuing to higher levels.

•	Environmental policies should consider total emissions alongside population, energy use, land use and forest conservation. Per-capita emissions and time-series data would provide additional context.

•	Population planning should distinguish total population from population density and the proportion of residents living in urban areas.

•	Price comparisons should use consistent currency conversions and clearly stated units. Policymakers should also consider local inflation, subsidies and household purchasing power.

•	Future analysis should combine country-level indicators with reliable time-series and contextual data to better understand changes and possible drivers.

## Limitations of the Study

•	The dataset represents a particular reference period and does not, by itself, show long-term trends or changes over time.

•	Some indicators contain missing values. Analyses that exclude missing records may use different country subsets, so results are not always based on an identical sample.

•	Country-level indicators may be collected using different definitions, reporting standards or reference dates, which can affect comparability.

•	Some monetary indicators, especially gasoline prices, may be reported in local currencies. Comparisons require consistent conversion and unit verification.

•	Extreme or unusual values may reflect genuine conditions, data-entry issues or differences in measurement. They require validation rather than automatic deletion.

•	Correlation measures linear association and does not establish causation or account for all relevant confounding factors.

•	The project uses selected indicators and does not capture every dimension of national development, inequality or quality of life.

## Conclusion

This project demonstrates how data preparation, SQL analysis and visualisation can be combined to examine global development indicators across six themes. By cleaning the Global Country Information Dataset 2023, querying it in SQLite and presenting selected results in Tableau, the project creates a structured basis for cross-country comparison and evidence-informed discussion.
The findings show that development indicators can tell different stories. Countries with large populations do not necessarily have the highest population density, and the observed relationships between economic, educational, health and environmental indicators vary in strength. The results should therefore be interpreted carefully, with attention to indicator definitions, missing information and the limits of correlation. Overall, the project highlights the value of data analytics in turning raw information into findings that can support research, planning and policy discussions.
 
