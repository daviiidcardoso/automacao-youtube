# 🎬 Automação de Histórias Emocionantes para YouTube

> Sistema completo de automação para criar vídeos virais com histórias de vida reais emocionantes, otimizados para alto CTR e engajamento emocional.

[![N8N](https://img.shields.io/badge/N8N-Workflow-FF6D5A?style=for-the-badge&logo=n8n)](https://n8n.io)
[![Docker](https://img.shields.io/badge/Docker-Ready-2496ED?style=for-the-badge&logo=docker&logoColor=white)](https://www.docker.com/)
[![OpenAI](https://img.shields.io/badge/OpenAI-GPT--4o-412991?style=for-the-badge&logo=openai)](https://openai.com)
[![YouTube](https://img.shields.io/badge/YouTube-Optimized-FF0000?style=for-the-badge&logo=youtube&logoColor=white)](https://youtube.com)

---

## 🌟 O que este projeto faz?

Este sistema automatiza **100% do processo** de criação de vídeos emocionantes para YouTube:

1. 🧠 **Gera histórias emocionais** otimizadas para estimular hormônios da felicidade (serotonina, dopamina, endorfina, ocitocina)
2. 📊 **Cria 3 títulos virais** (90-95 caracteres) para teste A/B/C
3. 🖼️ **Gera 3 prompts de thumbnails** com estratégias diferentes para alto CTR
4. 🎨 **Cria 8-10 imagens cinematográficas** para ilustrar a história
5. 🎙️ **Gera áudio profissional** com Google Gemini TTS
6. 📝 **Cria legendas SRT** automaticamente com Groq Whisper
7. 🎬 **Renderiza vídeo final** em Full HD com FFmpeg NVENC
8. 💾 **Salva tudo no Google Sheets** pronto para publicação via YouTube API

### ⏰ Automação Total

- ✅ Execução automática a cada 4 horas (configurável)
- ✅ Configurações flexíveis (tema, idioma, país, tamanho)
- ✅ Zero intervenção manual necessária
- ✅ Pronto para escalar para múltiplos canais

---

## 🚀 Início Rápido (15 minutos)

### Pré-requisitos

- Docker Desktop instalado
- Contas nas APIs: OpenAI, Google Gemini, Groq
- Google Sheets criado

### Instalação em 3 Comandos

```bash
# 1. Executar setup automático
./setup.sh

# 2. Editar suas API keys
nano .env

# 3. Iniciar N8N
docker-compose up -d
```

Acesse: **http://localhost:5678** (admin / admin123)

### Próximos Passos

1. Importe o workflow: `workflows/emotional-story-automation.json`
2. Configure credenciais (OpenAI, Google Sheets)
3. Execute teste manual
4. Ative automação

**Guia completo:** [QUICKSTART.md](QUICKSTART.md)

---

## ✨ Funcionalidades

### 🎯 Geração de Conteúdo Inteligente

| Recurso | Descrição | Status |
|---------|-----------|--------|
| Histórias Emocionais | Otimizadas para hormônios da felicidade | ✅ |
| Teste A/B/C de Títulos | 3 títulos com estratégias diferentes | ✅ |
| SEO Otimizado | Descrição, hashtags e tags de alto volume | ✅ |
| Configurável | Tema, idioma, país, tamanho ajustáveis | ✅ |

### 🎨 Produção Visual Profissional

| Recurso | Descrição | Status |
|---------|-----------|--------|
| Imagens Cinematográficas | 8-10 cenas geradas com Pollinations.AI | ✅ |
| Thumbnails Otimizadas | 3 opções com estratégias de alto CTR | ✅ |
| Resolução Full HD | 1920x1080 para vídeos e imagens | ✅ |
| Modelo Flux | Alta qualidade fotográfica | ✅ |

### 🎙️ Produção de Áudio Avançada

| Recurso | Descrição | Status |
|---------|-----------|--------|
| TTS Profissional | Google Gemini em português brasileiro | ✅ |
| Legendas Automáticas | Groq Whisper Large v3 | ✅ |
| Sincronização Perfeita | Legendas queimadas no vídeo | ✅ |
| Qualidade Studio | 192kbps AAC | ✅ |

### 🎬 Renderização de Vídeo

| Recurso | Descrição | Status |
|---------|-----------|--------|
| FFmpeg NVENC | Aceleração GPU NVIDIA | ✅ |
| Fallback x264 | CPU se GPU não disponível | ✅ |
| Full HD 30fps | Qualidade profissional | ✅ |
| Legendas Integradas | SRT queimadas no vídeo | ✅ |

### 📊 Gestão e Rastreamento

| Recurso | Descrição | Status |
|---------|-----------|--------|
| Google Sheets | Armazenamento centralizado | ✅ |
| Status Tracking | Acompanhamento de processamento | ✅ |
| YouTube API Ready | Pronto para upload automático | ✅ |
| Análise A/B/C | Rastreamento de CTR por título | 🔄 |

---

## 🏗️ Arquitetura

```
┌─────────────────────────────────────────────────────────────┐
│                    N8N WORKFLOW ENGINE                       │
│                   (Docker Container)                         │
└─────────────────────────────────────────────────────────────┘
                              │
                              │
                 ┌────────────┴────────────┐
                 │                         │
         ┌───────▼────────┐       ┌───────▼────────┐
         │  Schedule      │       │  Configurações │
         │  Trigger       │       │   Flexíveis    │
         │  (4 horas)     │       │  (Tema, etc)   │
         └───────┬────────┘       └───────┬────────┘
                 │                         │
                 └──────────┬──────────────┘
                            │
                    ┌───────▼────────┐
                    │  OpenAI GPT-4o │
                    │  Gerar História│
                    └───────┬────────┘
                            │
         ┌──────────────────┼──────────────────┐
         │                  │                  │
    ┌────▼─────┐    ┌──────▼──────┐    ┌─────▼──────┐
    │ Títulos  │    │  Thumbnails │    │ Descrição  │
    │  A/B/C   │    │   Prompts   │    │ SEO + Tags │
    └────┬─────┘    └──────┬──────┘    └─────┬──────┘
         │                  │                  │
         └──────────────────┼──────────────────┘
                            │
                    ┌───────▼────────┐
                    │  Google Sheets │
                    │  Salvar Dados  │
                    └────────────────┘
                            │
         ┌──────────────────┼──────────────────┬──────────┐
         │                  │                  │          │
    ┌────▼─────┐    ┌──────▼──────┐    ┌─────▼──────┐   │
    │ Gemini   │    │Pollinations │    │Pollinations│   │
    │   TTS    │    │   Cenas     │    │ Thumbnails │   │
    │  Áudio   │    │  8-10 imgs  │    │  3 imgs    │   │
    └────┬─────┘    └──────┬──────┘    └─────┬──────┘   │
         │                  │                  │          │
    ┌────▼─────┐            │                  │          │
    │  Groq    │            │                  │          │
    │ Whisper  │            │                  │          │
    │ Legendas │            │                  │          │
    └────┬─────┘            │                  │          │
         │                  │                  │          │
         └──────────────────┼──────────────────┴──────────┘
                            │
                    ┌───────▼────────┐
                    │ FFmpeg NVENC   │
                    │ Criar Vídeo    │
                    │   Full HD      │
                    └───────┬────────┘
                            │
                    ┌───────▼────────┐
                    │ Atualizar      │
                    │ Google Sheets  │
                    │   (Status)     │
                    └────────────────┘
                            │
                    ┌───────▼────────┐
                    │  Vídeo Pronto  │
                    │   para Upload  │
                    └────────────────┘
```

---

## 📋 APIs Utilizadas

| API | Finalidade | Custo | Link |
|-----|------------|-------|------|
| **OpenAI GPT-4o** | Geração de histórias, títulos, prompts | ~$0.40/vídeo | [Obter chave](https://platform.openai.com) |
| **Google Gemini** | Text-to-Speech profissional | Gratuito* | [Obter chave](https://aistudio.google.com) |
| **Groq Whisper** | Transcrição e legendas SRT | Gratuito* | [Obter chave](https://console.groq.com) |
| **Google Sheets** | Armazenamento de dados | Gratuito | [Configurar OAuth](https://console.cloud.google.com) |
| **Pollinations.AI** | Geração de imagens (Flux) | Gratuito | Sem chave necessária |

_*Com limites de uso gratuito_

**Custo estimado por vídeo:** $0.40 - $0.60 USD

---

## 📁 Estrutura do Projeto

```
automacao-youtube/
│
├── workflows/
│   └── emotional-story-automation.json    # Workflow N8N principal
│
├── output/                                 # Vídeos e arquivos gerados
│   ├── audio_*.mp3
│   ├── subtitles_*.srt
│   ├── scene_*.jpg
│   ├── thumbnail_*.jpg
│   └── video_*.mp4
│
├── logs/                                   # Logs do sistema
│
├── n8n_data/                               # Dados persistentes do N8N
│
├── .env                                    # Suas configurações (NÃO commitar)
├── .env.example                            # Template de configuração
├── docker-compose.yml                      # Configuração Docker
├── setup.sh                                # Script de instalação
│
├── README.md                               # Este arquivo
├── QUICKSTART.md                           # Guia rápido
├── README-WORKFLOW.md                      # Documentação detalhada
├── GOOGLE-SHEETS-SETUP.md                  # Setup do Google Sheets
└── google-sheets-template.csv              # Template da planilha
```

---

## 🎯 Casos de Uso

### 1. Canal de Histórias Motivacionais

**Configuração:**
```env
STORY_THEME=histórias de superação e sucesso
STORY_LANGUAGE=português brasileiro
STORY_COUNTRY=Brasil
STORY_WORD_COUNT=800
```

**Resultado:** 6 vídeos/dia automaticamente

### 2. Canal Multilíngue

**Configuração 1 (Português):**
```env
STORY_LANGUAGE=português brasileiro
SCHEDULE_INTERVAL_HOURS=8
```

**Configuração 2 (Inglês):**
```env
STORY_LANGUAGE=inglês
SCHEDULE_INTERVAL_HOURS=8
```

**Resultado:** 6 vídeos/dia em 2 idiomas

### 3. Múltiplos Nichos

Duplique o workflow para diferentes temas:
- Histórias de superação
- Histórias de amor
- Histórias de mistério
- Histórias empresariais

---

## 🔧 Configuração Avançada

### Personalizar Prompts

Edite os nós do workflow para ajustar:
- Tom emocional
- Estrutura da história
- Estratégias de títulos
- Estilo de imagens

### Otimizar Performance

**GPU NVIDIA:**
```env
USE_NVENC=true
NVENC_PRESET=p4
```

**CPU (sem GPU):**
```env
USE_NVENC=false
X264_PRESET=medium
```

### Alterar Intervalo

```javascript
// No nó "Executar a cada 4 horas"
hoursInterval: 2  // A cada 2 horas
```

---

## 📊 Métricas e Análise

### Rastrear CTR de Títulos

O workflow gera 3 títulos (A/B/C). Para análise:

1. Publique vídeos com títulos diferentes
2. Registre visualizações no Google Sheets
3. Calcule CTR de cada estratégia
4. Otimize prompts com base em dados

### Análise de Thumbnails

Similar aos títulos, teste as 3 thumbnails geradas.

---

## 🚀 Próximos Passos

### Fase 1: Automação Básica ✅

- [x] Geração automática de histórias
- [x] Criação de vídeos completos
- [x] Salvamento no Google Sheets

### Fase 2: Upload Automático (Em Breve)

- [ ] Integração com YouTube Data API v3
- [ ] Upload automático de vídeos
- [ ] Agendamento de publicações
- [ ] Seleção automática de título/thumbnail com melhor CTR

### Fase 3: Análise e Otimização (Futuro)

- [ ] Dashboard de analytics
- [ ] Machine Learning para otimizar prompts
- [ ] A/B testing automático
- [ ] Responder comentários com IA

### Fase 4: Expansão (Futuro)

- [ ] Criação de Shorts automática
- [ ] Posts para redes sociais
- [ ] Newsletter automática
- [ ] Múltiplos canais simultâneos

---

## 🤝 Contribuindo

Contribuições são bem-vindas! Para contribuir:

1. Fork o projeto
2. Crie uma branch (`git checkout -b feature/nova-funcionalidade`)
3. Commit suas mudanças (`git commit -m 'Add: nova funcionalidade'`)
4. Push para a branch (`git push origin feature/nova-funcionalidade`)
5. Abra um Pull Request

---

## 📄 Documentação

- **[QUICKSTART.md](QUICKSTART.md)** - Guia de início rápido (15 minutos)
- **[README-WORKFLOW.md](README-WORKFLOW.md)** - Documentação completa do workflow
- **[GOOGLE-SHEETS-SETUP.md](GOOGLE-SHEETS-SETUP.md)** - Configuração do Google Sheets

---

## ❓ FAQ

### P: Quanto custa rodar este sistema?

**R:** Aproximadamente $0.40-0.60 USD por vídeo (custo da OpenAI). Outras APIs têm tier gratuito generoso.

### P: Posso usar outras APIs de IA?

**R:** Sim! O workflow pode ser adaptado para Anthropic Claude, Groq, ou outras APIs compatíveis com N8N.

### P: Funciona em Windows?

**R:** Sim, através do Docker Desktop. Basta seguir o QUICKSTART.md.

### P: Posso monetizar os vídeos?

**R:** Sim, o conteúdo gerado é original. Recomendamos sempre revisar antes de publicar.

### P: Quantos vídeos posso gerar por dia?

**R:** Ilimitado, dependendo apenas dos limites de API. Com intervalo de 4h = 6 vídeos/dia.

---

## 🆘 Suporte

### Problemas Comuns

Consulte a seção [Troubleshooting](README-WORKFLOW.md#troubleshooting) no README-WORKFLOW.md

### Logs

```bash
# Logs do N8N
docker-compose logs -f n8n

# Listar execuções
# Acesse: http://localhost:5678/executions
```

### Comunidade

- N8N Community: https://community.n8n.io
- N8N Docs: https://docs.n8n.io

---

## 📜 Licença

Este projeto é fornecido "como está", sem garantias. Livre para uso pessoal e comercial.

---

## 🙏 Agradecimentos

- [N8N](https://n8n.io) - Plataforma de automação
- [OpenAI](https://openai.com) - GPT-4o
- [Google](https://ai.google.dev) - Gemini TTS
- [Groq](https://groq.com) - Whisper API
- [Pollinations.AI](https://pollinations.ai) - Geração de imagens

---

## 🎬 Demonstração

### Antes (Processo Manual)

1. ⏰ 2h - Escrever roteiro
2. ⏰ 1h - Criar thumbnails
3. ⏰ 1h - Gravar/gerar áudio
4. ⏰ 2h - Editar vídeo
5. ⏰ 30min - SEO e upload

**Total: ~6.5 horas por vídeo**

### Depois (Automação)

1. ✅ Configure uma vez
2. ✅ Deixe rodar automaticamente
3. ✅ 6 vídeos prontos por dia

**Total: 0 horas de trabalho manual** 🎉

---

## 🌟 Resultados Esperados

Com este sistema, você pode:

- 📈 Aumentar produção de 1-2 vídeos/semana para 40+ vídeos/semana
- 💰 Reduzir custo de produção em 95%
- ⏱️ Economizar 40+ horas/semana
- 🎯 Focar em estratégia e crescimento, não em produção

---

**Desenvolvido com ❤️ para criadores de conteúdo que querem escalar**

**Comece agora:** [QUICKSTART.md](QUICKSTART.md) | **Dúvidas?** [README-WORKFLOW.md](README-WORKFLOW.md)

---

⭐ **Se este projeto te ajudou, considere dar uma estrela!**
