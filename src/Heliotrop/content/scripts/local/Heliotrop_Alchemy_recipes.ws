/***********************************************************************/
/** 	Heliotrop / Alchemy - recipes (first brew vs. copies)
/***********************************************************************/

// The first brew of a consumable uses the full recipe. Once the player owns
// the item (also with no doses left) or a higher level of it, it is brewed
// from the shorter copy recipe.
// Both come from the recipe table (Heliotrop_Alchemy_recipes_table.ws, generated
// from tools\recipes\recipes_table.json). Recipes missing from the table stay vanilla.

function HT_IsCopyRecipe(cookedItemName : name) : bool
{
	var items : array<SItemUniqueId>;
	var itemName, family, ownedName : string;
	var level, i : int;

	if(!thePlayer || !thePlayer.inv || !HT_IsConsumableItemName(cookedItemName))
		return false;

	if(thePlayer.inv.GetItemQuantityByName(cookedItemName) > 0)
		return true;

	// A higher level of the same potion or bomb unlocks the lower ones: the upgrade consumes
	// the lower item, and the standalone starts hand out level 2 with the level 1 recipe.
	// Decoctions ("Mutagen N") have no levels.
	if(theGame.GetDefinitionsManager().ItemHasTag(cookedItemName, 'Mutagen'))
		return false;

	itemName = NameToString(cookedItemName);
	family = StrBeforeLast(itemName, " ");
	level = StringToInt(StrAfterLast(itemName, " "), 0);
	if(level < 1)
		return false;

	// Names cannot be built from strings in scripts, so compare the owned item names
	// (as W3AlchemyManager.CanCookRecipe does).
	thePlayer.inv.GetAllItems(items);
	for(i=0; i<items.Size(); i+=1)
	{
		ownedName = NameToString(thePlayer.inv.GetItemName(items[i]));
		if(StrBeforeLast(ownedName, " ") == family && StringToInt(StrAfterLast(ownedName, " "), 0) > level)
			return true;
	}

	return false;
}

// Ingredients the player has to pay for this recipe right now.
function HT_GetRecipeIngredients(recipe : SAlchemyRecipe) : array<SItemParts>
{
	var ingredients : array<SItemParts>;

	if(HT_GetTableIngredients(recipe.recipeName, HT_IsCopyRecipe(recipe.cookedItemName), ingredients))
		return ingredients;

	return recipe.requiredIngredients;
}

// Recipe tooltip in the inventory and the pinned recipe read the XML directly.
@wrapMethod
function getAlchemyRecipeFromName(recipeName : name) : SAlchemyRecipe
{
	var rec : SAlchemyRecipe;

	rec = wrappedMethod(recipeName);
	rec.requiredIngredients = HT_GetRecipeIngredients(rec);

	return rec;
}
