# Contexto do projeto

## O jogo
Coroas Partidas Online: RPG online original, visto de cima (3/4), fantasia medieval de reis, magia e guerra.
Mesmo gênero dos MMORPGs 2D clássicos, com código, arte, mapas, nomes e sons próprios.

O último rei morreu sem herdeiro e a Coroa de Vidro, que mantinha a magia sob controle, se quebrou em quatro pedaços.
O jogador é um plebeu que jura lealdade a uma casa e sobe de escudeiro a lorde.

| Casa | Terra | Magia | Estilo |
| --- | --- | --- | --- |
| Varren | montanhas geladas | gelo | defesa, machado |
| Solmar | litoral e ilhas | maré | arco e mobilidade |
| Cindral | deserto vermelho | fogo | dano em área |
| Ervadal | florestas antigas | raízes | cura e armadilhas |

Combate com espada, arco e magia; vida e mana; sem sangue explícito. Moeda: Marco.
Visual: pixel art, tiles 32x32, uma cor marcante por casa.

## Prioridades
1. Base: andar, mapa, 2 jogadores em rede, chat
2. Combate: espada, arco, magia, vida, renascimento, arena
3. Identidade: criar personagem, skins, escolher casa, salvar
4. Economia: Marcos, loja, missões
5. Social: alianças, guerra por castelos, moradia
6. Ao vivo: eventos, ranking, moderação (denunciar e bloquear antes de abrir ao público)

## Blocos
1. Preparar  2. Andar  3. Espada  4. Rede  5. Primeira vila  6. Arena  7. Teste com amigos

## Estado atual
- Bloco 1: Godot 4.8 instalado e projeto criado.
- Bloco 2 / Cenário base: Concluído. Mapa de 80x60 tiles com grama, estradas, praça, castelo, casas, árvores, lago, colisões, Y-sort, e jogador com direções visíveis, balanço ao andar e colisão nos pés.
