from python.data_utils import clean_column_name


def test_clean_column_name():
    result = clean_column_name(" Customer Name ")

    assert result == "customer_name"