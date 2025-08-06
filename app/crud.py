from sqlalchemy.orm import Session
from sqlalchemy import func, select

from . import models


def get_item_counts_by_date(db: Session):
    """
    日付ごとにItemの数を集計します。
    SQLAlchemy 2.0 スタイルの select と execute を使用します。
    """
    # select() を使ってクエリを構築
    stmt = (
        select(
            func.to_char(models.Item.created_at, "YYYY-MM-DD").label("date"),
            func.count(models.Item.id).label("count"),
        )
        .group_by(func.to_char(models.Item.created_at, "YYYY-MM-DD"))
        .order_by(func.to_char(models.Item.created_at, "YYYY-MM-DD").desc())
    )

    # クエリを実行し、結果を取得
    result = db.execute(stmt)

    # 結果を辞書のリストとして返す
    return result.mappings().all()
