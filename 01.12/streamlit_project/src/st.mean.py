from requests import head
import numpy as np
import pandas as pd
import streamlit as st
from pathlib import Path
import plotly.express as px
from charts import get_map

st.set_page_config('Clifornia Housing Data', page_icon=':house:',layout='wide')

SRC_DIR = Path(__file__).parent
PROJECT_DIR = SRC_DIR.parent
DATA_DIR = PROJECT_DIR / 'data'
CSV_FILE_PATH = DATA_DIR / 'housing.csv'




@st.cache_data
def get_dataframe():
    return pd.read_csv(CSV_FILE_PATH)

df = get_dataframe()

tab1 , tab2 = st.tabs(['Data Exploration', 'Data Science'])



with tab1:
    st.header('Data')


    if st.checkbox('show all rows',value= False ):
        st.dataframe(df)
    else:
        st.dataframe(df.head())

    st.header('Map')
    fig= get_map(df)
  
    st.plotly_chart(fig,width='stretch')


with tab2:
    st.text('Ozee')