import pandas as pd
pd.set_option('display.max_columns', None)
pd.set_option('display.max_colwidth', None)
pd.set_option('display.max_rows', 50)

df_customers = pd.read_csv("olist_customers_dataset.csv", sep=",")
df_geolocation = pd.read_csv("olist_geolocation_dataset.csv", sep=",")
df_order_items = pd.read_csv("olist_order_items_dataset.csv", sep=",")
df_order_payments = pd.read_csv("olist_order_payments_dataset.csv", sep=",")
df_order_reviews = pd.read_csv("olist_order_reviews_dataset.csv", sep=",")
df_orders = pd.read_csv("olist_orders_dataset.csv", sep=",")
df_products = pd.read_csv("olist_products_dataset.csv", sep=",")
df_sellers = pd.read_csv("olist_sellers_dataset.csv", sep=",")

def gerar_relatorio_dataframe(df: pd.DataFrame, arquivo: str = "relatorio.txt"):
    with open(arquivo, "w", encoding="utf-8") as f:
        f.write(f"Quantidade de linhas: {len(df)}\n")
        f.write(f"Quantidade de colunas: {len(df.columns)}\n\n")
        f.write("Colunas e tipos:\n")
        for col in df.columns:
            f.write(f" - {col}: {df[col].dtype}\n")
        f.write("\n")
        f.write("Exemplo da primeira linha:\n")
        primeira_linha = df.iloc[0]
        for col in df.columns:
            f.write(f" - {col}: {primeira_linha[col]}\n")
        f.write("\n")
        f.write("Estatísticas descritivas:\n")
        descricoes = df.describe(include="all")
        f.write(descricoes.to_string())
        f.write("\n")
        f.write("\nMedianas:\n")
        for col in df.select_dtypes(include="number").columns:
            f.write(f" - {col}: {df[col].median()}\n")

    print(f"Relatório salvo em {arquivo}")

gerar_relatorio_dataframe(df_customers, "df_customers.txt")
gerar_relatorio_dataframe(df_geolocation, "df_geolocation.txt")
gerar_relatorio_dataframe(df_order_items, "df_order_items.txt")
gerar_relatorio_dataframe(df_order_payments, "df_order_payments.txt")
gerar_relatorio_dataframe(df_order_reviews, "df_order_reviews.txt")
gerar_relatorio_dataframe(df_orders, "df_orders.txt")
gerar_relatorio_dataframe(df_products, "df_products.txt")
gerar_relatorio_dataframe(df_sellers, "df_sellers.txt")
