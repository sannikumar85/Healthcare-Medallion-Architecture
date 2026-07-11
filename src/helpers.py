"""
Helper Functions
"""

import pandas as pd


def read_csv(file_path):
    return pd.read_csv(file_path)


def row_count(df):
    return len(df)


def column_count(df):
    return len(df.columns)


def show_schema(df):
    print(df.dtypes)


def show_nulls(df):
    print(df.isnull().sum())


def remove_duplicates(df):
    return df.drop_duplicates()