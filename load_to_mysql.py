import pandas as pd
from sqlalchemy import create_engine

# Load cleaned HR dataset
df = pd.read_csv("data/cleaned_data.csv")

# Connect MySQL
engine = create_engine(
    "mysql+pymysql://root:1234@localhost/workforce_db"
)

# Push data into MySQL
df.to_sql(
    name='employees',
    con=engine,
    if_exists='replace',
    index=False
)

print("HR data imported successfully!")