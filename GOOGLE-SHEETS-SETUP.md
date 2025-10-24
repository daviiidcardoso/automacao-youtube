# 📊 Configuração do Google Sheets

Este documento explica como configurar a planilha do Google Sheets para armazenar os dados dos vídeos gerados.

---

## 🎯 Passo a Passo

### 1. Criar Nova Planilha

1. Acesse: https://sheets.google.com
2. Clique em **+ Criar** → **Planilha em branco**
3. Renomeie a planilha para: **Automação YouTube - Histórias Emocionantes**

### 2. Configurar a Aba "Histórias"

1. Renomeie a primeira aba para: **Histórias**
2. Na primeira linha (linha 1), adicione os seguintes cabeçalhos:

#### Cabeçalhos da Planilha (cole na linha 1):

```
timestamp	video_id	tema	idioma	pais	historia	titulo_a	titulo_b	titulo_c	thumbnail_prompt_1	thumbnail_prompt_2	thumbnail_prompt_3	descricao	hashtags	tags	status	audio_path	video_path	thumbnail_path	data_processamento
```

#### Descrição das Colunas:

| Coluna | Tipo | Descrição |
|--------|------|-----------|
| `timestamp` | Data/Hora | Data e hora de criação da história |
| `video_id` | Texto | ID único do vídeo (formato: YYYYMMDD_HHMMSS) |
| `tema` | Texto | Tema da história configurado |
| `idioma` | Texto | Idioma da história |
| `pais` | Texto | País onde a história se passa |
| `historia` | Texto (longo) | Texto completo da história |
| `titulo_a` | Texto | Título viral - Opção A (teste A/B/C) |
| `titulo_b` | Texto | Título viral - Opção B (teste A/B/C) |
| `titulo_c` | Texto | Título viral - Opção C (teste A/B/C) |
| `thumbnail_prompt_1` | Texto | Prompt para thumbnail - Opção 1 |
| `thumbnail_prompt_2` | Texto | Prompt para thumbnail - Opção 2 |
| `thumbnail_prompt_3` | Texto | Prompt para thumbnail - Opção 3 |
| `descricao` | Texto (longo) | Descrição otimizada para SEO do YouTube |
| `hashtags` | Texto | 3 hashtags de alto volume |
| `tags` | Texto | Tags separadas por vírgula (máx 500 chars) |
| `status` | Texto | Status do processamento (gerado/processado) |
| `audio_path` | Texto | Caminho do arquivo de áudio MP3 |
| `video_path` | Texto | Caminho do vídeo final MP4 |
| `thumbnail_path` | Texto | Caminho da thumbnail principal |
| `data_processamento` | Data/Hora | Data e hora de conclusão do processamento |

### 3. Formatar a Planilha (Opcional)

#### Formatar Cabeçalhos:

1. Selecione a linha 1 (cabeçalhos)
2. **Negrito** (Ctrl+B)
3. Fundo: Cinza escuro
4. Texto: Branco
5. Alinhamento: Centralizado

#### Ajustar Larguras das Colunas:

| Coluna | Largura Sugerida |
|--------|------------------|
| timestamp | 150px |
| video_id | 150px |
| tema | 200px |
| idioma | 100px |
| pais | 100px |
| historia | 500px |
| titulo_a, titulo_b, titulo_c | 300px cada |
| thumbnail_prompt_1, 2, 3 | 400px cada |
| descricao | 500px |
| hashtags | 200px |
| tags | 400px |
| status | 100px |
| audio_path | 300px |
| video_path | 300px |
| thumbnail_path | 300px |
| data_processamento | 150px |

#### Congelar Primeira Linha:

1. Selecione a linha 1
2. **Visualizar** → **Congelar** → **1 linha**

### 4. Obter ID da Planilha

1. Copie a URL da planilha
2. O ID está entre `/d/` e `/edit`

Exemplo:
```
https://docs.google.com/spreadsheets/d/1AbC123dEfG456HiJ789KlM/edit
                                      ^^^^^^^^^^^^^^^^^^^^^^
                                      Este é o ID da planilha
```

3. Cole este ID no arquivo `.env` em `GOOGLE_SHEET_ID`

### 5. Atualizar Workflow N8N

1. Abra o workflow no N8N
2. Encontre o nó **Salvar no Google Sheets**
3. No campo `documentId`, substitua `YOUR_GOOGLE_SHEET_ID` pelo ID real
4. Faça o mesmo no nó **Atualizar Status no Sheets**
5. Salve o workflow

---

## 🔐 Configurar Permissões

### Compartilhar Planilha (Opcional)

Se quiser que outras pessoas vejam os dados:

1. Clique em **Compartilhar** (canto superior direito)
2. Adicione e-mails ou configure para "Qualquer pessoa com o link"
3. Defina permissões (Visualizador, Comentador ou Editor)

### Permissões da API

A API do Google Sheets (via OAuth2 no N8N) terá acesso automaticamente à planilha quando você autorizar a conexão.

---

## 📊 Estrutura de Exemplo

Aqui está um exemplo de como os dados aparecerão:

| timestamp | video_id | tema | idioma | pais | historia | titulo_a | ... |
|-----------|----------|------|--------|------|----------|----------|-----|
| 2025-10-24T10:00:00 | 20251024_100000 | superação | português brasileiro | Brasil | Era uma vez... | Ele perdeu tudo mas... | ... |

---

## 🎨 Validação de Dados (Opcional)

### Coluna "status"

Adicione validação de dados para garantir valores consistentes:

1. Selecione toda a coluna `status` (clique no cabeçalho P)
2. **Dados** → **Validação de dados**
3. Critérios: **Lista de itens**
4. Itens: `gerado,processado,erro,publicado`
5. **Salvar**

Isso criará um dropdown com opções pré-definidas.

---

## 📈 Fórmulas Úteis (Opcional)

### Contar vídeos gerados hoje:

```
=COUNTIFS(A:A,">="&TODAY(),A:A,"<"&TODAY()+1)
```

### Contar vídeos por status:

```
=COUNTIF(P:P,"processado")
```

### Calcular taxa de sucesso:

```
=COUNTIF(P:P,"processado")/COUNTA(A:A)-1
```

---

## 🔄 Backup Automático

O Google Sheets já faz backup automático, mas você pode:

1. **Fazer cópia manual:**
   - **Arquivo** → **Fazer uma cópia**

2. **Exportar CSV periodicamente:**
   - **Arquivo** → **Fazer download** → **CSV**

3. **Usar Google Drive API para backup automático** (avançado)

---

## 🚀 Integração com YouTube API

Após ter dados na planilha, você pode criar um workflow adicional para:

1. Ler dados do Google Sheets
2. Fazer upload do vídeo via YouTube API
3. Usar título, descrição, tags da planilha
4. Atualizar status para "publicado"

---

## 📝 Notas Importantes

### Limites do Google Sheets:

- **Máximo de células:** 10 milhões
- **Máximo de colunas:** 18.278 (você está usando apenas 20)
- **Tamanho máximo de célula:** 50.000 caracteres

Com 20 colunas, você pode armazenar aproximadamente **500.000 vídeos** antes de atingir o limite.

### Dicas de Performance:

1. **Não use muitas fórmulas** em células com dados gerados
2. **Crie abas separadas** para análises e dashboards
3. **Arquive dados antigos** periodicamente em novas planilhas

---

## 🎯 Template Pronto

Um arquivo CSV de template está disponível em:
```
google-sheets-template.csv
```

Você pode:
1. Abrir este CSV
2. Importar no Google Sheets
3. Já terá os cabeçalhos corretos

---

## ✅ Checklist de Configuração

- [ ] Planilha criada no Google Sheets
- [ ] Aba renomeada para "Histórias"
- [ ] Cabeçalhos adicionados na linha 1
- [ ] Larguras de colunas ajustadas
- [ ] Primeira linha congelada
- [ ] ID da planilha copiado
- [ ] ID adicionado ao arquivo .env
- [ ] ID atualizado nos nós do workflow N8N
- [ ] OAuth2 configurado no N8N
- [ ] Teste realizado (workflow executado com sucesso)

---

**Pronto! Sua planilha está configurada e pronta para receber dados automaticamente do workflow N8N.** 🎉
