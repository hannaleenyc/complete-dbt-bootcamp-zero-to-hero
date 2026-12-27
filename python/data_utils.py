def clean_column_name(column_name):
    return column_name.strip().lower().replace(" ", "_")
print(clean_column_name(" Customer Name "))