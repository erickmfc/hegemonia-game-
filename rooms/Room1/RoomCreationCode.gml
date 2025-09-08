/// Room Creation Code - Room1
/// Inicialização do Simple Dashboard e Research Center

show_debug_message("Room1 creation code executando...");

// Cria uma instância do dashboard simples
var _dashboard_instance = instance_create_layer(0, 0, "rm_mapa_principal", obj_simple_dashboard);

if (instance_exists(_dashboard_instance)) {
    show_debug_message("Simple Dashboard criado com sucesso na sala Room1. ID: " + string(_dashboard_instance));
} else {
    show_debug_message("ERRO: Falha ao criar Simple Dashboard!");
}

// Cria uma instância do centro de pesquisa para habilitar a tecla B
if (object_exists(obj_research_center)) {
    var _research_instance = instance_create_layer(0, 0, "rm_mapa_principal", obj_research_center);
    
    if (instance_exists(_research_instance)) {
        show_debug_message("Research Center criado com sucesso na sala Room1. ID: " + string(_research_instance));
    } else {
        show_debug_message("ERRO: Falha ao criar Research Center!");
    }
} else {
    show_debug_message("AVISO: obj_research_center não existe no projeto. Sistema de pesquisa desabilitado temporariamente.");
    // Temporariamente desabilita o sistema de pesquisa até o objeto ser reconhecido
    global.menu_pesquisa_aberto = false;
}

// Cria uma instância do menu de construção
if (object_exists(obj_menu_construcao)) {
    var _menu_construcao_instance = instance_create_layer(0, 0, "rm_mapa_principal", obj_menu_construcao);
    
    if (instance_exists(_menu_construcao_instance)) {
        show_debug_message("Menu de Construção criado com sucesso na sala Room1. ID: " + string(_menu_construcao_instance));
    } else {
        show_debug_message("ERRO: Falha ao criar Menu de Construção!");
    }
} else {
    show_debug_message("AVISO: obj_menu_construcao não existe no projeto. Sistema de construção desabilitado temporariamente.");
}

// Cria uma instância do controlador de construção para gerenciar o fantasma
// Abordagem direta - tenta criar diretamente sem object_exists() que pode falhar
try {
    var _controlador_construcao_instance = instance_create_layer(0, 0, "rm_mapa_principal", obj_controlador_construcao);
    
    if (instance_exists(_controlador_construcao_instance)) {
        show_debug_message("Controlador de Construção criado com sucesso na sala Room1. ID: " + string(_controlador_construcao_instance));
    } else {
        show_debug_message("ERRO: Falha ao criar Controlador de Construção!");
    }
} catch (_error) {
    show_debug_message("AVISO: obj_controlador_construcao não registrado no projeto. Erro: " + string(_error));
    show_debug_message("Sistema de fantasma de construção temporiamente desabilitado.");
}

// Cria uma instância do menu de ação
try {
    var _menu_acao_instance = instance_create_layer(0, 0, "rm_mapa_principal", obj_menu_acao);
    
    if (instance_exists(_menu_acao_instance)) {
        show_debug_message("Menu de Ação criado com sucesso na sala Room1. ID: " + string(_menu_acao_instance));
        show_debug_message("DEBUG: Verificando se o objeto foi criado corretamente");
    } else {
        show_debug_message("ERRO: Falha ao criar Menu de Ação!");
    }
} catch (_error) {
    show_debug_message("AVISO: obj_menu_acao não registrado no projeto. Erro: " + string(_error));
    show_debug_message("Sistema de comandos desabilitado temporariamente.");
}

// === SISTEMA LIMPO - APENAS MOVIMENTAÇÃO ===
show_debug_message("=== SISTEMA LIMPO - APENAS MOVIMENTAÇÃO BÁSICA ===");
show_debug_message("Clique esquerdo para selecionar, clique direito para mover");

// === INICIALIZAR VARIÁVEIS GLOBAIS ===
if (!variable_global_exists("populacao_cidade")) {
    global.populacao_cidade = 0;
    show_debug_message("🏙️ População da cidade inicializada: 0");
}

if (!variable_global_exists("dinheiro_pais")) {
    global.dinheiro_pais = 10000; // Dinheiro inicial
    show_debug_message("💰 Dinheiro do país inicializado: $10.000");
}

// === CRIAR INIMIGOS PARA TESTE DO SISTEMA DE ATAQUE ===
show_debug_message("=== CRIANDO INIMIGOS PARA TESTE DO SISTEMA DE ATAQUE ===");

// Tentar criar inimigos com obj_inimigo_teste primeiro (OBJETO NOVO)
var inimigos_criados = 0;
var usar_fallback = false;

// Verificar se o objeto obj_inimigo existe
if (object_exists(obj_inimigo)) {
    show_debug_message("✅ obj_inimigo encontrado no projeto");
    
    // Criar 2 inimigos usando obj_inimigo
    for (var i = 0; i < 2; i++) {
        var inimigo = instance_create_layer(400 + (i * 150), 300 + (i * 100), "rm_mapa_principal", obj_inimigo);
        
        if (instance_exists(inimigo)) {
            inimigos_criados++;
            show_debug_message("🎯 Inimigo " + string(inimigos_criados) + " criado com obj_inimigo - ID: " + string(inimigo) + " | Posição: " + string(inimigo.x) + ", " + string(inimigo.y));
            show_debug_message("🎯 Inimigo configurado automaticamente com HP: 100/100 e nação: 2");
        } else {
            show_debug_message("❌ ERRO: Falha ao criar inimigo " + string(i + 1) + " com obj_inimigo");
            usar_fallback = true;
        }
    }
    
    if (inimigos_criados == 0) {
        show_debug_message("❌ Falha total ao criar inimigos com obj_inimigo - usando fallback");
        usar_fallback = true;
    }
} else {
    show_debug_message("❌ ERRO: obj_inimigo não encontrado no projeto!");
    show_debug_message("❌ Verifique se o objeto foi criado e salvo corretamente");
    usar_fallback = true;
}

// Se precisar usar fallback ou se obj_inimigo_teste falhou
if (usar_fallback) {
    show_debug_message("🔄 Usando obj_infantaria como fallback para criar inimigos...");
    
    for (var i = 0; i < 2; i++) {
        var inimigo = instance_create_layer(400 + (i * 150), 300 + (i * 100), "rm_mapa_principal", obj_infantaria);
        
        if (instance_exists(inimigo)) {
            // Configurar como inimigo
            inimigo.nacao_proprietaria = 2; // 2 = inimigo
            inimigo.hp_atual = 100;
            inimigo.hp_max = 100;
            inimigo.estado = "livre";
            inimigo.comando_atual = "LIVRE";
            
            show_debug_message("🎯 Inimigo " + string(i + 1) + " criado com obj_infantaria - ID: " + string(inimigo) + " | Posição: " + string(inimigo.x) + ", " + string(inimigo.y));
        } else {
            show_debug_message("❌ ERRO: Falha ao criar inimigo " + string(i + 1) + " mesmo com fallback");
        }
    }
}

show_debug_message("🎯 Total de inimigos criados: " + string(inimigos_criados));

show_debug_message("=== SISTEMA DE CASAS E ECONOMIA ATIVO ===");
show_debug_message("🏠 Cada casa adiciona 10 pessoas");
show_debug_message("🏦 Banco gera dinheiro baseado na população");
show_debug_message("💵 Taxa: $25 por habitante a cada 3 segundos");
show_debug_message("⚔️ Sistema de Ataque Ativo - Clique esquerdo para selecionar, direito para atacar/mover");