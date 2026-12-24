//---------------------------------------------------------------------------------------
//  FILE:   XComDownloadableContentInfo_HeavyGranadeLaunchers.uc                                    
//           
//	Use the X2DownloadableContentInfo class to specify unique mod behavior when the 
//  player creates a new campaign or loads a saved game.
//  
//---------------------------------------------------------------------------------------
//  Copyright (c) 2016 Firaxis Games, Inc. All rights reserved.
//---------------------------------------------------------------------------------------

class X2DownloadableContentInfo_HeavyGranadeLaunchers extends X2DownloadableContentInfo;

const MOD_VERSION = "0.10";

/// <summary>
/// This method is run if the player loads a saved game that was created prior to this DLC / Mod being installed, and allows the 
/// DLC / Mod to perform custom processing in response. This will only be called once the first time a player loads a save that was
/// create without the content installed. Subsequent saves will record that the content was installed.
/// </summary>
static event OnLoadedSavedGame()
{}

/// <summary>
/// Called when the player starts a new campaign while this DLC / Mod is installed
/// </summary>
static event InstallNewCampaign(XComGameState StartState)
{}

static event OnLoadedSavedGameToStrategy()
{
	EnsureHeavyLauncherInHQ('HeavyGrenadeLauncher_CV');
	EnsureHeavyLauncherInHQ('Mortar_CV');
	EnsureHeavyLauncherInHQ('MortarShells');
}

static function EnsureHeavyLauncherInHQ(name TemplateName)
{
	local XComGameStateHistory History;
	local XComGameState NewGameState;
	local XComGameState_HeadquartersXCom OldHQState;
	local XComGameState_HeadquartersXCom NewHQState;
	local XComGameState_Item ItemState;
	local X2ItemTemplate ItemTemplate;
	local X2ItemTemplateManager ItemManager;

	History = `XCOMHISTORY;
	ItemManager = class'X2ItemTemplateManager'.static.GetItemTemplateManager();
	ItemTemplate = ItemManager.FindItemTemplate(TemplateName);
	if (ItemTemplate == none)
		return;

	OldHQState = XComGameState_HeadquartersXCom(History.GetSingleGameStateObjectForClass(class'XComGameState_HeadquartersXCom'));
	if (OldHQState == none || OldHQState.HasItem(ItemTemplate))
		return;

	NewGameState = class'XComGameStateContext_ChangeContainer'.static.CreateChangeState("Adding Heavy Grenade Launcher");
	NewHQState = XComGameState_HeadquartersXCom(NewGameState.CreateStateObject(class'XComGameState_HeadquartersXCom', OldHQState.ObjectID));
	ItemState = ItemTemplate.CreateInstanceFromTemplate(NewGameState);
	NewGameState.AddStateObject(ItemState);
	NewHQState.AddItemToHQInventory(ItemState);
	NewGameState.AddStateObject(NewHQState);
	History.AddGameStateToHistory(NewGameState);
}

static function OnPostTemplatesCreated()
{
	local X2AbilityTemplateManager AbilityManager;
	local X2AbilityTemplate AbilityTemplate;
	local X2AbilityCost ActionCost;
	local X2AbilityCost_HeavyGrenadeLauncher HeavyCost;
	local int Index;
	local array<name> AbilityNames;

	`LOG("HeavyGranadeLaunchers: Version " $ MOD_VERSION,, 'HeavyGranadeLaunchers');

	AbilityManager = class'X2AbilityTemplateManager'.static.GetAbilityTemplateManager();
	AbilityNames.AddItem('LaunchGrenade');

	for (Index = 0; Index < AbilityNames.Length; ++Index)
	{
		AbilityTemplate = AbilityManager.FindAbilityTemplate(AbilityNames[Index]);
		if (AbilityTemplate == none)
			continue;

		foreach AbilityTemplate.AbilityCosts(ActionCost)
		{
			if (X2AbilityCost_ActionPoints(ActionCost) != none)
			{
				AbilityTemplate.AbilityCosts.RemoveItem(ActionCost);
				HeavyCost = new class'X2AbilityCost_HeavyGrenadeLauncher';
				HeavyCost.iNumPoints = X2AbilityCost_ActionPoints(ActionCost).iNumPoints;
				HeavyCost.bConsumeAllPoints = X2AbilityCost_ActionPoints(ActionCost).bConsumeAllPoints;
				HeavyCost.bFreeCost = X2AbilityCost_ActionPoints(ActionCost).bFreeCost;
				AbilityTemplate.AbilityCosts.AddItem(HeavyCost);
				break;
			}
		}
	}
}
