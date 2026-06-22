#!/bin/bash
# 蓝鹰AI网关 - cURL 调用示例
# BlueEagle AI Gateway - cURL Usage Example
#
# 官网: https://ahg.codes

API_KEY="YOUR_API_KEY"  # 替换为您的API密钥
BASE_URL="https://ahg.codes/v1"

# 基础对话示例
echo "=== 基础对话 ==="
curl -s "$BASE_URL/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $API_KEY" \
  -d '{
    "model": "gpt-4o",
    "messages": [
      {"role": "system", "content": "You are a helpful assistant."},
      {"role": "user", "content": "Hello, BlueEagle!"}
    ]
  }' | jq -r '.choices[0].message.content'

# 流式输出示例
echo -e "\n=== 流式输出 ==="
curl -s "$BASE_URL/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $API_KEY" \
  -d '{
    "model": "gpt-4o",
    "messages": [{"role": "user", "content": "讲一个关于蓝鹰的故事"}],
    "stream": true
  }'

# 调用Claude模型
echo -e "\n=== Claude模型 ==="
curl -s "$BASE_URL/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $API_KEY" \
  -d '{
    "model": "claude-3-5-sonnet-20241022",
    "messages": [{"role": "user", "content": "用中文解释量子计算"}]
  }' | jq -r '.choices[0].message.content'

# 调用Gemini模型
echo -e "\n=== Gemini模型 ==="
curl -s "$BASE_URL/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $API_KEY" \
  -d '{
    "model": "gemini-1.5-pro",
    "messages": [{"role": "user", "content": "分析人工智能的发展趋势"}]
  }' | jq -r '.choices[0].message.content'
