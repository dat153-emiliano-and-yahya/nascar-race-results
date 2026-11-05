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
| 05 | | | |
| 06 | | | |

## Source data

Where your data came from, why you chose it, and how it meets the project requirements.

Our source data is composed primarily of a main Kaggle database where we get all of our raw data (except for the car models) in addition to the new bridge tables we created based on that data. All of the importing we do comes from this source. We chose this data because it was quite complete, having several measurements and details, we haven’t covered it in class, and it allowed for a sufficiently complex database. It was also convenient for us to have everything in one place, allowing us to focus on a single file. Then, we have a Jayski site with which we get the information for what model two of our 3 manufacturers ran across our time period: Chevrolet and Ford. However, we don’t actually import anything from this file; we just use it to assign the correct models to the cars across years. We chose this file because, similarly, it allowed us to get the data for Chevrolet and Ford in the same place and for all years, even if we couldn’t get the Toyota ones. We wanted to have this information to get the most accuracy and completeness possible in our database. Finally, we have 3 announcements from Toyota telling us which models they used for each year, but similarly, we hardcoded this data instead of importing it, and this was the easiest way to get this data. 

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

Database Design

While there was nothing in our schema changes that would be visible on our ERD (since we didn’t add or drop any columns or tables), we did (among minor changes to some constraints listed in the migration log) make one important change in the specific data we’re storing in the column track_type of the tracks table based on a compromise we had to made due to scope considerations and time constraints. Specifically, we found that the Atlanta track was repaved and changed type in 2022, something we did not expect, as we initially assumed a track’s type couldn’t change. This caused a normalization issue during our pipeline phase because now the track table was storing two entries for that same track, causing issues down the line as in races where each race there was matched to both entries. To fix this, while we could have further normalized the data by creating a track_types table with start and end dates, we decided against it because we concluded that our database was sufficiently complex for the scope of this project, but we would have done it if we had run into this issue during the creation of our schema. 

How to Rebuild the Database (Rebuild Test)
Left join races, tracks, driver_teams, drivers, teams, and cars to race_results on their respective surrogate IDs
Select the columns driver_name, team_name, car_num, track_name, track_type, year, race_num, start_position, finish_position, laps_completed, laps_led, status, points_earned from there
Compare the cleaned flat data to the rebuilt data
Print how many rows were rebuilt vs how many rows are in the flat table (note, due to the issue with the track types explained above, the rebuilt table will not be identified as identical to the flat table, but in this case, this is a deliberate choice, not an indication something is wrong). 



## Analysis and reflection questions

### Data sourcing and integration

Data Sourcing and Integration
Finding our initial data from the Kaggle site, which contains the great majority of our data, was quite easy, but then finding the specific information for the tables we added later in Sprint 3 was more challenging because since it wasn’t a dataset we were importing, but rather dates we needed to know, this involved researching the specific information we needed so we could hardcode it into our data. For data cleaning, we performed the common step of stripping strings of unnecessary whitespace and then did our own steps based on what our data needed. For us, this was dropping tables that existed in the raw csv file but that we were not using for our actual data due to a wide variety of reasons specified in the corresponding section of our ETL notebook, reaming some of the columns in our raw file to fit the names in our schema, and explicitly casting some of the columns we identified in the profiling stage that had potentially troubling data types just to make sure they were how they needed to be going forward, even if polars could have guessed their types correctly. Our transformation involved separating our data into the 12 tables of our 3NF schema and populating them. 

### Design reflection

In the beginning, there were some challenges for us in seeing how to design our schema because we weren’t so sure about how NASCAR worked in some situations, so in that initial Sprint 2 phase we weren’t completely sure about our cardinalities and how our tables should look. In Sprint 3, our schema went through a major redesign that doubled the amount of tables it had and changed the composition of the main bridge table race_results. That involved a lot of thinking in order to see how to actually get the cardinalities right and what to include in each table so our schema conformed to 3NF. Then, during Sprint 4, we found out that one of our relationships, tracks and track types, was actually a many-to-many relationship instead of one-to-many relationship. However, since this was an exception we found for just one of our tracks, which had its type change within our database’s timeframe, by that point we decided to just keep the earlier type and not change our schema, because we thought the additional complexity of creating a new bridge table wasn’t justified by the scope of our project, but we concluded that if we had known that earlier, we would have further normalized the schema to model that relationship accurately. 

### Deployment and migration reflection

As of Sprint 4, our only migrations after the initial ones involved removing constraints that were no longer compatible with our data, so we didn’t run into any issues. However, we are able to begin to see the differences in designing empty versus designing full, since when designing empty you don’t actually know if the data is going to adhere to all the constraints you think it needs, and we can see this happening with data types and the overall schema design too. 

### Project outcomes and learning

So far, this project has allowed us to see how data can be stored more efficiently than in just a single table by having it in a normalized database. 

## Acknowledgments

Gemini, SQL4DS, Pete Benbow

_Any outside resources or tools that helped you._
