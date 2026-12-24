class X2Condition_NoMortarShellLaunch extends X2Condition;

event name CallMeetsCondition(XComGameState_BaseObject kTarget)
{
	local XComGameState_Unit UnitState;
	local XComGameState_Item UtilityItem;
	local array<XComGameState_Item> UtilityItems;

	UnitState = XComGameState_Unit(kTarget);
	if (UnitState == none)
		return 'AA_NotAUnit';

	UtilityItems = UnitState.GetAllItemsInSlot(eInvSlot_Utility);
	foreach UtilityItems(UtilityItem)
	{
		if (UtilityItem.GetMyTemplateName() == 'MortarShells')
			return 'AA_WeaponIncompatible';
	}

	return 'AA_Success';
}
