import plotly.express as px


def get_map(df):
    return px.scatter_map(
        df,
        lat="latitude",
        lon="longitude",
        zoom=4,
        size="population",
        color="median_house_value",
        color_continuous_scale="jet",
        title="Ozee's 211 Map",
    )