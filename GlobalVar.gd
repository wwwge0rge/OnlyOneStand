extends Node



var PlayerBaseDamage:int=75
var PlayerMaxHealth:int=250
var PlayerCurrentHealth:int=PlayerMaxHealth
var PlayerCritDamage:float=1.5
var PlayerCritRate:float=0.05


func calculate_damage(base_damage: int, PlayerCritRate: float, PlayerCritDamage: float) -> float:
	var is_crit := randf() < PlayerCritRate
	if is_crit:
		return int(base_damage * (PlayerCritDamage))
	return base_damage

var PlayerFinalDamage=calculate_damage(PlayerBaseDamage,PlayerCritRate,PlayerCritDamage)

func get_final_damage() -> int:
	return int(calculate_damage(PlayerBaseDamage,PlayerCritRate,PlayerCritDamage))

func reset_run():
	PlayerBaseDamage = 75
	PlayerMaxHealth = 250
	PlayerCurrentHealth = PlayerMaxHealth
	PlayerCritDamage = 1.5
	PlayerCritRate = 0.05

	PlayerFinalDamage = calculate_damage(
		PlayerBaseDamage,
		PlayerCritRate,
		PlayerCritDamage
	)
