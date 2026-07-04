extends Node

class_name EconomyManager

var gold: int = 200
var base_gold_per_wave: int = 50
var interest_rate: float = 0.1
var max_interest: int = 50
var streak: int = 0
var max_streak: int = 5

signal gold_changed(new_gold: int)
signal streak_changed(new_streak: int)

func _ready():
	gold = 200
	emit_signal("gold_changed", gold)

func add_gold(amount: int):
	gold += amount
	emit_signal("gold_changed", gold)

func spend_gold(amount: int) -> bool:
	if gold >= amount:
		gold -= amount
		emit_signal("gold_changed", gold)
		return true
	return false

func reset_economy():
	gold = 200
	streak = 0
	emit_signal("gold_changed", gold)
	emit_signal("streak_changed", streak)

func calculate_wave_reward(wave_number: int) -> int:
	var base_reward = base_gold_per_wave + wave_number * 5
	var streak_bonus = streak * 10
	
	if streak >= max_streak:
		streak_bonus += 20
	
	return base_reward + streak_bonus

func calculate_interest() -> int:
	var interest = int(gold * interest_rate)
	return min(interest, max_interest)

func add_interest():
	var interest = calculate_interest()
	if interest > 0:
		add_gold(interest)

func add_kill_reward(base_reward: int) -> int:
	var reward = base_reward + int(base_reward * streak * 0.1)
	add_gold(reward)
	return reward

func increment_streak():
	streak += 1
	if streak > max_streak:
		streak = max_streak
	emit_signal("streak_changed", streak)

func reset_streak():
	streak = 0
	emit_signal("streak_changed", streak)

func can_afford(amount: int) -> bool:
	return gold >= amount

func get_gold() -> int:
	return gold

func get_streak() -> int:
	return streak
