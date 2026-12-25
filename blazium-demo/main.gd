extends Node2D

# Single-player mechanics experiment; no assets or network required.
const CENTER := Vector2(480, 302)
const SITES := [Vector2(365,220),Vector2(480,172),Vector2(595,220),Vector2(650,302),Vector2(595,384),Vector2(480,432),Vector2(365,384),Vector2(310,302)]
const PORTS := [Vector2(480,83),Vector2(894,302),Vector2(480,512),Vector2(66,302)]
const COST := 25
const MAX_HP := 100
var rng := RandomNumberGenerator.new()
var enemies: Array[Dictionary] = []
var towers: Array[Dictionary] = []
var shots: Array[Dictionary] = []
var terrain: Array[Vector2] = []
var gold := 75
var hp := MAX_HP
var wave := 1
var phase := "prep"
var remaining := 0
var spawn_clock := 0.0
var elapsed := 0.0
var defeated := 0
var notice := "Bir kule noktası seç, sonra saldırıyı başlat."
var wave_button: Button
var reset_button: Button
var smoke := false
var smoke_frame := 0
var font := ThemeDB.fallback_font

func _ready() -> void:
	rng.seed = 5026
	for i in range(105):
		terrain.append(Vector2(rng.randf_range(42,918),rng.randf_range(112,490)))
	wave_button = Button.new()
	wave_button.position = Vector2(710,542)
	wave_button.size = Vector2(228,44)
	wave_button.add_theme_font_size_override("font_size",20)
	wave_button.pressed.connect(start_wave)
	add_child(wave_button)
	reset_button = Button.new()
	reset_button.position = Vector2(20,542)
	reset_button.size = Vector2(115,44)
	reset_button.text = "Yeniden"
	reset_button.pressed.connect(reset_game)
	add_child(reset_button)
	smoke = OS.get_cmdline_user_args().has("--smoke")
	if smoke:
		call_deferred("run_smoke")
	refresh()

func reset_game() -> void:
	enemies.clear(); towers.clear(); shots.clear()
	gold = 75; hp = MAX_HP; wave = 1; defeated = 0; phase = "prep"; remaining = 0
	notice = "Bir kule noktası seç, sonra saldırıyı başlat."
	refresh()

func refresh() -> void:
	wave_button.text = "SALDIRIYI BAŞLAT" if phase == "prep" else ("HİSAR DÜŞTÜ" if phase == "lost" else "SAVAŞ SÜRÜYOR")
	wave_button.disabled = phase != "prep"
	queue_redraw()

func build_at(index: int) -> bool:
	if phase == "lost" or index < 0 or index >= SITES.size(): return false
	for t in towers:
		if t.site == index:
			notice = "Bu nokta dolu."
			return false
	if gold < COST:
		notice = "Kule için 25 altın gerekli."
		return false
	gold -= COST
	towers.append({"site":index,"cool":0.0})
	notice = "Okçu kulesi hazır. Savaşta da kule kurabilirsin."
	refresh()
	return true

func _unhandled_input(event: InputEvent) -> void:
	var p := Vector2.ZERO
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		p = event.position
	elif event is InputEventScreenTouch and event.pressed:
		p = event.position
	elif event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_SPACE:
		start_wave(); return
	else: return
	for i in range(SITES.size()):
		if p.distance_to(SITES[i]) <= 36.0:
			build_at(i); queue_redraw(); return

func start_wave() -> void:
	if phase != "prep": return
	phase = "fight"
	remaining = 7 + wave * 3
	spawn_clock = 0.0
	notice = "Merkezi koru! Düşmanlar otomatik hedef alınır."
	refresh()

func step(dt: float) -> void:
	elapsed += dt
	for i in range(shots.size()-1,-1,-1):
		shots[i].life -= dt
		if shots[i].life <= 0: shots.remove_at(i)
	if phase != "fight": return
	spawn_clock -= dt
	if remaining > 0 and spawn_clock <= 0:
		var port: int = (wave-1 + remaining % mini(wave,4)) % 4
		var heavy := remaining % 5 == 0 and wave >= 2
		var pos: Vector2 = PORTS[port]
		pos += Vector2(rng.randf_range(-12,12),rng.randf_range(-12,12))
		enemies.append({"p":pos,"hp":3 if heavy else 2,"heavy":heavy})
		remaining -= 1
		spawn_clock += 0.55
	for t in towers:
		t.cool = maxf(0.0,t.cool-dt)
		if t.cool > 0.0: continue
		var best := -1
		var best_d := 184.0
		var origin: Vector2 = SITES[t.site]
		for j in range(enemies.size()):
			var d := origin.distance_to(enemies[j].p)
			if d < best_d:
				best = j; best_d = d
		if best >= 0:
			var e: Dictionary = enemies[best]
			shots.append({"a":origin,"b":e.p,"life":0.13})
			e.hp -= 1; t.cool = 0.43
			if e.hp <= 0:
				enemies.remove_at(best); gold += 3; defeated += 1
	for i in range(enemies.size()-1,-1,-1):
		var e: Dictionary = enemies[i]
		var speed := 44.0 if e.heavy else 64.0
		e.p = e.p.move_toward(CENTER, speed*dt)
		if e.p.distance_to(CENTER) <= 28:
			hp = maxi(0,hp-(12 if e.heavy else 8)); enemies.remove_at(i)
	if hp <= 0:
		phase = "lost"; notice = "Hisar düştü. Yeniden dene."; refresh()
	elif remaining == 0 and enemies.is_empty():
		gold += 25; wave += 1; phase = "prep"
		notice = "Dalga temizlendi! +25 altın. Yeni cepheye hazırlan."
		refresh()

func _physics_process(delta: float) -> void:
	if not smoke: step(delta)
	queue_redraw()

func label_at(p: Vector2, value: String, size: int = 17, color: Color = Color("e9dfbf")) -> void:
	draw_string(font,p,value,HORIZONTAL_ALIGNMENT_LEFT,-1,size,color)

func _draw() -> void:
	draw_rect(Rect2(0,0,960,600),Color("151e1b"))
	draw_rect(Rect2(12,76,936,450),Color("293d32"))
	for i in range(terrain.size()):
		var p: Vector2 = terrain[i]
		if p.distance_to(CENTER) < 200: continue
		var w := float(13+i%17)
		var color := Color("314737") if i%2==0 else Color("354b38")
		draw_colored_polygon(PackedVector2Array([p+Vector2(-w,8),p+Vector2(-4,-w),p+Vector2(w,2),p+Vector2(4,w)]),color)
	for port in PORTS:
		draw_line(port,CENTER,Color("465144"),48)
		draw_line(port,CENTER,Color("59604a"),35)
	for i in range(mini(wave,4)):
		var p: Vector2 = PORTS[(wave-1+i)%4]
		draw_circle(p,15,Color("a45143")); draw_circle(p,9,Color("e0a16b"),false,2)
	draw_circle(CENTER,145,Color("34463a"))
	draw_arc(CENTER,145,0,TAU,72,Color("5b6c53"),2,true)
	# Low-poly top-down keep; no perspective or 3D geometry.
	draw_circle(CENTER+Vector2(4,6),42,Color("172a25"))
	var base := Rect2(CENTER-Vector2(34,34),Vector2(68,68))
	draw_rect(base,Color("c0b38b")); draw_rect(base.grow(-7),Color("766d55"))
	draw_colored_polygon(PackedVector2Array([CENTER+Vector2(-23,-22),CENTER+Vector2(24,-22),CENTER+Vector2(24,24),CENTER]),Color("a58f61"))
	for off in [Vector2(-30,-30),Vector2(30,-30),Vector2(-30,30),Vector2(30,30)]:
		draw_rect(Rect2(CENTER+off-Vector2(10,10),Vector2(20,20)),Color("ded0a2"))
	draw_rect(Rect2(CENTER+Vector2(-8,19),Vector2(16,15)),Color("3d382f"))
	for i in range(SITES.size()):
		var p: Vector2 = SITES[i]
		var occupied := false
		for t in towers:
			if t.site == i: occupied = true; break
		if occupied:
			draw_circle(p+Vector2(3,5),22,Color("1d2b25"))
			draw_circle(p,20,Color("b1ad86")); draw_circle(p,15,Color("5a6f63"))
			draw_colored_polygon(PackedVector2Array([p+Vector2(0,-13),p+Vector2(13,8),p+Vector2(-13,8)]),Color("d5c58a"))
		else:
			draw_circle(p,26,Color("203329")); draw_arc(p,26,0,TAU,32,Color("b6ae78") if gold>=COST else Color("777f69"),2,true)
			draw_line(p-Vector2(7,0),p+Vector2(7,0),Color("d8cc9b"),2); draw_line(p-Vector2(0,7),p+Vector2(0,7),Color("d8cc9b"),2)
	for e in enemies:
		var p: Vector2 = e.p
		var r := 10.0 if e.heavy else 7.0
		draw_circle(p+Vector2(2,3),r,Color("202c25"))
		draw_colored_polygon(PackedVector2Array([p+Vector2(0,-r),p+Vector2(r,0),p+Vector2(0,r),p+Vector2(-r,0)]),Color("ce7659") if e.heavy else Color("b95245"))
		draw_line(p-Vector2(r,-r-3),p+Vector2(r,-r-3),Color("edc27e"),2)
	for s in shots:
		draw_line(s.a,s.b,Color("f2d08a"),2,true)
	draw_rect(Rect2(0,0,960,67),Color("1c2924"))
	label_at(Vector2(22,32),"HİSAR",29,Color("e6cc94"))
	label_at(Vector2(24,53),"SAVUNMA DENEYİ",11)
	label_at(Vector2(220,28),"ALTIN  %d"%gold,22)
	label_at(Vector2(220,52),"Kule: 25 altın",14,Color("a5b3a0"))
	label_at(Vector2(400,28),"HİSAR  %d / 100"%hp,20)
	draw_rect(Rect2(400,40,180,8),Color("35473b")); draw_rect(Rect2(400,40,180*hp/100.0,8),Color("9bb579"))
	label_at(Vector2(645,28),"DALGA %d"%wave,21)
	label_at(Vector2(645,52),"%d düşman yenildi"%defeated,14,Color("a5b3a0"))
	draw_rect(Rect2(0,530,960,70),Color("1c2924"))
	label_at(Vector2(151,558),notice,15)
	label_at(Vector2(151,581),"+ noktasına dokun • Kuleler otomatik ateş eder",13,Color("a5b3a0"))

func verify_test(ok: bool, message: String) -> bool:
	if not ok:
		push_error("HISAR_TEST_FAIL: " + message)
		get_tree().quit(1)
	return ok

func run_smoke() -> void:
	# Exercise real input dispatch and game logic; use a fixed step for reproducibility.
	var ev := InputEventMouseButton.new()
	ev.position = SITES[1]; ev.button_index = MOUSE_BUTTON_LEFT; ev.pressed = true
	_unhandled_input(ev)
	if not verify_test(towers.size()==1 and gold==50,"placement input"): return
	if not verify_test(not build_at(1) and gold==50,"duplicate placement"): return
	if not verify_test(build_at(0) and build_at(2) and gold==0 and not build_at(3),"budget"): return
	start_wave()
	for i in range(40): step(1.0/60.0)
	if not verify_test(phase=="fight" and remaining<10,"spawn"): return
	queue_redraw()
	if not DisplayServer.get_name() == "headless":
		await RenderingServer.frame_post_draw
		get_viewport().get_texture().get_image().save_png(OS.get_environment("HISAR_SCREENSHOT"))
	for i in range(3600):
		step(1.0/60.0)
		if phase!="fight": break
	if not verify_test(phase=="prep" and wave==2 and hp>0 and defeated>0,"wave win"): return
	print("HISAR_SMOKE_PASS wave=",wave," hp=",hp," kills=",defeated," gold=",gold)
	reset_game(); start_wave()
	for i in range(4800):
		step(1.0/60.0)
		if phase!="fight": break
	if not verify_test(phase=="prep" and hp==20,"unprotected damage"): return
	start_wave()
	for i in range(4800):
		step(1.0/60.0)
		if phase=="lost": break
	if not verify_test(phase=="lost" and hp==0,"loss"): return
	print("HISAR_LOSS_PASS")
	get_tree().quit()
