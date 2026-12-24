class X2Ability_Mortar extends X2Ability config(Mortar);

var config WeaponDamageValue MORTAR_CV_DAMAGE;
var config float MORTAR_CV_RADIUS;
var config int MORTAR_CV_RANGE;
var config int MORTAR_CV_ENVIRONMENT_DAMAGE;

var config WeaponDamageValue MORTAR_MG_DAMAGE;
var config float MORTAR_MG_RADIUS;
var config int MORTAR_MG_RANGE;
var config int MORTAR_MG_ENVIRONMENT_DAMAGE;

static function array<X2DataTemplate> CreateTemplates()
{
	local array<X2DataTemplate> Templates;

	Templates.AddItem(CreateFireMortar('Fire_Mortar_CV', default.MORTAR_CV_DAMAGE, default.MORTAR_CV_RADIUS, default.MORTAR_CV_RANGE, default.MORTAR_CV_ENVIRONMENT_DAMAGE));
	Templates.AddItem(CreateFireMortar('Fire_Mortar_MG', default.MORTAR_MG_DAMAGE, default.MORTAR_MG_RADIUS, default.MORTAR_MG_RANGE, default.MORTAR_MG_ENVIRONMENT_DAMAGE));
	Templates.AddItem(CreateMortarReload());
	Templates.AddItem(CreateMortarMobilityPenalty());

	return Templates;
}

static function X2AbilityTemplate CreateMortarMobilityPenalty()
{
	local X2AbilityTemplate Template;
	local X2Effect_PersistentStatChange MobilityPenalty;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'MortarMobilityPenalty');
	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_grenade_frag";
	Template.AbilitySourceName = 'eAbilitySource_Item';
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_NeverShow;
	Template.Hostility = eHostility_Neutral;
	Template.AbilityToHitCalc = default.DeadEye;
	Template.AbilityTargetStyle = default.SelfTarget;
	Template.AbilityTriggers.AddItem(default.UnitPostBeginPlayTrigger);

	MobilityPenalty = new class'X2Effect_PersistentStatChange';
	MobilityPenalty.EffectName = 'MortarMobilityPenaltyEffect';
	MobilityPenalty.AddPersistentStatChange(eStat_Mobility, -2.0);
	MobilityPenalty.BuildPersistentEffect(1, true, true, true);
	Template.AddTargetEffect(MobilityPenalty);
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	return Template;
}

static function X2AbilityTemplate CreateFireMortar(name TemplateName, WeaponDamageValue DamageValue, float Radius, int Range, int EnvironmentDamage)
{
	local X2AbilityTemplate Template;
	local X2AbilityCost_ActionPoints ActionPointCost;
	local X2AbilityCost_Charges ChargeCost;
	local X2AbilityCharges Charges;
	local X2AbilityTarget_Cursor CursorTarget;
	local X2AbilityMultiTarget_Radius RadiusTarget;
	local X2AbilityToHitCalc_StandardAim StandardAim;
	local X2Effect_ApplyWeaponDamage DamageEffect;

	`CREATE_X2ABILITY_TEMPLATE(Template, TemplateName);

	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_grenade_frag";
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.STANDARD_GRENADE_PRIORITY;
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	Template.AbilitySourceName = 'eAbilitySource_Item';
	Template.Hostility = eHostility_Offensive;
	Template.bUsesFiringCamera = true;
	Template.ActivationSpeech = 'ThrowGrenade';
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = 2;
	ActionPointCost.bConsumeAllPoints = true;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Charges = new class'X2AbilityCharges';
	Charges.InitialCharges = 1;
	Template.AbilityCharges = Charges;
	ChargeCost = new class'X2AbilityCost_Charges';
	ChargeCost.NumCharges = 1;
	Template.AbilityCosts.AddItem(ChargeCost);

	StandardAim = new class'X2AbilityToHitCalc_StandardAim';
	StandardAim.bAllowCrit = false;
	StandardAim.bIndirectFire = true;
	Template.AbilityToHitCalc = StandardAim;

	CursorTarget = new class'X2AbilityTarget_Cursor';
	CursorTarget.FixedAbilityRange = Range;
	Template.AbilityTargetStyle = CursorTarget;
	Template.TargetingMethod = class'X2TargetingMethod_Grenade';

	RadiusTarget = new class'X2AbilityMultiTarget_Radius';
	RadiusTarget.fTargetRadius = Radius;
	Template.AbilityMultiTargetStyle = RadiusTarget;

	DamageEffect = new class'X2Effect_ApplyWeaponDamage';
	DamageEffect.bExplosiveDamage = true;
	DamageEffect.bIgnoreBaseDamage = true;
	DamageEffect.EffectDamageValue = DamageValue;
	DamageEffect.EnvironmentalDamageAmount = EnvironmentDamage;
	Template.AddMultiTargetEffect(DamageEffect);

	Template.DamagePreviewFn = class'X2Ability_Grenades'.static.GrenadeDamagePreview;
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	Template.BuildInterruptGameStateFn = TypicalAbility_BuildInterruptGameState;
	Template.SuperConcealmentLoss = class'X2AbilityTemplateManager'.default.SuperConcealmentStandardShotLoss;
	Template.ChosenActivationIncreasePerUse = class'X2AbilityTemplateManager'.default.StandardShotChosenActivationIncreasePerUse;
	Template.LostSpawnIncreasePerUse = class'X2AbilityTemplateManager'.default.GrenadeLostSpawnIncreasePerUse;

	return Template;
}

static function X2AbilityTemplate CreateMortarReload()
{
	local X2AbilityTemplate Template;
	local X2AbilityCost_ActionPoints ActionPointCost;
	local X2AbilityCost_Ammo AmmoCost;
	local array<name> SkipExclusions;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'MortarReload');

	Template.IconImage = "img:///Underbarrel.UI.Reload_UBS";
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.STANDARD_PISTOL_SHOT_PRIORITY + 1;
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_HideSpecificErrors;
	Template.HideErrors.AddItem('AA_CannotAfford_AmmoCost');
	Template.bUseAmmoAsChargesForHUD = true;
	Template.AbilitySourceName = 'eAbilitySource_Item';
	Template.Hostility = eHostility_Neutral;
	Template.ActivationSpeech = 'Reloading';
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);
	Template.AbilityTargetStyle = default.SelfTarget;
	Template.AbilityToHitCalc = default.DeadEye;

	AmmoCost = new class'X2AbilityCost_Ammo';
	AmmoCost.iAmmo = 1;
	Template.AbilityCosts.AddItem(AmmoCost);

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = 2;
	ActionPointCost.bConsumeAllPoints = true;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Template.AddTargetEffect(new class'X2Effect_ReloadMortar');
	Template.AbilityShooterConditions.AddItem(new class'X2Condition_MortarReload');
	SkipExclusions.AddItem(class'X2AbilityTemplateManager'.default.DisorientedName);
	Template.AddShooterEffectExclusions(SkipExclusions);
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;

	return Template;
}
