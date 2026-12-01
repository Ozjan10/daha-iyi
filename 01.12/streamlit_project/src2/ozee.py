from pathlib import Path
import pandas as pd
import streamlit as st
from map211 import get_map

st.set_page_config("Ozee ve evleri", page_icon=':house_with_garden:', layout="wide")

CSV_FILE_PATH = Path(__file__).parent.parent / "data" / "housing.csv"


@st.cache_data
def get_dataframe():
    return pd.read_csv(CSV_FILE_PATH)


df = get_dataframe()

tab1, tab2 = st.tabs(["home", "salam"])

with tab1:
    st.header("Ozee's data")
    show_all = st.checkbox("Show all ozees")
    st.dataframe(df if show_all else df.head())

    st.header("211 Map")
    st.plotly_chart(get_map(df), use_container_width=True)

with tab2:
    st.text("say hi to ozee")