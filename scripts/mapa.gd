@tool
extends Node2D

const TILE_SIZE := 32
const MAP_WIDTH := 80
const MAP_HEIGHT := 60
const LAGO := Rect2(55 * TILE_SIZE, 42 * TILE_SIZE, 16 * TILE_SIZE, 12 * TILE_SIZE)

# Desenho de um objeto do mapa. A origem (0, 0) fica na base,
# para o jogador passar na frente ou atrás pela ordem em Y.
class Desenho extends Node2D:
	var tipo: String = ""

	func _draw() -> void:
		match tipo:
			"arvore":
				draw_rect(Rect2(-4, -24, 8, 24), Color(0.42, 0.28, 0.16))
				draw_circle(Vector2(0, -40), 26, Color(0.07, 0.24, 0.10))
				draw_circle(Vector2(-9, -34), 17, Color(0.08, 0.40, 0.16))
				draw_circle(Vector2(9, -34), 17, Color(0.12, 0.46, 0.19))
				draw_circle(Vector2(0, -48), 16, Color(0.16, 0.52, 0.22))
			"casa":
				draw_rect(Rect2(-40, -56, 80, 56), Color(0.66, 0.48, 0.30))
				draw_rect(Rect2(-8, -28, 16, 28), Color(0.30, 0.18, 0.10))
				draw_rect(Rect2(-30, -44, 16, 16), Color(0.30, 0.55, 0.75))
				draw_rect(Rect2(14, -44, 16, 16), Color(0.30, 0.55, 0.75))
				draw_colored_polygon(PackedVector2Array([Vector2(-52, -54), Vector2(0, -94), Vector2(52, -54)]), Color(0.70, 0.22, 0.15))
			"castelo":
				var pedra := Color(0.50, 0.50, 0.56)
				var torre := Color(0.40, 0.40, 0.47)
				draw_rect(Rect2(-320, -288, 640, 288), pedra)
				draw_rect(Rect2(-320, -384, 128, 384), torre)
				draw_rect(Rect2(192, -384, 128, 384), torre)
				for x in range(-320, 320, 32):
					var topo := -396 if (x < -192 or x >= 192) else -300
					draw_rect(Rect2(x, topo, 18, 14), Color(0.62, 0.62, 0.68))
				draw_rect(Rect2(-40, -112, 80, 112), Color(0.28, 0.18, 0.10))
				draw_circle(Vector2(0, -112), 40, Color(0.28, 0.18, 0.10))
				draw_string(ThemeDB.fallback_font, Vector2(-128, -200), "CASTELO DA COROA", HORIZONTAL_ALIGNMENT_CENTER, 256, 22, Color(0.98, 0.86, 0.25))

func _ready() -> void:
	if not Engine.is_editor_hint():
		gerar_cenario()
	queue_redraw()

func _draw() -> void:
	var largura := MAP_WIDTH * TILE_SIZE
	var altura := MAP_HEIGHT * TILE_SIZE
	var centro := Vector2(40, 30) * TILE_SIZE
	var estrada := Color(0.48, 0.38, 0.26)
	draw_rect(Rect2(0, 0, largura, altura), Color(0.18, 0.32, 0.18))
	draw_rect(Rect2(centro - Vector2(8, 8) * TILE_SIZE, Vector2(16, 16) * TILE_SIZE), Color(0.52, 0.42, 0.28))
	draw_rect(Rect2(centro.x - 2 * TILE_SIZE, 0, 4 * TILE_SIZE, altura), estrada)
	draw_rect(Rect2(0, centro.y - 2 * TILE_SIZE, largura, 4 * TILE_SIZE), estrada)
	draw_rect(LAGO.grow(16), Color(0.82, 0.75, 0.50))
	draw_rect(LAGO, Color(0.20, 0.40, 0.65))
	for onda in [Vector2(32, 32), Vector2(64, 96), Vector2(40, 160), Vector2(280, 240)]:
		draw_line(LAGO.position + onda, LAGO.position + onda + Vector2(140, 0), Color(0.3, 0.55, 0.8, 0.6), 3)

func gerar_cenario() -> void:
	y_sort_enabled = true
	var largura := MAP_WIDTH * TILE_SIZE
	var altura := MAP_HEIGHT * TILE_SIZE

	criar_colisao_retangulo(Rect2(0, 0, largura, TILE_SIZE))
	criar_colisao_retangulo(Rect2(0, altura - TILE_SIZE, largura, TILE_SIZE))
	criar_colisao_retangulo(Rect2(0, 0, TILE_SIZE, altura))
	criar_colisao_retangulo(Rect2(largura - TILE_SIZE, 0, TILE_SIZE, altura))
	criar_colisao_retangulo(LAGO)

	var forma_castelo := RectangleShape2D.new()
	forma_castelo.size = Vector2(640, 288)
	criar_objeto("castelo", Vector2(40, 12) * TILE_SIZE, forma_castelo, Vector2(0, -144))

	for tile in [Vector2(18, 18), Vector2(58, 18), Vector2(18, 42), Vector2(46, 50)]:
		var forma := RectangleShape2D.new()
		forma.size = Vector2(80, 40)
		criar_objeto("casa", tile * TILE_SIZE + Vector2(48, 80), forma, Vector2(0, -20))

	var arvores := [
		Vector2(10, 8), Vector2(14, 6), Vector2(68, 8), Vector2(72, 10),
		Vector2(8, 25), Vector2(10, 52), Vector2(14, 55), Vector2(74, 52),
		Vector2(25, 24), Vector2(50, 24), Vector2(32, 45), Vector2(48, 45),
		Vector2(22, 12), Vector2(56, 12)
	]
	for tile in arvores:
		var forma := CircleShape2D.new()
		forma.radius = 12.0
		criar_objeto("arvore", tile * TILE_SIZE + Vector2(24, 52), forma, Vector2(0, -6))

func criar_objeto(tipo: String, base: Vector2, forma: Shape2D, deslocamento: Vector2) -> void:
	var corpo := StaticBody2D.new()
	corpo.position = base
	var colisao := CollisionShape2D.new()
	colisao.shape = forma
	colisao.position = deslocamento
	corpo.add_child(colisao)
	var desenho := Desenho.new()
	desenho.tipo = tipo
	corpo.add_child(desenho)
	add_child(corpo)

func criar_colisao_retangulo(rect: Rect2) -> void:
	var corpo := StaticBody2D.new()
	var colisao := CollisionShape2D.new()
	var forma := RectangleShape2D.new()
	forma.size = rect.size
	colisao.shape = forma
	colisao.position = rect.get_center()
	corpo.add_child(colisao)
	add_child(corpo)
