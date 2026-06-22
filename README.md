<div align="center">

# 🦅 蓝鹰AI网关 | BlueEagle AI Gateway

**全球顶尖大模型统一API网关 | Unified API Gateway for Top-Tier AI Models**

[![Price Ratio](https://img.shields.io/badge/充值比例-1:1-00C853?style=flat-square&logo=cashapp)](https://ahg.codes)
[![Discount](https://img.shields.io/badge/消耗倍率-0.09x-FF6D00?style=flat-square&logo=fire)](https://ahg.codes)
[![Official Pool](https://img.shields.io/badge/原生官方号池-100%25-2962FF?style=flat-square&logo=shield-check)](https://ahg.codes)
[![OpenAI Compatible](https://img.shields.io/badge/OpenAI兼容-零代码迁移-7B1FA2?style=flat-square&logo=openai)](https://ahg.codes)
[![Free Trial](https://img.shields.io/badge/免费测试-注册即送-FBC02D?style=flat-square&logo=gift)](https://ahg.codes)

[🌐 官方网站](https://ahg.codes) · [💰 立即充值](https://ahg.codes) · [📖 API文档](https://ahg.codes) · [💬 技术支持](https://ahg.codes)

</div>

---

## 📌 项目简介 | Introduction

**蓝鹰AI网关（BlueEagle AI Gateway）** 是一款面向开发者和企业的高性能AI大模型统一接入平台。我们提供**100%原生官方号池**，无掺假、无共享账号、无二次中转，让您以**官方定价9%的成本**享受全球顶尖AI模型的完整能力。

通过单一API端点，即可无缝调用 OpenAI GPT、Claude、Gemini 等全系列主流大模型，完全兼容OpenAI接口规范，实现**零代码迁移**。

> 🎯 **核心优势**：1元人民币 = 1美元官方额度，实际消耗仅为官方价格的 **0.09x**，性价比行业领先。

---

## ✨ 核心优势 | Key Advantages

| 特性 | 蓝鹰AI网关 | 传统方案 |
|------|-----------|---------|
| **充值比例** | 💰 **1:1**（1元=1美元额度） | 通常 1:0.7 ~ 1:0.9 |
| **消耗倍率** | 🔥 **0.09x**（官方价9%） | 通常 0.5x ~ 1.0x |
| **号池质量** | ✅ 100%原生官方号池 | 共享账号/二次中转 |
| **接口兼容** | ✅ 完全兼容OpenAI规范 | 需适配改造 |
| **计费方式** | ✅ 按量计费，永久有效 | 套餐限制/月清零 |
| **故障切换** | ✅ 毫秒级自动切换 | 手动处理 |
| **负载均衡** | ✅ 多账号智能调度 | 单点服务 |
| **免费测试** | ✅ 注册即送测试额度 | 通常需付费 |

### 🔥 为什么选蓝鹰？

- **极致性价比**：0.09x 倍率意味着调用 GPT-4o 官方 $0.005/1K tokens 的定价，实际仅需 **$0.00045/1K tokens**
- **真实号池**：所有账号均为官方直签，非共享、非倒卖、非聚合中转
- **智能高可用**：多账号池自动负载均衡，单点故障毫秒级无感切换
- **零学习成本**：完全兼容 OpenAI API 格式，现有项目改个 `base_url` 即可运行

---

## 📋 支持模型 | Supported Models

| 厂商 | 模型系列 | 状态 |
|------|---------|------|
| **OpenAI** | GPT-4o, GPT-4o-mini, GPT-4-Turbo, GPT-4, GPT-3.5-Turbo 全系列 | ✅ 已支持 |
| **Anthropic** | Claude 3.5 Sonnet, Claude 3 Opus, Claude 3 Sonnet, Claude 3 Haiku 全系列 | ✅ 已支持 |
| **Google** | Gemini 1.5 Pro, Gemini 1.5 Flash, Gemini 1.0 Pro 全系列 | ✅ 已支持 |
| **Antigravity** | Antigravity 全系列 | ✅ 已支持 |
| **DeepSeek** | DeepSeek-V2, DeepSeek-Coder | 🚧 即将支持 |
| **阿里云** | 通义千问 Qwen-Max, Qwen-Plus, Qwen-Turbo | 🚧 即将支持 |
| **Meta** | Llama 3 全系列 | 🚧 即将支持 |

---

## 🚀 快速开始 | Quick Start

### 1. 获取API密钥

访问 [https://ahg.codes](https://ahg.codes) 注册账号，注册即送免费测试额度。

### 2. 修改 API Base URL

将原有 OpenAI 请求的 `base_url` 替换为：

```
https://ahg.codes/v1
```

### 3. 开始调用

#### cURL 示例

```bash
curl https://ahg.codes/v1/chat/completions \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_API_KEY" \
  -d '{
    "model": "gpt-4o",
    "messages": [
      {"role": "system", "content": "You are a helpful assistant."},
      {"role": "user", "content": "Hello, BlueEagle!"}
    ]
  }'
```

#### Python 示例

```python
from openai import OpenAI

client = OpenAI(
    api_key="YOUR_API_KEY",
    base_url="https://ahg.codes/v1"
)

response = client.chat.completions.create(
    model="gpt-4o",
    messages=[
        {"role": "system", "content": "You are a helpful assistant."},
        {"role": "user", "content": "Hello, BlueEagle!"}
    ]
)

print(response.choices[0].message.content)
```

#### Node.js 示例

```javascript
import OpenAI from 'openai';

const client = new OpenAI({
  apiKey: 'YOUR_API_KEY',
  baseUrl: 'https://ahg.codes/v1',
});

async function main() {
  const response = await client.chat.completions.create({
    model: 'gpt-4o',
    messages: [
      { role: 'system', content: 'You are a helpful assistant.' },
      { role: 'user', content: 'Hello, BlueEagle!' },
    ],
  });
  console.log(response.choices[0].message.content);
}

main();
```

### 4. 流式输出 (Streaming)

```python
from openai import OpenAI

client = OpenAI(api_key="YOUR_API_KEY", base_url="https://ahg.codes/v1")

stream = client.chat.completions.create(
    model="gpt-4o",
    messages=[{"role": "user", "content": "讲一个关于蓝鹰的故事"}],
    stream=True,
)

for chunk in stream:
    if chunk.choices[0].delta.content is not None:
        print(chunk.choices[0].delta.content, end="")
```

---

## 💰 充值与计费说明 | Pricing

### 充值规则

| 项目 | 说明 |
|------|------|
| **充值比例** | **1:1** — 充值1元人民币 = 获得1美元官方等值额度 |
| **消耗倍率** | **0.09x** — 实际扣费为官方定价的9% |
| **计费精度** | 按量计费，精确到 token，用多少扣多少 |
| **额度有效期** | **永久有效，不清零、不过期** |
| **最低充值** | 无门槛，支持任意金额充值 |

### 计费示例

以 **GPT-4o** 官方定价为例：

| 操作 | 官方价格 | 蓝鹰实际扣费 |
|------|---------|-------------|
| 输入 1K tokens | $0.005 | $0.00045 (约 ¥0.0032) |
| 输出 1K tokens | $0.015 | $0.00135 (约 ¥0.0097) |
| 一次完整对话(输入2K+输出1K) | $0.025 | $0.00225 (约 ¥0.016) |

> 💡 **省钱对比**：官方 $10 的用量，在蓝鹰仅需约 **$0.9** 即可完成！

---

## ⚔️ 竞品对比 | Comparison

| 维度 | 蓝鹰AI网关 | 其他中转站A | 其他中转站B | 官方直连 |
|------|-----------|-----------|-----------|---------|
| 充值比例 | **1:1** | 1:0.8 | 1:0.9 | - |
| 消耗倍率 | **0.09x** | 0.5x | 0.3x | 1.0x |
| 号池类型 | **原生官方** | 共享账号 | 聚合中转 | 原生官方 |
| 接口兼容 | **100% OpenAI** | 部分兼容 | 部分兼容 | 100% OpenAI |
| 负载均衡 | **✅ 智能调度** | ❌ 单点 | ❌ 单点 | - |
| 自动容灾 | **✅ 毫秒切换** | ❌ 手动处理 | ❌ 手动处理 | - |
| 额度有效期 | **✅ 永久有效** | ❌ 月清零 | ❌ 季清零 | - |
| 免费测试 | **✅ 注册即送** | ❌ 需充值 | ⚠️ 少量试用 | ✅ 有额度 |
| 实际成本* | **¥6.45/美元额度** | ¥20+/美元额度 | ¥12+/美元额度 | ¥7.2/美元 |

\* 按获得1美元等值可用额度计算的实际人民币成本

---

## 🏗️ 架构特性 | Architecture

```
┌─────────────────────────────────────────────────────────┐
│                    蓝鹰AI网关架构                         │
├─────────────────────────────────────────────────────────┤
│  用户请求 → API网关 → 智能路由 → 多账号官方号池 → 官方API  │
│              ↓           ↓                              │
│         负载均衡    故障自动切换                         │
│         流量调度    毫秒级恢复                           │
└─────────────────────────────────────────────────────────┘
```

- **智能路由**：根据模型类型、账号负载、地理位置自动选择最优通道
- **故障隔离**：单账号异常自动剔除，不影响整体服务
- **流量整形**：突发流量智能缓冲，保障服务稳定性
- **实时监控**：全链路监控，异常即时告警

---

## 📞 联系与支持 | Support

- 🌐 **官方网站**：[https://ahg.codes](https://ahg.codes)
- 💬 **在线客服**：登录官网后右下角在线客服
- 📧 **商务合作**：请通过官网联系表单提交
- 🐛 **问题反馈**：欢迎通过 GitHub Issues 提交

---

## ⚠️ 免责声明 | Disclaimer

1. 本服务为AI模型API中转网关，所有模型能力均来自各官方厂商，我们仅提供技术接入服务。
2. 用户在使用服务时应遵守各AI厂商的使用条款及相关法律法规。
3. 禁止将本服务用于生成违法违规内容，包括但不限于：色情、暴力、诈骗、侵犯隐私等内容。
4. 我们保留对违规账号进行限制或终止服务的权利。
5. 服务价格可能根据官方定价调整而进行相应变动，具体以官网公示为准。

---

<div align="center">

**🦅 蓝鹰AI网关 — 让全球顶尖AI触手可及**

[🌐 立即访问 https://ahg.codes](https://ahg.codes)

</div>
