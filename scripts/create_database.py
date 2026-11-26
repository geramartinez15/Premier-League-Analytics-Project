import pandas as pd     # pandas for CSV/excel files
import sqlite3          # need to work with database

df = pd.read_csv("../data/cleaned/premier_league_cleaned_data.csv")   # loads cleaned data into  dataframe
connection = sqlite3.connect("../database/premier_league.db")         # creates and connects to the database

df.to_sql("games", connection, if_exists="replace", index=False)      # adds dataframe to database as games table

connection.close()      # closes connection to database