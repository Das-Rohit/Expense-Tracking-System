import streamlit as st
import requests
import pandas as pd
import plotly.express as px

API_URL = "http://127.0.0.1:8000"

st.set_page_config(
    page_title="Expense Tracker",
    layout="wide"
)

st.title("💰 Expense Tracker Dashboard")

menu = st.sidebar.radio(
    "Navigation",
    [
        "Dashboard",
        "Add Expense",
        "View Expenses"
    ]
)

# ==========================
# DASHBOARD
# ==========================

if menu == "Dashboard":

    st.header("📊 Analytics Dashboard")

    dashboard = requests.get(
        f"{API_URL}/analytics/dashboard"
    ).json()

    col1, col2 = st.columns(2)

    with col1:
        st.metric(
            "Total Expenses",
            dashboard["total_expenses"]
        )

    with col2:
        st.metric(
            "Transactions",
            dashboard["total_transactions"]
        )

    pie_data = requests.get(
        f"{API_URL}/analytics/pie-chart"
    ).json()

    pie_df = pd.DataFrame({
        "Category": pie_data["labels"],
        "Amount": pie_data["values"]
    })

    fig = px.pie(
        pie_df,
        names="Category",
        values="Amount",
        title="Expenses by Category"
    )

    st.plotly_chart(
        fig,
        use_container_width=True
    )

    bar_data = requests.get(
        f"{API_URL}/analytics/bar-chart"
    ).json()

    bar_df = pd.DataFrame({
        "Category": bar_data["categories"],
        "Amount": bar_data["amounts"]
    })

    fig2 = px.bar(
        bar_df,
        x="Category",
        y="Amount",
        title="Category Spending"
    )

    st.plotly_chart(
        fig2,
        use_container_width=True
    )

# ==========================
# ADD EXPENSE
# ==========================

elif menu == "Add Expense":

    st.header("➕ Add Expense")

    title = st.text_input(
        "Title"
    )

    amount = st.number_input(
        "Amount",
        min_value=0.0
    )

    category = st.text_input(
        "Category"
    )

    if st.button("Add Expense"):

        data = {
            "title": title,
            "amount": amount,
            "category": category
        }

        response = requests.post(
            f"{API_URL}/expenses/",
            json=data
        )

        if response.status_code == 200:

            st.success(
                "Expense Added Successfully"
            )

        else:

            st.error(
                "Failed to Add Expense"
            )

# ==========================
# VIEW EXPENSES
# ==========================

elif menu == "View Expenses":

    st.header("📋 All Expenses")

    response = requests.get(
        f"{API_URL}/expenses/"
    )

    if response.status_code == 200:

        expenses = response.json()

        if expenses:

            df = pd.DataFrame(
                expenses
            )

            st.dataframe(
                df,
                use_container_width=True
            )

        else:

            st.info(
                "No Expenses Found"
            )