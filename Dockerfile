# Node.js公式イメージを使用
FROM node:20-alpine

# 作業ディレクトリを作成
WORKDIR /app

# 依存関係をインストール
COPY ./frontend/package*.json ./
RUN npm install

# ホスト側のコードをコンテナにコピー
COPY . .

# デフォルトのコマンド（npm run devを実行）
CMD [ "npm", "run", "dev", "--", "--host", "0.0.0.0" ]