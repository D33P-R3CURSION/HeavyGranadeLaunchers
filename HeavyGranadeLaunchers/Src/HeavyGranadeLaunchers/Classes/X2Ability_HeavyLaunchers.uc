class X2Ability_HeavyLaunchers extends X2Ability;

static function array<X2DataTemplate> CreateTemplates()
{
	local array<X2DataTemplate> Templates;

	Templates.AddItem(CreateDamageBonus('HeavyLauncherCVDamageBonus', class'X2Item_HeavyGrenadeLaunchers'.default.HEAVY_CV_DAMAGE_BONUS));
	Templates.AddItem(CreateDamageBonus('HeavyLauncherMGDamageBonus', class'X2Item_HeavyGrenadeLaunchers'.default.HEAVY_MG_DAMAGE_BONUS));
	return Templates;
}

static function X2AbilityTemplate CreateDamageBonus(name TemplateName, int BonusDamage)
{
	local X2AbilityTemplate Template;
	local X2Effect_BonusWeaponDamage DamageBonus;

	`CREATE_X2ABILITY_TEMPLATE(Template, TemplateName);
	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_grenade_frag";
	Template.AbilitySourceName = 'eAbilitySource_Item';
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_NeverShow;
	Template.Hostility = eHostility_Neutral;
	Template.AbilityToHitCalc = default.DeadEye;
	Template.AbilityTargetStyle = default.SelfTarget;
	Template.AbilityTriggers.AddItem(default.UnitPostBeginPlayTrigger);

	DamageBonus = new class'X2Effect_BonusWeaponDamage';
	DamageBonus.EffectName = TemplateName;
	DamageBonus.BonusDmg = BonusDamage;
	DamageBonus.BuildPersistentEffect(1, true, true, true);
	Template.AddTargetEffect(DamageBonus);
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	return Template;
}
