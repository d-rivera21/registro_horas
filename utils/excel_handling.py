import pandas as pd

# Function to get list of sheet names from Excel file
def get_sheet_names(file_path):
    """
    Reads an Excel file and returns a list of sheet names.
    
    Args:
        file_path (str): Path to the Excel file
        
    Returns:
        list: List of sheet names
    """
    excel_file = pd.ExcelFile(file_path)
    return excel_file.sheet_names

# Modified function to process all sheets and return normalized table
def process_excel_file(file_path):
    """
    Processes all sheets in an Excel file and returns a normalized DataFrame.
    
    Args:
        file_path (str): Path to the Excel file
        
    Returns:
        pandas.DataFrame: Normalized table with columns 
        ['nombre', 'TAREA', 'DESCRIPCION', 'DIA', 'HRS', 'TURNO', 'tipo']
    """
    # Get list of sheet names
    sheet_names = get_sheet_names(file_path)
    
    # Initialize list to store DataFrames from each sheet
    all_dfs = []
    
    # Process each sheet
    for sheet_name in sheet_names:
        # Read sheet
        df = pd.read_excel(file_path, sheet_name=sheet_name, header=None)
        nombre = sheet_name

        # Read row 1 and get first two values as a tuple
        row_1 = df.iloc[0, :].dropna()
        type_tuple = (row_1.iloc[0], row_1.iloc[1]) if len(row_1) >= 2 else (None, None)

        # Read row 2 from columns A to E (0 to 4) as headers
        headers = ['nombre'] + df.iloc[1, 0:5].tolist() + ['tipo']
        
        # Initialize result data for this sheet
        result_data = []

        # Read rows from 3 onwards for columns A to E (0 to 4)
        for _, row in df.iloc[2:, 0:5].iterrows():
            if row.notna().any():  # Only process non-empty rows
                row_data = [nombre] + row.tolist() + [type_tuple[0]]
                result_data.append(row_data)

        # Read rows from 3 onwards for columns G to K (6 to 10)
        for _, row in df.iloc[2:, 6:11].iterrows():
            if row.notna().any():  # Only process non-empty rows
                row_data = [nombre] + row.tolist() + [type_tuple[1]]
                result_data.append(row_data)

        # Create DataFrame for this sheet
        sheet_df = pd.DataFrame(result_data, columns=headers)
        all_dfs.append(sheet_df)
    
    # Concatenate all DataFrames into one
    final_df = pd.concat(all_dfs, ignore_index=True)
    
    return final_df
