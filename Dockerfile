# Node.js公式イメージを使用
FROM node:20

# 作業ディレクトリを作成
WORKDIR /app

# TypeScriptをグローバルインストール
RUN npm install -g typescript

# ホスト側のコードをコンテナにコピー
COPY . .

# デフォルトのコマンド（bashで入れるように）
CMD [ "bash" ]