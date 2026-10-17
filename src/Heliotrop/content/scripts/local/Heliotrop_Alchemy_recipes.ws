/***********************************************************************/
/** 	Heliotrop / Alchemy - recipes (first brew vs. copies)
/***********************************************************************/

// The first brew of a consumable uses the full recipe. Once the player owns
// the item (also with no doses left), it is brewed from the shorter copy recipe.
// Both come from the recipe table (Heliotrop_Alchemy_recipes_table.ws, generated
// from tools\recipes\recipes_table.json). Recipes missing from the table stay vanilla.

function HT_IsCopyRecipe(cookedItemName : name) : bool
{
	if(!thePlayer || !thePlayer.inv)
		return false;

	return HT_IsConsumableItemName(cookedItemName) && thePlayer.inv.GetItemQuantityByName(cookedItemName) > 0;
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
