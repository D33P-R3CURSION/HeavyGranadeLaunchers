class X2Condition_MortarReload extends X2Condition;

event name CallMeetsCondition(XComGameState_BaseObject kTarget)
{
	local XComGameState_Unit UnitState;
	local XComGameState_Item MortarWeapon;
	local XComGameState_Ability AbilityState;
	local StateObjectReference AbilityRef;
	local name WeaponName;

	UnitState = XComGameState_Unit(kTarget);
	if (UnitState == none)
		return 'AA_NotAUnit';

	MortarWeapon = UnitState.GetItemInSlot(eInvSlot_SecondaryWeapon);
	if (MortarWeapon == none)
		return 'AA_WeaponIncompatible';

	WeaponName = MortarWeapon.GetMyTemplateName();
	if (WeaponName == 'Mortar_CV')
		AbilityRef = UnitState.FindAbility('Fire_Mortar_CV');
	else if (WeaponName == 'Mortar_MG')
		AbilityRef = UnitState.FindAbility('Fire_Mortar_MG');
	else
		return 'AA_WeaponIncompatible';

	if (AbilityRef.ObjectID == 0)
		return 'AA_WeaponIncompatible';

	AbilityState = XComGameState_Ability(`XCOMHISTORY.GetGameStateForObjectID(AbilityRef.ObjectID));
	if (AbilityState != none && AbilityState.iCharges == 0)
		return 'AA_Success';

	return 'AA_WeaponIncompatible';
}
