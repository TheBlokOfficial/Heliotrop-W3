/***********************************************************************/
/** 	Heliotrop / Alchemy - owned consumable = known recipe
/***********************************************************************/

// The mod never refills consumables, so a consumable without a known recipe would be one-shot.
// Rule: an owned consumable always has a recipe. A missing recipe is added silently
// (idempotent; nothing is stored by the mod). Sources: quest rewards, loot, shops, starting
// kits including the HoS / B&W standalone starts (SingletonItemRefillAmmo, first call), and every
// save load (ApplyPatchFixes).
// The witcher is always passed in: these paths run while the player entity is being set up,
// when thePlayer / GetWitcherPlayer() are still unset.

// Teaches the recipe of every listed consumable that has no known recipe.
function HT_LearnRecipesOfConsumables(witcher : W3PlayerWitcher, owned : array<name>)
{
	var dm : CDefinitionsManagerAccessor;
	var main : SCustomNode;
	var recipeNames, cookedNames, known : array<name>;
	var recipeName, cookedName : name;
	var i : int;

	if(owned.Size() == 0 || !witcher)
		return;

	// Pair every recipe with the item it cooks (as W3AlchemyManager.LoadRecipesCustomXMLData does).
	dm = theGame.GetDefinitionsManager();
	main = dm.GetCustomDefinition('alchemy_recipes');
	for(i=0; i<main.subNodes.Size(); i+=1)
	{
		if(dm.GetCustomNodeAttributeValueName(main.subNodes[i], 'name_name', recipeName) && IsNameValid(recipeName)
			&& dm.GetCustomNodeAttributeValueName(main.subNodes[i], 'cookedItem_name', cookedName))
		{
			recipeNames.PushBack(recipeName);
			cookedNames.PushBack(cookedName);
		}
	}

	// An item whose recipe is already known is left alone.
	known = witcher.GetAlchemyRecipes();
	for(i=0; i<recipeNames.Size(); i+=1)
	{
		if(known.Contains(recipeNames[i]))
			owned.Remove(cookedNames[i]);
	}

	for(i=0; i<recipeNames.Size(); i+=1)
	{
		if(owned.Contains(cookedNames[i]))
		{
			witcher.AddAlchemyRecipe(recipeNames[i], true, true);
			owned.Remove(cookedNames[i]);
		}
	}
}

// One item, by name.
function HT_LearnRecipeOfConsumable(witcher : W3PlayerWitcher, itemName : name)
{
	var owned : array<name>;

	if(!HT_IsConsumableItemName(itemName))
		return;

	owned.PushBack(itemName);
	HT_LearnRecipesOfConsumables(witcher, owned);
}

// The witcher's whole inventory.
function HT_LearnRecipesOfOwnedConsumables(witcher : W3PlayerWitcher)
{
	var items : array<SItemUniqueId>;
	var owned : array<name>;
	var itemName : name;
	var i : int;

	if(!witcher || !witcher.inv)
		return;

	witcher.inv.GetAllItems(items);
	for(i=0; i<items.Size(); i+=1)
	{
		itemName = witcher.inv.GetItemName(items[i]);
		if(HT_IsConsumableItemName(itemName) && !owned.Contains(itemName))
			owned.PushBack(itemName);
	}

	HT_LearnRecipesOfConsumables(witcher, owned);
}

// Every save load: repairs saves made before the mod or before this rule.
@wrapMethod(W3PlayerWitcher)
function ApplyPatchFixes()
{
	wrappedMethod();
	HT_LearnRecipesOfOwnedConsumables(this);
}
