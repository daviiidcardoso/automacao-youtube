# 🎬 Automação de Histórias Emocionantes para YouTube

Sistema completo de automação para criação de vídeos com histórias de vida reais emocionantes, otimizado para alto CTR e engajamento.

## 📋 Índice

- [Visão Geral](#visão-geral)
- [Funcionalidades](#funcionalidades)
- [Requisitos](#requisitos)
- [Instalação](#instalação)
- [Configuração](#configuração)
- [Estrutura do Workflow](#estrutura-do-workflow)
- [Como Usar](#como-usar)
- [APIs Necessárias](#apis-necessárias)
- [Estrutura de Arquivos](#estrutura-de-arquivos)
- [Troubleshooting](#troubleshooting)

---

## 🎯 Visão Geral

Este workflow N8N automatiza todo o processo de criação de vídeos para YouTube:

1. **Geração de Conteúdo**: Histórias emocionais otimizadas para estimular serotonina, dopamina, endorfina e ocitocina
2. **SEO e Marketing**: Títulos virais (A/B/C testing), descrições otimizadas, hashtags e tags
3. **Produção de Mídia**: Áudio TTS, legendas SRT, imagens cinematográficas e thumbnails
4. **Automação Completa**: Vídeo final renderizado com FFmpeg NVENC
5. **Gestão**: Tudo salvo no Google Sheets para fácil publicação via API do YouTube

---

## ✨ Funcionalidades

### 🎨 Geração de Conteúdo Emocional

- ✅ Histórias de vida reais otimizadas para engajamento emocional
- ✅ Estratégias para estimular hormônios da felicidade (serotonina, dopamina, endorfina, ocitocina)
- ✅ Configurações flexíveis: tema, idioma, país, tamanho
- ✅ Execução automática a cada 4 horas

### 📊 Otimização para YouTube

- ✅ 3 títulos virais (90-95 caracteres) para teste A/B/C
- ✅ Descrição otimizada para SEO
- ✅ 3 hashtags de alto volume
- ✅ Tags otimizadas (máx 500 caracteres)

### 🖼️ Produção Visual

- ✅ 3 prompts para thumbnails (estratégias diferentes)
- ✅ 8-10 imagens cinematográficas para ilustrar o vídeo
- ✅ Geração via Pollinations.AI (modelo Flux)
- ✅ Resolução Full HD (1920x1080)

### 🎙️ Produção de Áudio

- ✅ Áudio TTS profissional com Google Gemini
- ✅ Voz em português brasileiro
- ✅ Legendas SRT automáticas com Groq Whisper
- ✅ Sincronização perfeita

### 🎬 Renderização de Vídeo

- ✅ FFmpeg com aceleração NVENC (GPU NVIDIA)
- ✅ Fallback para x264 se NVENC não disponível
- ✅ Legendas queimadas no vídeo
- ✅ Qualidade profissional (1080p, 30fps)

### 📈 Gestão e Controle

- ✅ Salvamento automático no Google Sheets
- ✅ Rastreamento de status
- ✅ Pronto para integração com YouTube API

---

## 📦 Requisitos

### Software

- **Docker Desktop** (para rodar N8N)
- **N8N** (versão mais recente)
- **FFmpeg** com suporte NVENC (opcional, mas recomendado)
- **NVIDIA GPU** (opcional, para aceleração NVENC)

### APIs Necessárias

1. **OpenAI API** - Geração de histórias e conteúdo
2. **Google Gemini API** - Text-to-Speech
3. **Groq API** - Legendas com Whisper
4. **Google Sheets API** - Armazenamento de dados
5. **Pollinations.AI** - Geração de imagens (gratuito, sem API key)

---

## 🚀 Instalação

### 1. Preparar Ambiente Docker

```bash
# Clone o repositório
cd /home/user/automacao-youtube

# Criar diretórios necessários
mkdir -p output logs workflows

# Copiar arquivo de variáveis de ambiente
cp .env.example .env

# Editar variáveis de ambiente
nano .env
```

### 2. Configurar N8N no Docker

```bash
# Criar docker-compose.yml (se ainda não existir)
cat > docker-compose.yml << 'EOF'
version: '3.8'

services:
  n8n:
    image: n8nio/n8n:latest
    restart: always
    ports:
      - "5678:5678"
    environment:
      - N8N_BASIC_AUTH_ACTIVE=true
      - N8N_BASIC_AUTH_USER=admin
      - N8N_BASIC_AUTH_PASSWORD=admin123
      - GENERIC_TIMEZONE=America/Sao_Paulo
    volumes:
      - ./n8n_data:/home/node/.n8n
      - ./output:/home/user/automacao-youtube/output
      - ./workflows:/home/user/automacao-youtube/workflows
    command: n8n start
EOF

# Iniciar N8N
docker-compose up -d
```

### 3. Instalar FFmpeg com NVENC

#### Ubuntu/Debian

```bash
# Instalar FFmpeg completo
sudo apt update
sudo apt install -y ffmpeg

# Verificar se NVENC está disponível
ffmpeg -encoders 2>/dev/null | grep nvenc
```

#### Docker (adicionar ao docker-compose.yml)

```yaml
  ffmpeg:
    image: jrottenberg/ffmpeg:latest
    volumes:
      - ./output:/output
    entrypoint: /bin/bash
```

---

## ⚙️ Configuração

### 1. Configurar Variáveis de Ambiente

Edite o arquivo `.env`:

```bash
# APIs
OPENAI_API_KEY=sk-your-key-here
GEMINI_API_KEY=your-key-here
GROQ_API_KEY=gsk_your-key-here

# Google Sheets
GOOGLE_SHEET_ID=your-sheet-id-here

# Configurações de Conteúdo
STORY_THEME=histórias de superação e transformação pessoal
STORY_LANGUAGE=português brasileiro
STORY_COUNTRY=Brasil
STORY_WORD_COUNT=800
```

### 2. Importar Workflow no N8N

1. Acesse N8N: `http://localhost:5678`
2. Login: `admin` / `admin123`
3. Vá em **Workflows** → **Import from File**
4. Selecione: `workflows/emotional-story-automation.json`
5. Clique em **Import**

### 3. Configurar Credenciais no N8N

#### OpenAI API

1. No workflow, clique em um nó do OpenAI
2. Clique em **Select Credential**
3. Clique em **Create New Credential**
4. Cole sua API Key da OpenAI
5. Salve

#### Google Sheets OAuth2

1. Vá em: https://console.cloud.google.com
2. Crie um novo projeto
3. Ative a **Google Sheets API**
4. Crie credenciais OAuth2
5. Configure no N8N:
   - Client ID
   - Client Secret
   - Authorize e conecte sua conta Google

### 4. Criar Google Sheet

1. Acesse: https://sheets.google.com
2. Crie uma nova planilha
3. Nomeie a aba: **Histórias**
4. Adicione os seguintes cabeçalhos na primeira linha:

```
timestamp | video_id | tema | idioma | pais | historia | titulo_a | titulo_b | titulo_c | thumbnail_prompt_1 | thumbnail_prompt_2 | thumbnail_prompt_3 | descricao | hashtags | tags | status | audio_path | video_path | thumbnail_path | data_processamento
```

5. Copie o ID da planilha da URL
6. Cole no `.env` em `GOOGLE_SHEET_ID`

### 5. Atualizar ID do Sheet no Workflow

1. No workflow N8N, abra o nó **Salvar no Google Sheets**
2. No campo `documentId`, substitua `YOUR_GOOGLE_SHEET_ID` pelo ID real
3. Faça o mesmo no nó **Atualizar Status no Sheets**
4. Salve o workflow

---

## 🏗️ Estrutura do Workflow

### Fluxo Principal

```
1. Schedule Trigger (a cada 4 horas)
   ↓
2. Configurações Flexíveis
   ↓
3. Gerar História Emocional (OpenAI GPT-4o)
   ↓
4. Gerar 3 Títulos Virais (A/B/C Testing)
   ↓
5. Gerar 3 Prompts de Thumbnail
   ↓
6. Gerar Descrição SEO + Hashtags + Tags
   ↓
7. Consolidar Dados
   ↓
8. [Paralelização] →
   ├─→ Salvar no Google Sheets
   ├─→ Gerar Áudio TTS → Legendas SRT
   ├─→ Gerar Imagens das Cenas (8-10 imagens)
   └─→ Gerar Thumbnails (3 opções)
   ↓
9. Criar Vídeo com FFmpeg NVENC
   ↓
10. Atualizar Status no Sheets
```

### Nós Principais

| Nó | Função | API Usada |
|---|---|---|
| `Executar a cada 4 horas` | Trigger automático | N8N Schedule |
| `Configurações Flexíveis` | Variáveis configuráveis | N8N Set |
| `Gerar História Emocional` | Cria história otimizada | OpenAI GPT-4o |
| `Gerar 3 Títulos Virais` | Títulos para A/B/C test | OpenAI GPT-4o |
| `Gerar 3 Prompts Thumbnail` | Prompts para thumbnails | OpenAI GPT-4o |
| `Gerar Descrição SEO` | SEO, hashtags, tags | OpenAI GPT-4o |
| `Salvar no Google Sheets` | Persistência de dados | Google Sheets |
| `Gerar Áudio TTS` | Áudio profissional | Google Gemini |
| `Gerar Legendas SRT` | Legendas sincronizadas | Groq Whisper |
| `Gerar Imagens` | Ilustrações da história | Pollinations.AI |
| `Gerar Thumbnails` | 3 opções de thumbnail | Pollinations.AI |
| `Criar Vídeo FFmpeg` | Renderização final | FFmpeg NVENC |

---

## 🎮 Como Usar

### Ativação Manual

1. Abra o workflow no N8N
2. Clique em **Execute Workflow**
3. Aguarde o processamento (pode levar 10-15 minutos)
4. Verifique o Google Sheets para ver os resultados

### Ativação Automática

1. No workflow, **ative** o nó Schedule Trigger
2. Clique no botão **Active** no topo do workflow
3. O workflow será executado automaticamente a cada 4 horas

### Alterar Configurações

Para mudar tema, idioma, país, etc.:

1. Abra o workflow
2. Vá no nó **Configurações Flexíveis**
3. Edite os valores:
   - `tema`: Assunto das histórias
   - `idioma`: Idioma do conteúdo
   - `pais`: País onde se passa
   - `quantidade_palavras`: Tamanho da história
   - `tom_emocional`: Tom desejado
4. Salve o workflow

### Alterar Intervalo de Execução

1. Abra o nó **Executar a cada 4 horas**
2. Mude `hoursInterval` para o valor desejado (ex: 2, 6, 12)
3. Salve o workflow

---

## 🔑 APIs Necessárias

### 1. OpenAI API

**Obter chave:**
1. Acesse: https://platform.openai.com
2. Vá em **API Keys**
3. Crie uma nova chave
4. Cole no `.env` em `OPENAI_API_KEY`

**Custo estimado por vídeo:** ~$0.30-0.50 USD

### 2. Google Gemini API

**Obter chave:**
1. Acesse: https://aistudio.google.com/app/apikey
2. Crie uma API Key
3. Cole no `.env` em `GEMINI_API_KEY`

**Custo:** Gratuito (com limites)

### 3. Groq API

**Obter chave:**
1. Acesse: https://console.groq.com
2. Vá em **API Keys**
3. Crie uma nova chave
4. Cole no `.env` em `GROQ_API_KEY`

**Custo:** Gratuito (com limites)

### 4. Google Sheets API

**Configurar:**
1. Google Cloud Console: https://console.cloud.google.com
2. Crie um projeto
3. Ative **Google Sheets API**
4. Crie credenciais OAuth2
5. Configure no N8N (veja seção Configuração)

**Custo:** Gratuito

### 5. Pollinations.AI

**Sem necessidade de API Key**
- Serviço gratuito
- Sem autenticação necessária
- Integração direta via URL

---

## 📁 Estrutura de Arquivos

```
/home/user/automacao-youtube/
│
├── workflows/
│   └── emotional-story-automation.json    # Workflow N8N
│
├── output/                                 # Arquivos gerados
│   ├── audio_YYYYMMDD_HHMMSS.mp3
│   ├── subtitles_YYYYMMDD_HHMMSS.srt
│   ├── scene_YYYYMMDD_HHMMSS_01.jpg
│   ├── scene_YYYYMMDD_HHMMSS_02.jpg
│   ├── ...
│   ├── thumbnail_YYYYMMDD_HHMMSS_1.jpg
│   ├── thumbnail_YYYYMMDD_HHMMSS_2.jpg
│   ├── thumbnail_YYYYMMDD_HHMMSS_3.jpg
│   └── video_YYYYMMDD_HHMMSS.mp4
│
├── logs/                                   # Logs do sistema
│   └── workflow_YYYYMMDD.log
│
├── .env                                    # Variáveis de ambiente
├── .env.example                            # Exemplo de configuração
├── docker-compose.yml                      # Docker config
└── README-WORKFLOW.md                      # Esta documentação
```

---

## 🔧 Troubleshooting

### Problema: FFmpeg não encontra NVENC

**Solução:**
```bash
# Verificar se NVENC está disponível
ffmpeg -encoders 2>/dev/null | grep nvenc

# Se não estiver, o workflow usa automaticamente x264
# Edite o script FFmpeg no nó "Criar Vídeo" se necessário
```

### Problema: Erro ao salvar no Google Sheets

**Solução:**
1. Verifique se as credenciais OAuth2 estão configuradas
2. Confirme que o ID da planilha está correto
3. Verifique se a aba "Histórias" existe
4. Certifique-se de que os cabeçalhos estão corretos

### Problema: Áudio TTS não é gerado

**Solução:**
1. Verifique se a API Key do Gemini está correta
2. Confirme que a API está ativada no Google Cloud
3. Verifique limites de uso gratuito
4. Teste a API diretamente: https://aistudio.google.com

### Problema: Imagens não são geradas

**Solução:**
1. Pollinations.AI não requer autenticação
2. Verifique sua conexão com internet
3. Teste diretamente: https://image.pollinations.ai/prompt/test
4. Aguarde - pode levar alguns segundos por imagem

### Problema: Workflow não executa automaticamente

**Solução:**
1. Certifique-se de que o workflow está **ATIVO** (botão Active ON)
2. Verifique se o Schedule Trigger está habilitado
3. Verifique logs do N8N no Docker:
   ```bash
   docker-compose logs n8n
   ```

### Problema: Vídeo final não é criado

**Solução:**
1. Verifique se FFmpeg está instalado:
   ```bash
   ffmpeg -version
   ```
2. Verifique permissões do diretório output:
   ```bash
   chmod -R 755 /home/user/automacao-youtube/output
   ```
3. Verifique logs do nó FFmpeg no N8N
4. Execute o comando FFmpeg manualmente para debug

---

## 📊 Monitoramento e Logs

### Ver logs do N8N

```bash
docker-compose logs -f n8n
```

### Ver execuções no N8N

1. Acesse: http://localhost:5678
2. Vá em **Executions**
3. Clique em uma execução para ver detalhes

### Verificar arquivos gerados

```bash
ls -lah /home/user/automacao-youtube/output/
```

---

## 🎯 Próximos Passos

Após o workflow estar rodando:

1. **Integração com YouTube API**
   - Criar workflow de upload automático
   - Usar dados do Google Sheets
   - Agendar publicações

2. **Análise de Performance**
   - Rastrear CTR de cada título (A/B/C)
   - Rastrear CTR de cada thumbnail
   - Otimizar com base em dados

3. **Melhorias de Conteúdo**
   - Ajustar prompts com base em performance
   - Testar diferentes temas
   - Refinar estratégias emocionais

4. **Automação Avançada**
   - Responder comentários com IA
   - Criar shorts automáticos
   - Gerar posts para redes sociais

---

## 📞 Suporte

Para dúvidas ou problemas:

1. Verifique a seção [Troubleshooting](#troubleshooting)
2. Consulte a documentação do N8N: https://docs.n8n.io
3. Verifique logs do Docker e do N8N

---

## 📄 Licença

Este workflow é fornecido como está, para uso pessoal e comercial.

---

**Desenvolvido com ❤️ para criadores de conteúdo**

Boa sorte com seus vídeos emocionantes! 🎬🚀
