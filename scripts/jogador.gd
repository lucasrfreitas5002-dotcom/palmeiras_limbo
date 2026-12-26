extends CharacterBody2D

@export var velocidade: float = 200.0
var direcao_atual: String = "frente"
var tempo_passo: float = 0.0

func _physics_process(delta: float) -> void:
	var direcao := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direcao * velocidade
	
	if direcao.length() > 0:
		tempo_passo += delta * 14.0
		if abs(direcao.x) > abs(direcao.y):
			if direcao.x > 0:
				direcao_atual = "direita"
			else:
				direcao_atual = "esquerda"
		else:
			if direcao.y > 0:
				direcao_atual = "frente"
			else:
				direcao_atual = "costas"
	else:
		tempo_passo = 0.0
		
	move_and_slide()
	queue_redraw()

func _draw() -> void:
	var balanco = sin(tempo_passo) * 2.5 if velocity.length() > 0 else 0.0
	
	# Sombra nos pés (0,0 é nos pés)
	draw_ellipse(Vector2(0, 0), 10, 5, Color(0, 0, 0, 0.35))
	
	var y_offset = balanco
	
	# Corpo
	draw_rect(Rect2(-7, -22 + y_offset, 14, 18), Color(0.2, 0.38, 0.7))
	
	# Cabeça
	draw_circle(Vector2(0, -28 + y_offset), 9, Color(0.85, 0.65, 0.45))
	
	# Detalhes de direção na cabeça/cabelo/rosto
	match direcao_atual:
		"frente":
			draw_rect(Rect2(-5, -34 + y_offset, 10, 4), Color(0.25, 0.18, 0.12)) # Cabelo
			draw_circle(Vector2(-3, -27 + y_offset), 1.5, Color(0.1, 0.1, 0.1)) # Olho esquerdo
			draw_circle(Vector2(3, -27 + y_offset), 1.5, Color(0.1, 0.1, 0.1)) # Olho direito
		"costas":
			draw_rect(Rect2(-6, -35 + y_offset, 12, 8), Color(0.25, 0.18, 0.12)) # Cabelo costas
		"esquerda":
			draw_rect(Rect2(-2, -34 + y_offset, 6, 6), Color(0.25, 0.18, 0.12))
			draw_circle(Vector2(-4, -27 + y_offset), 1.5, Color(0.1, 0.1, 0.1))
		"direita":
			draw_rect(Rect2(-4, -34 + y_offset, 6, 6), Color(0.25, 0.18, 0.12))
			draw_circle(Vector2(4, -27 + y_offset), 1.5, Color(0.1, 0.1, 0.1))
