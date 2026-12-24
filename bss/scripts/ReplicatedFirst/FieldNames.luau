-- Decompiled with Potassium's decompiler.

local v1 = {
    Array = { "Sunflower Field", "Dandelion Field", "Mushroom Field", "Blue Flower Field", "Clover Field", "Strawberry Field", "Spider Field", "Bamboo Field", "Pineapple Patch", "Stump Field", "Cactus Field", "Pumpkin Patch", "Pine Tree Forest", "Rose Field", "Mountain Top Field", "Ant Field", "Pepper Patch", "Coconut Field", "Hub Field" }
};
v1.List = v1.Array;
v1.Map = {};

for _, v in ipairs(v1.Array) do
    v1.Map[v] = true;
end;

return v1;