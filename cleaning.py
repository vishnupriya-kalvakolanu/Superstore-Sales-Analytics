import pandas as pd

# Load dataset
df = pd.read_csv("superstore.csv")

# Check basic info
print(df.info())
print(df.head())

# Handle missing values
df = df.dropna()

# Convert dates
df['Order Date'] = pd.to_datetime(df['Order Date'])
df['Ship Date'] = pd.to_datetime(df['Ship Date'])

# Create Profit Margin column
df['Profit Margin'] = (df['Profit'] / df['Sales']) * 100

# Save cleaned data
df.to_csv("superstore_cleaned.csv", index=False)
