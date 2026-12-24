class X2Condition_NoMortarThrow extends X2Condition;

event name CallMeetsCondition(XComGameState_BaseObject kTarget)
{
	local XComGameState_Unit UnitState;
	local XComGameState_Item SecondaryWeapon;
	local XComGameState_Item UtilityItem;
	local array<XComGameState_Item> UtilityItems;
	local name WeaponName;

	UnitState = XComGameState_Unit(kTarget);
	if (UnitState == none)
		return 'AA_NotAUnit';

	SecondaryWeapon = UnitState.GetItemInSlot(eInvSlot_SecondaryWeapon);
	UtilityItems = UnitState.GetAllItemsInSlot(eInvSlot_Utility);
	foreach UtilityItems(UtilityItem)
	{
		if (UtilityItem.GetMyTemplateName() == 'MortarShells')
			return 'AA_WeaponIncompatible';
	}

	if (SecondaryWeapon == none)
		return 'AA_Success';

	WeaponName = SecondaryWeapon.GetMyTemplateName();
	if (WeaponName == 'Mortar_CV' || WeaponName == 'Mortar_MG')
		return 'AA_WeaponIncompatible';

	return 'AA_Success';
}
