import pandas as pd


def clean_retail_data(df):
    data = df.copy()
    cleaning_log = {}

    # Convert invoice date
    data['InvoiceDate'] = pd.to_datetime(data['InvoiceDate'])

    # Recover missing product descriptions
    description_map = (
        data.dropna(subset=['Description'])
        .groupby('StockCode')['Description']
        .agg(lambda x: x.mode().iloc[0])
    )

    missing_before = data['Description'].isna().sum()

    data['Description'] = data['Description'].fillna(
        data['StockCode'].map(description_map)
    )

    cleaning_log['Descriptions recovered'] = (
        missing_before - data['Description'].isna().sum()
    )

    # Remove exact duplicate records
    duplicates = data.duplicated().sum()
    data = data.drop_duplicates().copy()

    cleaning_log['Duplicates removed'] = duplicates

    # Flag unusual transactions
    data['Is_Cancellation'] = (
        data['Invoice'].astype(str).str.startswith('C')
    )

    data['Is_Negative_Quantity'] = data['Quantity'] < 0
    data['Is_Negative_Price'] = data['Price'] < 0
    data['Is_Zero_Price'] = data['Price'] == 0

    # Record cleaning results
    cleaning_log['Missing descriptions remaining'] = data['Description'].isna().sum()
    cleaning_log['Missing customer IDs'] = data['Customer ID'].isna().sum()
    cleaning_log['Cancellation records'] = data['Is_Cancellation'].sum()
    cleaning_log['Negative quantity records'] = data['Is_Negative_Quantity'].sum()
    cleaning_log['Negative price records'] = data['Is_Negative_Price'].sum()
    cleaning_log['Zero price records'] = data['Is_Zero_Price'].sum()
    cleaning_log['Final row count'] = len(data)

    return data, cleaning_log