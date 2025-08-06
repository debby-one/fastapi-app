-- usersテーブルの作成（もしなければ）
CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    hashed_password VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE
);

-- itemsテーブルの作成（もしなければ）
CREATE TABLE IF NOT EXISTS items (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- test_dataテーブルの作成（もしなければ）
CREATE TABLE IF NOT EXISTS test_data (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    value INTEGER NOT NULL
);

-- テストユーザーの追加
INSERT INTO users (email, hashed_password, is_active) VALUES ('test@example.com', 'fakehashedpassword', TRUE) ON CONFLICT (email) DO NOTHING;

-- テストアイテムの追加
DO $$
DECLARE
    user_id INTEGER;
BEGIN
    -- テストユーザーのIDを取得
    SELECT id INTO user_id FROM users WHERE email = 'test@example.com';

    -- 3日分のテストデータを生成
    FOR i IN 1..5 LOOP
        INSERT INTO items (title, description, owner_id, created_at) VALUES (CONCAT('Item Today ', i), 'Description', user_id, NOW());
    END LOOP;

    FOR i IN 1..3 LOOP
        INSERT INTO items (title, description, owner_id, created_at) VALUES (CONCAT('Item Yesterday ', i), 'Description', user_id, NOW() - INTERVAL '1 day');
    END LOOP;

    FOR i IN 1..4 LOOP
        INSERT INTO items (title, description, owner_id, created_at) VALUES (CONCAT('Item Two Days Ago ', i), 'Description', user_id, NOW() - INTERVAL '2 days');
    END LOOP;
END $$;


-- test_dataへのデータ投入
DO $$
BEGIN
    FOR i IN 1..1000 LOOP
        INSERT INTO test_data (name, value) VALUES (CONCAT('TestName_', i), i * 10);
    END LOOP;
END $$;