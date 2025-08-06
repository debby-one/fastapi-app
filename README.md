# FastAPI + PostgreSQL + Docker サンプルアプリケーション

このプロジェクトは、FastAPI、PostgreSQL、Dockerを使用して構築されたシンプルなWebアプリケーションのサンプルです。
SQLAlchemy 2.0 スタイルで日付による集計（GROUP BY）を行うAPIを含んでいます。

## 主な技術スタック

-   **バックエンド:** FastAPI
-   **データベース:** PostgreSQL
-   **ORM:** SQLAlchemy
-   **コンテナ:** Docker, Docker Compose
-   **Webサーバー:** Uvicorn

## 前提条件

プロジェクトを実行するには、以下のツールがインストールされている必要があります。

-   Docker
-   Docker Compose

## 実行方法

1.  このリポジトリをローカルにクローンします。

2.  プロジェクトのルートディレクトリで以下のコマンドを実行し、コンテナをビルドしてバックグラウンドで起動します。

    ```bash
    docker-compose up -d --build
    ```

3.  アプリケーションは `http://localhost:8000` で利用可能になります。

## APIエンドポイント

アプリケーションの起動後、以下のエンドポイントにアクセスできます。

-   **APIドキュメント (Swagger UI):**
    -   `http://localhost:8000/docs`
-   **APIドキュメント (ReDoc):**
    -   `http://localhost:8000/redoc`
-   **日付ごとのアイテム数を取得:** `GET /items/count_by_date/`
    -   `init_test_data.sql`で投入されたテストデータの日付ごとの件数を返します。
    -   **実行例:**
        ```bash
        curl http://localhost:8000/items/count_by_date/
        ```
    -   **レスポンス例:**
        ```json
        [
          {
            "date": "2025-08-06",
            "count": 5
          },
          {
            "date": "2025-08-05",
            "count": 3
          },
          {
            "date": "2025-08-04",
            "count": 4
          }
        ]
        ```
-   **ユーザー一覧:** `GET /users/`
-   **テストデータ一覧:** `GET /test_data/`

## データベースの停止とクリーンアップ

-   **コンテナを停止する場合:**
    ```bash
    docker-compose down
    ```
-   **コンテナとデータベースボリューム（すべてのデータ）を完全に削除する場合:**
    ```bash
    docker-compose down -v
    ```

## プロジェクト構成

```
.
├── docker-compose.yml  # Docker Compose設定ファイル
├── Dockerfile          # FastAPIアプリケーションのDockerfile
├── init_test_data.sql  # データベース初期化用のSQLファイル
├── README.md           # このファイル
├── requirements.txt    # Pythonの依存パッケージリスト
└── app/                # FastAPIアプリケーションのソースコード
    ├── __init__.py
    ├── crud.py         # データベース操作（CRUD）ロジック
    ├── database.py     # データベース接続設定
    ├── main.py         # APIエンドポイントの定義
    ├── models.py       # SQLAlchemyのモデル定義
    └── schemas.py      # Pydanticのスキーマ定義
```