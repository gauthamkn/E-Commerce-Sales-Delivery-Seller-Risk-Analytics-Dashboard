import pandas as pd
from sqlalchemy import create_engine
from vaderSentiment.vaderSentiment import SentimentIntensityAnalyzer

engine = create_engine(
    "mysql+pymysql://root:YOUR_PASSWORD@localhost:3306/ai_ecommerce_analytics"
)

reviews = pd.read_sql(
    """
    SELECT review_id, order_id, review_comment
    FROM reviews
    """,
    engine
)

analyzer = SentimentIntensityAnalyzer()

def get_sentiment(text):
    if pd.isna(text):
        return "Neutral", 0.0

    score = analyzer.polarity_scores(str(text))["compound"]

    if score >= 0.05:
        return "Positive", score
    elif score <= -0.05:
        return "Negative", score
    else:
        return "Neutral", score

reviews[["sentiment_label", "sentiment_score"]] = reviews[
    "review_comment"
].apply(lambda x: pd.Series(get_sentiment(x)))

def complaint_category(text):
    text = str(text).lower()

    if "late" in text or "delivery" in text:
        return "Late Delivery"
    elif "damaged" in text or "packaging" in text:
        return "Damaged or Poor Packaging"
    elif "wrong product" in text:
        return "Wrong Product"
    elif "refund" in text:
        return "Refund Issue"
    elif "quality" in text:
        return "Product Quality"
    else:
        return "General Feedback"

reviews["complaint_category"] = reviews[
    "review_comment"
].apply(complaint_category)

reviews["review_summary"] = reviews["review_comment"].str.slice(0, 200)
reviews["processed_at"] = pd.Timestamp.today().date()

output = reviews[
    [
        "review_id",
        "order_id",
        "sentiment_label",
        "sentiment_score",
        "complaint_category",
        "review_summary",
        "processed_at"
    ]
]

output.to_sql(
    "review_ai_analysis",
    engine,
    if_exists="replace",
    index=False
)