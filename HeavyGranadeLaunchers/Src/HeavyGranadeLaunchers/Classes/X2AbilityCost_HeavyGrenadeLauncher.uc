class X2AbilityCost_HeavyGrenadeLauncher extends X2AbilityCost_ActionPoints;

static function bool IsHeavyGrenadeLauncher(XComGameState_Ability AbilityState)
{
	local XComGameState_Item WeaponState;
	local name WeaponName;

	WeaponState = AbilityState.GetSourceWeapon();
	if (WeaponState == none)
		return false;

	WeaponName = WeaponState.GetMyTemplateName();
	return WeaponName == 'HeavyGrenadeLauncher_CV' || WeaponName == 'HeavyGrenadeLauncher_MG';
}

simulated function int GetPointCost(XComGameState_Ability AbilityState, XComGameState_Unit AbilityOwner)
{
	if (IsHeavyGrenadeLauncher(AbilityState))
		return 2;

	return super.GetPointCost(AbilityState, AbilityOwner);
}

simulated function bool ConsumeAllPoints(XComGameState_Ability AbilityState, XComGameState_Unit AbilityOwner)
{
	if (IsHeavyGrenadeLauncher(AbilityState))
		return true;

	return super.ConsumeAllPoints(AbilityState, AbilityOwner);
}
