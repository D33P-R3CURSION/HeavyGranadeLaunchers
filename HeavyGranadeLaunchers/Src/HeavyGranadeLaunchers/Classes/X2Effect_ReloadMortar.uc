class X2Effect_ReloadMortar extends X2Effect;

simulated protected function OnEffectAdded(const out EffectAppliedData ApplyEffectParameters, XComGameState_BaseObject kNewTargetState, XComGameState NewGameState, XComGameState_Effect NewEffectState)
{
	local XComGameState_Unit UnitState;
	local XComGameState_Ability AbilityState;
	local StateObjectReference AbilityRef;
	local XComGameState_Item MortarWeapon;
	local name WeaponName;

	UnitState = XComGameState_Unit(kNewTargetState);
	if (UnitState == none)
		return;

	MortarWeapon = UnitState.GetItemInSlot(eInvSlot_SecondaryWeapon, NewGameState);
	if (MortarWeapon == none)
		return;

	WeaponName = MortarWeapon.GetMyTemplateName();
	if (WeaponName == 'Mortar_CV')
		AbilityRef = UnitState.FindAbility('Fire_Mortar_CV');
	else if (WeaponName == 'Mortar_MG')
		AbilityRef = UnitState.FindAbility('Fire_Mortar_MG');
	else
		return;

	if (AbilityRef.ObjectID > 0)
	{
		AbilityState = XComGameState_Ability(NewGameState.ModifyStateObject(class'XComGameState_Ability', AbilityRef.ObjectID));
		if (AbilityState != none)
			AbilityState.iCharges = 1;
	}
}
