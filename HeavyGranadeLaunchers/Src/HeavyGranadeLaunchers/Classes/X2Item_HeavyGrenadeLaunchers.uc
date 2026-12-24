class X2Item_HeavyGrenadeLaunchers extends X2Item;

static function array<X2DataTemplate> CreateTemplates()
{
	local array<X2DataTemplate> Templates;

	Templates.AddItem(CreateHeavyGrenadeLauncherCV());
	Templates.AddItem(CreateHeavyGrenadeLauncherMG());
	Templates.AddItem(CreateMortarCV());
	Templates.AddItem(CreateMortarMG());
	Templates.AddItem(CreateMortarShells());

	return Templates;
}

static function X2GrenadeLauncherTemplate CreateHeavyGrenadeLauncherCV()
{
	local X2GrenadeLauncherTemplate Template;

	`CREATE_X2TEMPLATE(class'X2GrenadeLauncherTemplate', Template, 'HeavyGrenadeLauncher_CV');

	Template.strImage = "img:///UILibrary_Common.ConvSecondaryWeapons.ConvGrenade";
	Template.EquipSound = "Secondary_Weapon_Equip_Conventional";
	Template.iSoundRange = 30;
	Template.iEnvironmentDamage = 10;
	Template.TradingPostValue = 10;
	Template.iClipSize = 1;
	Template.Tier = 0;
	Template.InventorySlot = eInvSlot_SecondaryWeapon;
	Template.StowedLocation = eSlot_LeftBack;
	Template.Abilities.AddItem('LaunchGrenade');
	Template.IncreaseGrenadeRange = 10; // Twice the conventional launcher bonus.
	Template.IncreaseGrenadeRadius = 1;
	Template.GameArchetype = "WP_GrenadeLauncher_CV.WP_GrenadeLauncher_CV";
	Template.StartingItem = true;
	Template.CanBeBuilt = false;
	Template.bInfiniteItem = true;
	Template.SetUIStatMarkup(class'XLocalizedData'.default.GrenadeRangeBonusLabel, , 8);

	return Template;
}

static function X2GrenadeLauncherTemplate CreateHeavyGrenadeLauncherMG()
{
	local X2GrenadeLauncherTemplate Template;

	`CREATE_X2TEMPLATE(class'X2GrenadeLauncherTemplate', Template, 'HeavyGrenadeLauncher_MG');

	Template.strImage = "img:///UILibrary_Common.MagSecondaryWeapons.MagLauncher";
	Template.EquipSound = "Secondary_Weapon_Equip_Magnetic";
	Template.iSoundRange = 30;
	Template.iEnvironmentDamage = 20;
	Template.TradingPostValue = 14;
	Template.iClipSize = 1;
	Template.Tier = 2;
	Template.InventorySlot = eInvSlot_SecondaryWeapon;
	Template.StowedLocation = eSlot_LeftBack;
	Template.Abilities.AddItem('LaunchGrenade');
	Template.IncreaseGrenadeRange = 14; // Twice the magnetic launcher bonus.
	Template.IncreaseGrenadeRadius = 2;
	Template.GameArchetype = "WP_GrenadeLauncher_MG.WP_GrenadeLauncher_MG";
	Template.BaseItem = 'HeavyGrenadeLauncher_CV';
	Template.CreatorTemplateName = 'GrenadeLauncher_MG_Schematic';
	Template.StartingItem = false;
	Template.CanBeBuilt = false;
	Template.bInfiniteItem = true;
	Template.SetUIStatMarkup(class'XLocalizedData'.default.GrenadeRangeBonusLabel, , 12);

	return Template;
}

static function X2GrenadeLauncherTemplate CreateMortarCV()
{
	local X2GrenadeLauncherTemplate Template;

	`CREATE_X2TEMPLATE(class'X2GrenadeLauncherTemplate', Template, 'Mortar_CV');

	Template.strImage = "img:///UILibrary_Common.ConvSecondaryWeapons.ConvGrenade";
	Template.EquipSound = "Secondary_Weapon_Equip_Conventional";
	Template.iSoundRange = 30;
	Template.iEnvironmentDamage = 10;
	Template.TradingPostValue = 10;
	Template.iClipSize = 1;
	Template.Tier = 0;
	Template.InventorySlot = eInvSlot_SecondaryWeapon;
	Template.StowedLocation = eSlot_LeftBack;
	Template.Abilities.AddItem('Fire_Mortar_CV');
	Template.IncreaseGrenadeRange = 0;
	Template.IncreaseGrenadeRadius = 0;
	Template.GameArchetype = "WP_GrenadeLauncher_CV.WP_GrenadeLauncher_CV";
	Template.StartingItem = true;
	Template.CanBeBuilt = false;
	Template.bInfiniteItem = true;
	Template.SetUIStatMarkup(class'XLocalizedData'.default.RangeLabel, , class'X2Ability_Mortar'.default.MORTAR_CV_RANGE);

	return Template;
}

static function X2GrenadeLauncherTemplate CreateMortarMG()
{
	local X2GrenadeLauncherTemplate Template;

	`CREATE_X2TEMPLATE(class'X2GrenadeLauncherTemplate', Template, 'Mortar_MG');

	Template.strImage = "img:///UILibrary_Common.MagSecondaryWeapons.MagLauncher";
	Template.EquipSound = "Secondary_Weapon_Equip_Magnetic";
	Template.iSoundRange = 30;
	Template.iEnvironmentDamage = 20;
	Template.TradingPostValue = 18;
	Template.iClipSize = 1;
	Template.Tier = 2;
	Template.InventorySlot = eInvSlot_SecondaryWeapon;
	Template.StowedLocation = eSlot_LeftBack;
	Template.Abilities.AddItem('Fire_Mortar_MG');
	Template.IncreaseGrenadeRange = 0;
	Template.IncreaseGrenadeRadius = 0;
	Template.GameArchetype = "WP_GrenadeLauncher_MG.WP_GrenadeLauncher_MG";
	Template.CreatorTemplateName = 'GrenadeLauncher_MG_Schematic';
	Template.BaseItem = 'Mortar_CV';
	Template.CanBeBuilt = false;
	Template.bInfiniteItem = true;
	Template.SetUIStatMarkup(class'XLocalizedData'.default.RangeLabel, , class'X2Ability_Mortar'.default.MORTAR_MG_RANGE);

	return Template;
}

static function X2WeaponTemplate CreateMortarShells()
{
	local X2WeaponTemplate Template;

	`CREATE_X2TEMPLATE(class'X2WeaponTemplate', Template, 'MortarShells');

	Template.ItemCat = 'utility';
	Template.WeaponCat = 'mortar_shells';
	Template.InventorySlot = eInvSlot_Utility;
	Template.strImage = "img:///Underbarrel.UI.Extra_UBGL_Ammo_Conv";
	Template.EquipSound = "StrategyUI_Grenade_Equip";
	Template.iClipSize = 3;
	Template.Abilities.AddItem('MortarReload');
	Template.CanBeBuilt = true;
	Template.PointsToComplete = 0;
	Template.TradingPostValue = 0;
	Template.Tier = 0;
	Template.StartingItem = true;
	Template.bInfiniteItem = true;

	return Template;
}
