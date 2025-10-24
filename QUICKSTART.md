# 🚀 Guia Rápido de Início

Este guia irá ajudá-lo a configurar e executar o workflow de automação de histórias emocionantes em **menos de 15 minutos**.

---

## ⚡ Início Rápido (5 passos)

### 1️⃣ Executar Setup Automático

```bash
cd /home/user/automacao-youtube
./setup.sh
```

O script irá:
- ✅ Criar diretórios necessários
- ✅ Configurar permissões
- ✅ Verificar Docker e FFmpeg
- ✅ Criar arquivos de configuração

### 2️⃣ Configurar API Keys

Edite o arquivo `.env`:

```bash
nano .env
```

**Mínimo necessário para começar:**

```env
# OpenAI (obrigatório)
OPENAI_API_KEY=sk-sua-chave-aqui

# Gemini (obrigatório para áudio)
GEMINI_API_KEY=sua-chave-aqui

# Groq (obrigatório para legendas)
GROQ_API_KEY=gsk_sua-chave-aqui

# Google Sheets (obrigatório)
GOOGLE_SHEET_ID=seu-sheet-id-aqui
```

**Onde obter as chaves:**
- OpenAI: https://platform.openai.com/api-keys
- Gemini: https://aistudio.google.com/app/apikey
- Groq: https://console.groq.com/keys

Salve com `Ctrl+O` e saia com `Ctrl+X`.

### 3️⃣ Criar Google Sheet

1. Acesse: https://sheets.google.com
2. Crie nova planilha
3. Renomeie a aba para: **Histórias**
4. Cole estes cabeçalhos na linha 1:

```
timestamp	video_id	tema	idioma	pais	historia	titulo_a	titulo_b	titulo_c	thumbnail_prompt_1	thumbnail_prompt_2	thumbnail_prompt_3	descricao	hashtags	tags	status	audio_path	video_path	thumbnail_path	data_processamento
```

5. Copie o ID da URL da planilha
6. Cole no `.env` em `GOOGLE_SHEET_ID`

**Guia detalhado:** [GOOGLE-SHEETS-SETUP.md](GOOGLE-SHEETS-SETUP.md)

### 4️⃣ Iniciar N8N

```bash
docker-compose up -d
```

Aguarde 10 segundos e acesse:
- URL: http://localhost:5678
- Login: `admin`
- Senha: `admin123`

### 5️⃣ Importar e Configurar Workflow

#### A) Importar Workflow

1. No N8N, vá em **Workflows** → **Import from File**
2. Selecione: `workflows/emotional-story-automation.json`
3. Clique em **Import**

#### B) Configurar Credenciais

**OpenAI:**
1. Clique em qualquer nó OpenAI (azul)
2. **Select Credential** → **Create New**
3. Cole sua `OPENAI_API_KEY`
4. Clique **Save**

**Google Sheets:**
1. Clique no nó "Salvar no Google Sheets" (verde)
2. **Select Credential** → **Create New**
3. Siga o wizard OAuth2:
   - Client ID (do Google Cloud Console)
   - Client Secret (do Google Cloud Console)
   - **Connect my account**
   - Autorize o acesso
4. **Save**

**Configurar OAuth2 Google:** Ver [README-WORKFLOW.md](README-WORKFLOW.md#4-google-sheets-api)

#### C) Atualizar Sheet ID no Workflow

1. No nó **Salvar no Google Sheets**, encontre o campo `documentId`
2. Substitua `YOUR_GOOGLE_SHEET_ID` pelo ID real da sua planilha
3. Repita no nó **Atualizar Status no Sheets**
4. **Save** no topo do workflow

#### D) Testar Workflow

1. Clique em **Execute Workflow**
2. Aguarde 5-10 minutos
3. Verifique:
   - ✅ Google Sheets recebeu dados
   - ✅ Arquivos criados em `/output`

---

## 🎯 Primeiro Teste

### Testar Manualmente (Recomendado)

Antes de ativar a automação, faça um teste:

1. No workflow N8N, clique em **Execute Workflow**
2. Acompanhe a execução node por node
3. Verifique se há erros

**Tempo estimado:** 10-15 minutos por execução

### Verificar Saída

```bash
ls -lah /home/user/automacao-youtube/output/
```

Você deve ver:
- `audio_YYYYMMDD_HHMMSS.mp3` - Áudio TTS
- `subtitles_YYYYMMDD_HHMMSS.srt` - Legendas
- `scene_YYYYMMDD_HHMMSS_01.jpg` até `_10.jpg` - Imagens
- `thumbnail_YYYYMMDD_HHMMSS_1.jpg` até `_3.jpg` - Thumbnails
- `video_YYYYMMDD_HHMMSS.mp4` - Vídeo final

---

## ⚙️ Configurar Automação

### Ativar Execução Automática

1. No workflow, certifique-se de que está salvo
2. Clique no botão **Active** (topo, ao lado de "Save")
3. O workflow rodará automaticamente a cada 4 horas

### Alterar Intervalo

1. Clique no nó **Executar a cada 4 horas**
2. Mude `hoursInterval` para:
   - `2` = A cada 2 horas
   - `6` = A cada 6 horas
   - `12` = A cada 12 horas
3. **Save**

### Alterar Tema ou Idioma

1. Clique no nó **Configurações Flexíveis**
2. Edite os valores:

```javascript
tema: "histórias de superação empresarial"
idioma: "inglês"
pais: "Estados Unidos"
quantidade_palavras: 1000
```

3. **Save**

---

## 📊 Monitorar Execuções

### Ver Logs

```bash
# Logs do N8N
docker-compose logs -f n8n

# Logs do sistema
tail -f logs/*.log
```

### Ver Execuções no N8N

1. No N8N, vá em **Executions** (menu lateral)
2. Clique em uma execução para ver detalhes
3. Verde = sucesso, Vermelho = erro

---

## 🐛 Problemas Comuns

### ❌ "OpenAI API key invalid"

**Solução:**
1. Verifique se a chave está correta no `.env`
2. Recarregue o N8N: `docker-compose restart`
3. Reconfigure a credencial no workflow

### ❌ "Google Sheets: Permission denied"

**Solução:**
1. Certifique-se de que OAuth2 foi configurado corretamente
2. Verifique se autorizou o acesso à sua conta Google
3. Tente reconectar: **Disconnect** → **Connect my account**

### ❌ "FFmpeg: command not found"

**Solução:**
```bash
sudo apt update
sudo apt install -y ffmpeg
```

### ❌ "Cannot write to /output directory"

**Solução:**
```bash
chmod -R 755 /home/user/automacao-youtube/output
```

---

## 📚 Próximos Passos

### 1. Otimizar Conteúdo

- Ajustar prompts no workflow
- Testar diferentes temas
- Analisar CTR dos títulos

### 2. Integrar com YouTube

- Criar workflow de upload
- Usar YouTube Data API v3
- Automatizar publicação

### 3. Análise de Performance

- Rastrear visualizações
- Testar títulos A/B/C
- Otimizar thumbnails

---

## 🆘 Precisa de Ajuda?

1. **Documentação Completa:** [README-WORKFLOW.md](README-WORKFLOW.md)
2. **Google Sheets:** [GOOGLE-SHEETS-SETUP.md](GOOGLE-SHEETS-SETUP.md)
3. **Verificar Logs:** `docker-compose logs -f n8n`
4. **N8N Docs:** https://docs.n8n.io

---

## ✅ Checklist de Configuração

Marque conforme completa:

- [ ] Setup executado (`./setup.sh`)
- [ ] API keys configuradas no `.env`
- [ ] Google Sheet criada com cabeçalhos
- [ ] Sheet ID adicionado ao `.env`
- [ ] N8N iniciado (`docker-compose up -d`)
- [ ] Workflow importado
- [ ] Credencial OpenAI configurada
- [ ] Credencial Google Sheets (OAuth2) configurada
- [ ] Sheet ID atualizado nos nós do workflow
- [ ] Teste manual executado com sucesso
- [ ] Arquivos gerados em `/output` verificados
- [ ] Dados salvos no Google Sheets verificados
- [ ] Workflow ativado para execução automática

**Quando todos os itens estiverem marcados, sua automação estará pronta! 🎉**

---

**Tempo total de configuração:** ~15 minutos (com as API keys prontas)

**Boa automação! 🚀**
