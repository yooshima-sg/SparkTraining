from pyspark.sql import SparkSession


def main():
    spark = SparkSession.builder.appName("Example").getOrCreate()

    data = [
        ("Alice", 28, "Engineer"),
        ("Bob", 34, "Data Scientist"),
        ("Charlie", 45, "Manager"),
        ("Diana", 29, "Engineer"),
    ]

    columns = ["Name", "Age", "Occupation"]

    df = spark.createDataFrame(data, columns)

    df.show()
    df.printSchema()


if __name__ == "__main__":
    main()
