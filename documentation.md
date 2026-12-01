# Project Documentation

## Project team

_List each teammate, then record who held each role every sprint._

*Since we are a team of two, we'll be leaving the Scrum Master field blank, but really we both worked as Scrum Master. 

| Sprint | Product Owner | Scrum Master | Developer |
|--------|---------------|--------------|-----------|
| 01 |Emiliano | | Yahya |
| 02 | Yahya | | Emiliano |
| 03 | Emiliano | | Yahya |
| 04 | Yahya|  | Emiliano |
| 05 | Emiliano | | Yahya |
| 06 | Yahya | | Emiliano |

## Source data

Where your data came from, why you chose it, and how it meets the project requirements.

Our source data is composed primarily of a main Kaggle database where we get all of our raw data (except for the car models) in addition to the new bridge tables we created based on that data. All of the importing we do comes from this source. We chose this data because it was quite complete, having several measurements and details, we haven’t covered it in class, and it allowed for a sufficiently complex database. It was also convenient for us to have everything in one place, allowing us to focus on a single file. Then, we have a Jayski site with which we get the information for what model two of our 3 manufacturers ran across our time period: Chevrolet and Ford. However, we don’t actually import anything from this file; we just use it to assign the correct models to the cars across years. We chose this file because, similarly, it allowed us to get the data for Chevrolet and Ford in the same place and for all years, even if we couldn’t get the Toyota ones. We wanted to have this information to get the most accuracy and completeness possible in our database. Finally, we have 3 announcements from Toyota telling us which models they used for each year, but similarly, we hardcoded this data instead of importing it, and this was the easiest way to get this data. 

### 1. NASCAR Cup Series Race & Points Data (2017–2024)

- **Dataset Name:** NASCAR 2017–2024 Full Race & Points Data
- **Source / Link:** [Kaggle Dataset by joeah99](https://www.kaggle.com/datasets/joeah99/nascar-2017-2024-full-race-points-data?resource=downloadResults)
- **Date Retrieved:** October 29, 2026
- **License / Terms of Use:** Open Data / Subject to Kaggle Terms of Service and original platform licensing (intended for public analytical and educational use).

### 2. Ford & Chevrolet Manufacturer Model History

- **Dataset Name:** Jayski Cup Series Manufacturer Statistics & Nameplate History
- **Source / Link:** [Jayski Cup Manufacturers Stats](https://www.jayski.com/nascar-cup-series/cup-manufacturers-stats/)
- **Date Retrieved:** November 3, 2026
- **License / Terms of Use:** Copyright © Jayski's Silly Season Site / NASCAR Digital Media Network. Used under Fair Use guidelines for educational and academic research.

### 3. Toyota Camry XSE Body Transition (2024)

- **Dataset Name:** 2024 Toyota Camry XSE Cup Series Reveal Announcement
- **Source / Link:** [NASCAR.com Toyota Camry XSE Press Release](https://www.nascar.com/news-media/2023/11/27/toyota-unveils-new-camry-xse-for-2024-cup-series/)
- **Date Retrieved:** November 3, 2026
- **License / Terms of Use:** Official Media Press Release / NASCAR Digital Media Rights. Used under Fair Use for academic research and documentation.

### 4. Toyota Camry TRD Next Gen Transition (2022–2023)

- **Dataset Name:** NASCAR Next Gen Manufacturer Unveiling (Toyota Camry TRD)
- **Source / Link:** [Motor Sport Magazine Article](https://www.motorsportmagazine.com/articles/us-scene/nascar/nascar-unveils-next-gen-camaro-mustang-and-camry-for-2022-season/)
- **Date Retrieved:** November 3, 2026
- **License / Terms of Use:** Public Media/Editorial Press Release. Used under Fair Use for academic documentation.

### 5. Toyota Gen-6 Camry Historical Record (2017–2021)

- **Dataset Name:** Toyota Racing Heritage & Gen-6 Cup Series Specs
- **Source / Link:** [Jayski Cup Manufacturers Stats](https://www.jayski.com/nascar-cup-series/cup-manufacturers-stats/)
- **Date Retrieved:** November 3, 2026
- **License / Terms of Use:** Copyright © Jayski's Silly Season Site / NASCAR Digital Media Network. Used under Fair Use for academic research.

## Table Source Mapping

| Table | Source |
|---------|---------|
| drivers | External Data Set (Kaggle) - Directly from raw data |
| teams | External Data Set (Kaggle) - Directly from raw data |
| cars | External Data Set (Kaggle) - Directly from raw data |
| manufacturers | External Data Set (Kaggle) - Directly from raw data |
| tracks | External Data Set (Kaggle) - Directly from raw data |
| series | External Data Set (Kaggle). Not a column in Kaggle, but the raw database was about the NASCAR Cup Series, so that is where we obtained the series information. Included to allow future expansion. |
| driver_teams | External Data Set (Kaggle). Values come from the raw data, but this is a bridge table created from drivers and teams. |
| models | External Data Sets (Jayski + Toyota Press Releases). |
| races | External Data Set (Kaggle). Year and race number come directly from the raw data; track information comes from the tracks table. |
| team_cars | External Data Set (Kaggle). Bridge table joining driver_teams and cars. Start and end dates are calculated from the minimum and maximum dates found in the source data. |
| car_models | External Data Sets (Jayski + Toyota Press Releases). Uses information from the models table. |
| race_results | External Data Set (Kaggle). Race ID, driver team ID, and car ID come from their respective tables; all remaining values come directly from the raw data. |
## Database design

_Your 3NF analysis, your ER diagram (saved in `images/` and embedded here), and a description of each table, view, and function/procedure._

### a. Functional dependencies

1. drivers
   
driver_id -> driver_name
No other dependencies.

<br>

2. teams
   
team_id -> team_name
No other dependencies.

<br>

3. driver_teams

driver_team_id -> driver_id, team_id
No other dependencies.

<br>

4. cars

car_id -> car_num
No other dependencies.

<br>

5. manufacturers
   
manufacturer_id -> manufacturer_name
No other dependencies.

<br>

6. models
   
model_id -> manufacturer_id, model_name
No other dependencies.

<br>

7. car_models
   
car_model_id -> car_id, model_id, start_date, end_date
No other dependencies.

<br>

8. team_cars
   
team_car_id -> driver_team_id, car_id, start_date, end_date
No other dependencies.

<br>

9. tracks
    
track_id -> track_name, track_type
No other dependencies.

<br>

10. series
    
series_id -> series_name
No other dependencies.

<br>

11. races
    
race_id -> track_id, year, race_num, series_id
No other dependencies.

<br>

12. race_results
result_id -> race_id, driver_team_id, car_id, start_position, finish_position, laps_completed, laps_led, status, points_earned
No other dependencies.


<br><br>


### b. Normal form checks

#### First Normal Form (1NF)

<br>

**drivers**

driver_id, as a primary key, is by definition unique and so holds a single, atomic value.

driver_name only holds the name of one driver.

<br>

**teams**

team_id, as a primary key, is by definition unique and so holds a single, atomic value.

team_name only holds the name of one team.

<br>

**cars**

car_id, as a primary key, is by definition unique and so holds a single, atomic value.

car_num only holds a single car entry number.

<br>

**manufacturers**

manufacturer_id, as a primary key, is by definition unique and so holds a single, atomic value.

manufacturer_name only holds the name of one manufacturer.

<br>

**models**

model_id, as a primary key, is by definition unique and so holds a single, atomic value.

manufacturer_id, as a foreign key, holds a single referencing ID value.

model_name only holds the name of one vehicle model.

<br>

**tracks**

track_id, as a primary key, is by definition unique and so holds a single, atomic value.

track_name only holds the name of one track.

track_type only holds a single track type classification.

<br>

**series**

series_id, as a primary key, is by definition unique and so holds a single, atomic value.

series_name only holds the name of one racing series.

<br>

**driver_teams**

driver_team_id, as a primary key, is by definition unique and so holds a single, atomic value.

driver_id, as a foreign key, holds a single referencing driver ID.

team_id, as a foreign key, holds a single referencing team ID.

<br>

**team_cars**

team_car_id, as a primary key, is by definition unique and so holds a single, atomic value.

driver_team_id, as a foreign key, holds a single referencing driver-team ID.

car_id, as a foreign key, holds a single referencing car ID.

start_date holds a single calendar date value.

end_date holds a single calendar date value.

<br>

**car_models**

car_model_id, as a primary key, is by definition unique and so holds a single, atomic value.

car_id, as a foreign key, holds a single referencing car ID.

model_id, as a foreign key, holds a single referencing model ID.

start_date holds a single calendar date value.

end_date holds a single calendar date value.

<br>

**races**

race_id, as a primary key, is by definition unique and so holds a single, atomic value.

track_id, as a foreign key, holds a single referencing track ID.

series_id, as a foreign key, holds a single referencing series ID.

year holds a single calendar year integer value.

race_num holds a single race event number.

<br>

**race_results**

result_id, as a primary key, is by definition unique and so holds a single, atomic value.

race_id, as a foreign key, holds a single referencing race ID.

driver_team_id, as a foreign key, holds a single referencing driver-team ID.

car_id, as a foreign key, holds a single referencing car ID.

start_position holds a single integer starting position.

finish_position holds a single integer finishing position.

laps_completed holds a single integer count of completed laps.

laps_led holds a single integer count of laps led.

status holds a single finishing status description.

points_earned holds a single integer point total.

<br>

Second Normal Form (2NF)
There are no composite keys in the design, so the whole database is in 2nd normal form by definition.

<br>

#### Third Normal Form (3NF)

<br>

**drivers**

driver_name only depends on driver_id, the primary key, and nothing else.

<br>

**teams**

team_name only depends on team_id, the primary key, and nothing else.

<br>

**cars**

car_num only depends on car_id, the primary key, and nothing else.

<br>

**manufacturers**

manufacturer_name only depends on manufacturer_id, the primary key, and nothing else.

<br>

**models**

The non-key column model_name only depends on model_id, the primary key, and nothing else.

<br>

**tracks**

track_name and track_type only depend on track_id, the primary key, and nothing else.

<br>

**series**

series_name only depends on series_id, the primary key, and nothing else.

<br>

**driver_teams**

This table, only serving to bridge the many-to-many relationship between drivers and teams, has no non-key columns and is therefore in third normal form.

<br>

**team_cars**

The non-key columns start_date, and end_date only depend on team_car_id, the primary key, and nothing else.

<br>

**car_models**

The non-key columns start_date, and end_date only depend on car_model_id, the primary key, and nothing else.

<br>

**races**

The non-key columns year, and race_num only depend on race_id, the primary key, and nothing else.

<br>

**race_results**

The non-key columns start_position, finish_position, laps_completed, laps_led, status, and points_earned only depend on result_id, the primary key, and nothing else.

<br>

c. Resolving your Sprint 02 flags

We expected this:

<br>

**Potential redundancy:**

Having team_id and manufacturer_id in race_results since it could be the same for many entries, but it’s put in there to protect against drivers changing teams and/or teams changing manufacturers, which does happen. 

<br>

What turned out to be true, was that it was resolved. It was a real normalization problem, so we created the driver_teams, and car_models bridge tables to store that information in race_results as simply driver_team_id and car_id, storing a unique combination of a driver, a team, and their car (which contains the information about its manufacturer) without having to repeat the same values so much. 

<br>

### d. Worked Decomposition


#### 1. "Before" Version (Sprint 02 `race_results` Table)

In our Sprint 02 draft, entity relationships were stored directly inside `race_results`:

| `result_id` | `race_id` | `driver_id` | `team_id` | `manufacturer_id` | `car_number` | `start_position` | `finish_position` | `laps_completed` | `laps_led` | `status` | `points_earned` |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **1** | 101 | 10 (Erik Jones) | 5 (Legacy Motor Club) | 1 (Chevrolet) | 42 | 25 | 37 | 0 | 0 | Crash | 1 |
| **2** | 102 | 10 (Erik Jones) | 5 (Legacy Motor Club) | 1 (Chevrolet) | 42 | 12 | 10 | 500 | 15 | Running | 32 |
| **3** | 201 | 10 (Erik Jones) | 5 (Legacy Motor Club) | 2 (Toyota) | 42 | 15 | 8 | 200 | 2 | Running | 34 |
| **4** | 202 | 10 (Erik Jones) | 5 (Legacy Motor Club) | 2 (Toyota) | 42 | 8 | 31 | 305 | 0 | Running | 6 |

*(Note: Entity names in parentheses are included for readability; the table stored foreign key integers).*

---

#### 2. Anomalies Caused by the Sprint 02 Design

* **Insertion Anomaly:** We cannot record that Legacy Motor Club (`team_id: 5`) signed Erik Jones (`driver_id: 10`) or agreed to switch car `#42` to Toyota (`manufacturer_id: 2`) for the 2024 season *before* a race actually occurs. Because `race_results` requires race-specific metrics like `start_position`, `finish_position`, `laps_completed`, and `status`, we would be forced to insert dummy or fake race performance rows just to log future contract and affiliation data.
  
* **Update Anomaly:** If we discover that car `#42` ran a different manufacturer or team during a specific stretch of races, or if a team reassignment was entered incorrectly, we have to perform updates across dozens or hundreds of historical rows in `race_results`. If an update query misses Row 3 or Row 4, our race history becomes inconsistent.
  
* **Deletion Anomaly:** If the 2024 race results (Rows 3 and 4) are deleted or purged from the database, we completely lose all historical record that Legacy Motor Club (`team_id: 5`) ever ran car `#42` with Toyota (`manufacturer_id: 2`).

---

#### 3. "After" Version (Sprint 03 Decomposed Schema)

In Sprint 03, we eliminated these anomalies by removing `driver_id`, `team_id`, `manufacturer_id`, and `car_number` from `race_results`. We decomposed them into dedicated lookup tables (`cars`, `models`), temporal bridge tables (`driver_teams`, `team_cars`, `car_models`), and a clean event fact table (`race_results`).

##### Table: `cars`
| `car_id` | `car_num` |
| :--- | :--- |
| **102** | 42 |

##### Table: `driver_teams`
| `driver_team_id` | `driver_id` | `team_id` |
| :--- | :--- | :--- |
| **15** | 10 (Erik Jones) | 5 (Legacy Motor Club) |

##### Table: `team_cars` (Temporal Bridge)
| `team_car_id` | `driver_team_id` | `car_id` | `start_date` | `end_date` |
| :--- | :--- | :--- | :--- | :--- |
| **1** | 15 | 102 | 2023-01-01 | NULL |

##### Table: `car_models` (Temporal Bridge)
| `car_model_id` | `car_id` | `model_id` | `start_date` | `end_date` |
| :--- | :--- | :--- | :--- | :--- |
| **1** | 102 | 10 (Camaro ZL1 / Chevy) | 2023-01-01 | 2023-12-31 |
| **2** | 102 | 20 (Camry XSE / Toyota) | 2024-01-01 | NULL |

##### Table: `race_results` (Decomposed Fact Table)
| `result_id` | `race_id` | `driver_team_id` | `car_id` | `start_position` | `finish_position` | `laps_completed` | `laps_led` | `status` | `points_earned` |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **1** | 101 | 15 | 102 | 25 | 37 | 0 | 0 | Crash | 1 |
| **2** | 102 | 15 | 102 | 12 | 10 | 500 | 15 | Running | 32 |
| **3** | 201 | 15 | 102 | 15 | 8 | 200 | 2 | Running | 34 |
| **4** | 202 | 15 | 102 | 8 | 31 | 305 | 0 | Running | 6 |

---

How the Anomalies Are Eliminated:

* **Insertion:** Future driver contracts, team affiliations, and manufacturer switches can now be inserted into `driver_teams`, `team_cars`, or `car_models` at any time using `start_date` and `end_date`, without needing any rows to exist in `race_results`.
  
* **Update:** Team and driver pairings now exist in exactly **one place** (`driver_teams`). Updating a driver's team association or a car's model now only requires changing a single date range row in a bridge table, which immediately applies to all historical queries without touching `race_results`.
  
* **Deletion:** Deleting rows from `race_results` now only removes performance stats for a specific race day. The underlying entity pairings and historical timeline in `team_cars` and `car_models` remain intact.

<br>

e) ER Diagram

<img width="1393" height="958" alt="DAT 153 Project - NASCAR Database" src="https://github.com/user-attachments/assets/e00c0181-b90c-44ba-8c56-fa2719cb2106" />

<br>

For Sprint 4, while there was nothing in our schema changes that would be visible on our ERD (since we did not add or remove any columns or tables), we did make one important change regarding the data stored in the `track_type` column of the `tracks` table.

Specifically, we discovered that the Atlanta track was repaved and changed track type in 2022. Initially, we assumed a track's type would never change. This caused a normalization issue during our ETL process because the `tracks` table contained two entries for the same track, which then caused races at that track to match multiple records.

To address this issue, we considered further normalizing the schema by creating a `track_types` table with start and end dates. However, we decided against this due to project scope and time constraints. We concluded that the database was already sufficiently complex, although we would likely have implemented this solution if we had discovered the issue during the schema design phase.

<br>

Views, Functions, and Indexes

**View: vw_driver_race_performance**: This view provides a dashboard race analysts could use by showing the performance of each driver across all races. It shows the year of a race, the number of that race, the name of the track of that race, the track's type, the driver's name, their team's name, their car number, their starting and finish positions, the computed value from our function (described in more detail below) that represents the amount of positions gained by the driver in that race, the laps completed by them, the laps led by them, the points they earned in that race and their status at the end. It is essentially like having the flat table, only that here the columns are presented in a more logical order (less relevant columns not showing), and most importantly, the results are always up-to-date and accurate (anomaly-free) when the query is run. It is saving the hassle of having to do this complex 6-table join by having it ready and it is not materialized because the point of it is for it to be up-to-date.

<br>

**Function: fn_positions_gained(p_start_position INTEGER, p_finish_position INTEGER):** This function calculates the net positions gained by a driver in a race. It is calculated by the taking the p_start_position parameter (what position the driver started the race in) and subtracting it from the p_finish_position parameter (what position the driver finished the race in). It is done in this order, and not the finish position minus the starting position which might seem more intuitive, because in a race a lower number means a higher finishing position, and calculating it the other way around would give the opposite information. To illustrate this, if a driver started the race in position 24 and ended it in position 5, they gained 24-5 = 19 positions. If we did this the other way around, the math would tell us that they gained 5-24 = -19 positions, or in other words, lost 19 positions, which is not true. An example call of it is as follows:

<br>

SELECT 
    r.year,
    r.race_num,
    rr.start_position,
    rr.finish_position,
    fn_positions_gained(rr.start_position, rr.finish_position) AS positions_gained
FROM race_results rr
JOIN races r ON rr.race_id = r.race_id
WHERE rr.finish_position = 1
ORDER BY r.year DESC, r.race_num DESC
LIMIT 5;

<br>

This query shows us the net positions gained by the winners of the 5 most recent races, i.e. how many positions higher up did they end in compared to where they started. 

<br>

**Index: ix_race_results_finish_position:** This is an index on the finish_position column in race_results. It was made because filtering by that specific column would be pretty common, for example to get the winner of a race or group of races (finish_position = 1), to get the podium of a race or group of races (finish_position >= 3), or any other placement that could be of interest or need to the person querying the database. 

<br>

For the following example query:

<br>

EXPLAIN ANALYZE 
SELECT * 
FROM race_results 
WHERE finish_position = 1;

<br>

EXPLAIN ANALYZE showed an execution time of 2.273 ms without the index, removing 11021 rows through a sequential scan, compared to 1.057 ms through a bitmap index scan, a reduction of more than half, proving the effectiveness of the index. 

# How to Rebuild the Database (Rebuild Test)

1. Left join `races`, `tracks`, `driver_teams`, `drivers`, `teams`, and `cars` to `race_results` using their respective surrogate IDs.
2. Select the columns:
   - `driver_name`
   - `team_name`
   - `car_num`
   - `track_name`
   - `track_type`
   - `year`
   - `race_num`
   - `start_position`
   - `finish_position`
   - `laps_completed`
   - `laps_led`
   - `status`
   - `points_earned`
3. Compare the cleaned flat data to the rebuilt data.
4. Print how many rows were rebuilt versus how many rows exist in the flat table.

> Note: Due to the Atlanta track type issue described above, the rebuilt table will not be identical to the flat table. This is an intentional design decision rather than an error.




## Analysis and reflection questions

### Data sourcing and integration

Data Sourcing and Integration
Finding our initial dataset on Kaggle was straightforward because it contained the great majority of our required data. However, obtaining information for the tables added later in Sprint 3 was more challenging because it required researching specific historical information rather than importing additional datasets.

For data cleaning, we stripped unnecessary whitespace from strings and performed additional project-specific cleaning steps. These included:

- Dropping columns from the raw CSV that were not needed in our schema.
- Renaming columns to align with our database schema.
- Explicitly casting selected columns to ensure correct data types.

Our transformation process involved separating the raw data into the twelve tables of our 3NF schema and populating each table appropriately.
### Design reflection


At the beginning of the project, one challenge was understanding NASCAR well enough to design the schema correctly. During Sprint 2, we were not completely confident about all cardinalities and relationships.

In Sprint 3, the schema underwent a major redesign that doubled the number of tables and changed the composition of the `race_results` table. This required substantial analysis to ensure that all relationships were represented correctly and that the schema satisfied Third Normal Form (3NF).

During Sprint 4, we discovered that tracks and track types represented a many-to-many relationship rather than a one-to-many relationship. However, because this issue only affected one track during the timeframe of our dataset, we decided not to introduce additional complexity into the schema. If this issue had been known earlier in the project, we would likely have normalized the schema further to represent the relationship accurately.

### Deployment and migration reflection

As of Sprint 4, our migrations beyond the initial schema creation primarily involved removing constraints that were no longer compatible with the data. Consequently, we did not encounter any major migration issues.

This process helped demonstrate the difference between designing a schema theoretically and designing one with actual data. Working with real data revealed limitations in some assumptions regarding constraints, data types, and schema design.

Similarly, as of Sprint 5, we did not run into any issues, since views, functions, and indexes not affecting the structure of the data or the values themselves made the fact that there was data already inside not particularly problematic. For security, we did run into the issue of not being able to create a role, but that was due to factors outside of our control which affected everyone involved in this project, not just us. If we were setting this database up for production use, taking factors such as downtime or data loss into account, we would have probably created more indexes, views, and functions according to the needs of the client to speed up and make more convenient whatever would have been prudent to speed up and make more convenient, and we would have found a way to introduce security to prevent data loss or alteration. 

As of the sixth and final sprint, we have faced no further issues.

### Project outcomes and learning

So far, this project has allowed us to see how data can be stored more efficiently than in just a single table by having it in a normalized database. Furthermore, it has allowed us to see the tools we can employ to make the use of the database as easy as possible for its users. It has made us think of all the times we have clicked on a button on a website or app where a view, function, or index was somehow involved. Finally, the November 12 lesson on SQL injection, the preview for what we ended up checking for the second part of the fifth deliverable in Sprint 5, let us understand why it was important for us to have checked that, given the ease with which such attacks can be made. Although not something we did directly in this project, that class also let us see from the searching demonstrations we did with the library catalog that whenever we're using a search bar in any kind of program we might as well be implicitly writing a SELECT statement, being declarative by specifying what we want just like how SQL queries are. This helped us realize how databases can be used for actual business purposes and for that reason how important it is to have them done correctly and efficiently. As we wrap up the project in Sprint 6, we are able to say we have acquired a good understanding of the use of databases in the real world. 


## Acknowledgments

Gemini: Following the designation of the project as a yellow assignment, we used Gemini to help us get our ideas, structure, and code clear when we were stuck and didn’t know how to proceed, after already thinking about what we wanted to do and devising a way to do it, trying our best to do it right ourselves first and only then resorting to it when we really needed help and didn’t have time in our schedules to go to office hours before the deadline. It was especially important in Sprint 3, to tackle the normalization challenges we faced after we really couldn’t figure it out ourselves, and Sprint 4, to get our Polars syntax correct when we didn’t understand the errors we were getting (since we were both unfamiliar with the language) and for help when we felt stuck doing tasks we didn’t know how to write code for and couldn’t find elsewhere. 

SQL4DS: We used it to understand and clear up any concepts behind tasks throughout the sprints. It was especially important during Sprint 4 to review and fully understand Polars. 

Prof. Pete Benbow - As our professor, he was instrumental throughout our project, giving us guidance when we needed it through many appointments booked and feedback on our progress, especially early on when we were beginning to create our normalized structure. 






