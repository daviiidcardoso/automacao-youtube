#!/bin/bash

# ==================================================
# Script de Setup - Automação de Histórias YouTube
# ==================================================

set -e  # Sair em caso de erro

echo "======================================================"
echo "  Automação de Histórias Emocionantes - YouTube"
echo "======================================================"
echo ""

# Cores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Função para imprimir com cores
print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠ $1${NC}"
}

print_info() {
    echo -e "${BLUE}ℹ $1${NC}"
}

# Verificar se está no diretório correto
if [ ! -f "README-WORKFLOW.md" ]; then
    print_error "Execute este script no diretório raiz do projeto!"
    exit 1
fi

# ==================================================
# 1. Criar estrutura de diretórios
# ==================================================

print_info "Criando estrutura de diretórios..."

mkdir -p output
mkdir -p logs
mkdir -p workflows
mkdir -p n8n_data

print_success "Diretórios criados"

# ==================================================
# 2. Configurar permissões
# ==================================================

print_info "Configurando permissões..."

chmod -R 755 output
chmod -R 755 logs
chmod -R 755 workflows

print_success "Permissões configuradas"

# ==================================================
# 3. Verificar Docker
# ==================================================

print_info "Verificando Docker..."

if ! command -v docker &> /dev/null; then
    print_error "Docker não está instalado!"
    print_info "Instale o Docker: https://docs.docker.com/get-docker/"
    exit 1
fi

if ! command -v docker-compose &> /dev/null; then
    print_error "Docker Compose não está instalado!"
    print_info "Instale o Docker Compose: https://docs.docker.com/compose/install/"
    exit 1
fi

print_success "Docker e Docker Compose instalados"

# ==================================================
# 4. Verificar FFmpeg
# ==================================================

print_info "Verificando FFmpeg..."

if ! command -v ffmpeg &> /dev/null; then
    print_warning "FFmpeg não está instalado!"
    print_info "Para instalar: sudo apt install ffmpeg"

    read -p "Deseja instalar FFmpeg agora? (s/n): " install_ffmpeg
    if [ "$install_ffmpeg" = "s" ] || [ "$install_ffmpeg" = "S" ]; then
        sudo apt update
        sudo apt install -y ffmpeg
        print_success "FFmpeg instalado"
    else
        print_warning "FFmpeg não instalado. O vídeo será criado sem aceleração NVENC."
    fi
else
    print_success "FFmpeg instalado"

    # Verificar NVENC
    if ffmpeg -encoders 2>/dev/null | grep -q h264_nvenc; then
        print_success "Aceleração NVENC (GPU NVIDIA) disponível!"
    else
        print_warning "NVENC não disponível. Será usado x264 (CPU)."
    fi
fi

# ==================================================
# 5. Configurar arquivo .env
# ==================================================

print_info "Configurando variáveis de ambiente..."

if [ ! -f ".env" ]; then
    if [ -f ".env.example" ]; then
        cp .env.example .env
        print_success "Arquivo .env criado a partir de .env.example"
    else
        print_error "Arquivo .env.example não encontrado!"
        exit 1
    fi
else
    print_warning "Arquivo .env já existe. Não será sobrescrito."
fi

print_warning "IMPORTANTE: Edite o arquivo .env com suas API keys!"
echo ""

# ==================================================
# 6. Verificar e criar docker-compose.yml
# ==================================================

print_info "Verificando docker-compose.yml..."

if [ ! -f "docker-compose.yml" ]; then
    print_info "Criando docker-compose.yml..."

    cat > docker-compose.yml << 'EOF'
version: '3.8'

services:
  n8n:
    image: n8nio/n8n:latest
    container_name: n8n-automation
    restart: always
    ports:
      - "5678:5678"
    environment:
      - N8N_BASIC_AUTH_ACTIVE=true
      - N8N_BASIC_AUTH_USER=admin
      - N8N_BASIC_AUTH_PASSWORD=admin123
      - GENERIC_TIMEZONE=America/Sao_Paulo
      - N8N_HOST=0.0.0.0
      - WEBHOOK_URL=http://localhost:5678/
    env_file:
      - .env
    volumes:
      - ./n8n_data:/home/node/.n8n
      - ./output:/home/user/automacao-youtube/output
      - ./workflows:/home/user/automacao-youtube/workflows
      - ./logs:/home/user/automacao-youtube/logs
    networks:
      - n8n-network

networks:
  n8n-network:
    driver: bridge
EOF

    print_success "docker-compose.yml criado"
else
    print_warning "docker-compose.yml já existe. Não será sobrescrito."
fi

# ==================================================
# 7. Perguntar se deve iniciar N8N
# ==================================================

echo ""
print_info "Setup concluído!"
echo ""
print_warning "PRÓXIMOS PASSOS:"
echo ""
echo "1. Edite o arquivo .env e adicione suas API keys:"
echo "   - OPENAI_API_KEY"
echo "   - GEMINI_API_KEY"
echo "   - GROQ_API_KEY"
echo "   - GOOGLE_SHEET_ID"
echo ""
echo "2. Inicie o N8N:"
echo "   docker-compose up -d"
echo ""
echo "3. Acesse: http://localhost:5678"
echo "   Login: admin"
echo "   Senha: admin123"
echo ""
echo "4. Importe o workflow:"
echo "   workflows/emotional-story-automation.json"
echo ""
echo "5. Configure as credenciais no N8N:"
echo "   - OpenAI API"
echo "   - Google Sheets OAuth2"
echo ""
echo "6. Leia a documentação completa:"
echo "   README-WORKFLOW.md"
echo ""

read -p "Deseja iniciar o N8N agora? (s/n): " start_n8n

if [ "$start_n8n" = "s" ] || [ "$start_n8n" = "S" ]; then
    print_info "Iniciando N8N..."
    docker-compose up -d

    echo ""
    print_success "N8N iniciado com sucesso!"
    print_info "Aguarde alguns segundos para o N8N inicializar..."
    sleep 5

    print_info "Acesse: http://localhost:5678"
    print_info "Login: admin / admin123"
    echo ""

    # Tentar abrir no navegador (Linux)
    if command -v xdg-open &> /dev/null; then
        xdg-open http://localhost:5678 &> /dev/null &
        print_success "Abrindo navegador..."
    fi
else
    print_info "Para iniciar o N8N mais tarde, execute:"
    print_info "docker-compose up -d"
fi

echo ""
print_success "Setup concluído com sucesso!"
echo ""
print_info "Consulte README-WORKFLOW.md para instruções detalhadas."
echo ""
