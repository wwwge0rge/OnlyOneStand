extends Node


var Playerkills :int = 0
var PlayerBaseDamage:int=10
var PlayerMaxHealth:int=100
var PlayerCurrentHealth:int=PlayerMaxHealth
var PlayerCritDamage:float=1.5
var PlayerCritRate:float=0.01


func calculate_damage(base_damage: int, PlayerCritRate: float, PlayerCritDamage: float) -> float:
	var is_crit := randf() < PlayerCritRate
	if is_crit:
		return int(base_damage * (PlayerCritDamage))
	return base_damage

var PlayerFinalDamage=calculate_damage(PlayerBaseDamage,PlayerCritRate,PlayerCritDamage)

func get_final_damage() -> int:
	return int(calculate_damage(PlayerBaseDamage,PlayerCritRate,PlayerCritDamage))
