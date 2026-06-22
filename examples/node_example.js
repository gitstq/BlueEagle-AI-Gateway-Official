/**
 * 蓝鹰AI网关 - Node.js 调用示例
 * BlueEagle AI Gateway - Node.js Usage Example
 *
 * 官网: https://ahg.codes
 */

import OpenAI from 'openai';

const client = new OpenAI({
  apiKey: 'YOUR_API_KEY',       // 替换为您的API密钥
  baseUrl: 'https://ahg.codes/v1', // 蓝鹰AI网关接入点
});

// 基础对话示例
async function chatCompletion() {
  const response = await client.chat.completions.create({
    model: 'gpt-4o',
    messages: [
      { role: 'system', content: 'You are a helpful assistant.' },
      { role: 'user', content: 'Hello, BlueEagle!' },
    ],
  });
  console.log(response.choices[0].message.content);
}

// 流式输出示例
async function chatStreaming() {
  const stream = await client.chat.completions.create({
    model: 'gpt-4o',
    messages: [{ role: 'user', content: '讲一个关于蓝鹰的故事' }],
    stream: true,
  });

  for await (const chunk of stream) {
    if (chunk.choices[0]?.delta?.content) {
      process.stdout.write(chunk.choices[0].delta.content);
    }
  }
}

// 调用Claude模型
async function useClaude() {
  const response = await client.chat.completions.create({
    model: 'claude-3-5-sonnet-20241022',
    messages: [{ role: 'user', content: '用中文解释量子计算' }],
  });
  console.log(response.choices[0].message.content);
}

// 调用Gemini模型
async function useGemini() {
  const response = await client.chat.completions.create({
    model: 'gemini-1.5-pro',
    messages: [{ role: 'user', content: '分析人工智能的发展趋势' }],
  });
  console.log(response.choices[0].message.content);
}

chatCompletion().catch(console.error);
