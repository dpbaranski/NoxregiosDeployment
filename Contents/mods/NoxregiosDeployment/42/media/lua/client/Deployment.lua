
NoxregioDeployment = {}
NoxregioDeployment.CharacterProfession = {}

NoxregioDeployment.CharacterProfession.combatmechanic = CharacterProfession.register("NoxregioDeployment:combatmechanic")
NoxregioDeployment.CharacterProfession.combatmedic = CharacterProfession.register("NoxregioDeployment:combatmedic")
NoxregioDeployment.CharacterProfession.combatpioneer = CharacterProfession.register("NoxregioDeployment:combatpioneer")
NoxregioDeployment.CharacterProfession.combatscout = CharacterProfession.register("NoxregioDeployment:combatscout")


function initDeploymentItems(playerObj)
	if playerObj:getDescriptor():getCharacterProfession():getName()=="combatmechanic" then
		local bagcontainer = initDeploymentItemsDefault(playerObj)
		initDeploymentItemsMechanic(playerObj, bagcontainer)
	elseif playerObj:getDescriptor():getCharacterProfession():getName()=="combatmedic" then
		local bagcontainer = initDeploymentItemsDefault(playerObj)
		initDeploymentItemsMedic(playerObj, bagcontainer)
	elseif playerObj:getDescriptor():getCharacterProfession():getName()=="combatpioneer" then
		local bagcontainer = initDeploymentItemsDefault(playerObj)
		initDeploymentItemsPioneer(playerObj, bagcontainer)
	elseif playerObj:getDescriptor():getCharacterProfession():getName()=="combatscout" then
		local bagcontainer = initDeploymentItemsDefault(playerObj)
		initDeploymentItemsScout(playerObj, bagcontainer)
	end
end

function initDeploymentItemsDefault(playerObj)
	local playerInv = playerObj:getInventory()
	local bag = playerInv:AddItem("Base.Bag_ALICEpack_Army")
	local bagcontainer = bag:getItemContainer()
		bagcontainer:AddItems("Base.HuntingKnife", 1)
		bagcontainer:AddItems("Base.Pistol", 1)
		bagcontainer:AddItems("Base.9mmClip", 1)
		bagcontainer:AddItems("Base.Bullets9mmBox", 1)
		bagcontainer:AddItems("Base.AssaultRifle", 1)
		bagcontainer:AddItems("Base.556Clip", 6)
		bagcontainer:AddItems("Base.556Box", 3)
		--clothing
		bagcontainer:AddItems("Base.Hat_GasMask", 1)
		bagcontainer:AddItems("Base.Tshirt_CamoUrban", 1)
		local jacket = bagcontainer:AddItem("Base.Jacket_ArmyCamoUrban")
		if jacket == nil then --upper item not in build 41
			bagcontainer:AddItem("Base.Jacket_ArmyCamoGreen")
		end
		bagcontainer:AddItems("Base.Shorts_CamoUrbanLong", 1)
		bagcontainer:AddItems("Base.Bag_ALICE_BeltSus_Camo", 1) --Only with 42
		--tools
		bagcontainer:AddItems("Base.Handiknife", 1)
		bagcontainer:AddItems("Base.Battery", 4)
		bagcontainer:AddItems("Radio.WalkieTalkie5", 1)
		local flashlight = bagcontainer:AddItems("Base.FlashLight_AngleHead_Army", 1)
		if flashlight == nil then --upper item not in build 41
			bagcontainer:AddItems("Base.HandTorch", 1)
		end
		bagcontainer:AddItems("Base.AlcoholBandage", 2)
		--nutri
		bagcontainer:AddItems("Base.WaterBottleFull", 1)
		bagcontainer:AddItems("Base.GranolaBar", 10)
	playerObj:setClothingItem_Back(bag)

	--playerObj:setClothingItem_Feet(playerInv:AddItem("Base.Shoes_ArmyBoots"))
	--playerObj:setClothingItem_Hands(playerInv:AddItem("Base.Gloves_LeatherGlovesBlack"))
	--playerObj:setClothingItem_Legs(playerInv:AddItem("Base.Trousers_CamoUrban"))
	--playerObj:setClothingItem_Torso(playerInv:AddItem("Base.Shirt_CamoUrban"))
	playerInv:AddItem("Base.WaterBottleFull")

	local watch = playerInv:AddItem("Base.WristWatch_Left_DigitalBlack")
	playerObj:setWornItem(watch:getBodyLocation(), watch)
	local holster = playerInv:AddItem("Base.HolsterSimple")
	playerObj:setWornItem(holster:getBodyLocation(), holster)
	local vest = playerInv:AddItem("Base.Vest_BulletOliveDrab")
	if vest == nil then --upper item not in build 41
		vest = playerInv:AddItem("Base.Vest_BulletArmy") 
	end
	playerObj:setWornItem(vest:getBodyLocation(), vest)

	return bagcontainer
end

function initDeploymentItemsMechanic(playerObj, bagcontainer)
	local playerInv = playerObj:getInventory()
	--playerObj:setClothingItem_Head(playerInv:AddItem("Hat_Beret"))
	local dogtag = playerInv:AddItem("Base.Necklace_DogTag")
	dogtag:setName("Mech - " .. playerObj:getFullName())
	playerObj:setWornItem(dogtag:getBodyLocation(), dogtag)

	bagcontainer:AddItems("Base.Wrench", 1)
	bagcontainer:AddItems("Base.Jack", 1)
	bagcontainer:AddItems("Base.Screwdriver", 1)
	bagcontainer:AddItems("Base.LugWrench", 1)
	bagcontainer:AddItems("Base.Ratchet", 1)
end
function initDeploymentItemsMedic(playerObj, bagcontainer)
	local playerInv = playerObj:getInventory()
	--playerObj:setClothingItem_Head(playerInv:AddItem("Hat_BeretArmy"))
	local dogtag = playerInv:AddItem("Base.Necklace_DogTag")
	dogtag:setName("Medi - " .. playerObj:getFullName())
	playerObj:setWornItem(dogtag:getBodyLocation(), dogtag)

	bagcontainer:AddItems("Base.SutureNeedleHolder", 1)
	bagcontainer:AddItems("Base.Scissors", 1) --Maybe change with 42 to: Base.ScissorsBluntMedical
	bagcontainer:AddItems("Base.Scalpel", 1)
	bagcontainer:AddItems("Base.Tweezers", 1)
	bagcontainer:AddItems("Base.Gloves_Surgical", 2)
	bagcontainer:AddItems("Base.AlcoholBandage", 18)
	bagcontainer:AddItems("Base.AlcoholWipes", 5)
	bagcontainer:AddItems("Base.Antibiotics", 5)
	bagcontainer:AddItems("Base.Pills", 10)
	bagcontainer:AddItems("Base.Splint", 1)
end
function initDeploymentItemsPioneer(playerObj, bagcontainer)
	local playerInv = playerObj:getInventory()
	--playerObj:setClothingItem_Head(playerInv:AddItem("Hat_BonnieHat"))
	local dogtag = playerInv:AddItem("Base.Necklace_DogTag")
	dogtag:setName("Pion - " .. playerObj:getFullName())
	playerObj:setWornItem(dogtag:getBodyLocation(), dogtag)

	bagcontainer:AddItems("Base.Hammer", 1)
	bagcontainer:AddItems("Base.Saw", 1)
	bagcontainer:AddItems("Base.Sledgehammer", 1)
	bagcontainer:AddItems("Base.Shovel", 1)
end
function initDeploymentItemsScout(playerObj, bagcontainer)
	local playerInv = playerObj:getInventory()
	--playerObj:setClothingItem_Head(playerInv:AddItem("Hat_BonnieHat_CamoGreen"))
	local dogtag = playerInv:AddItem("Base.Necklace_DogTag")
	dogtag:setName("Scou - " .. playerObj:getFullName())
	playerObj:setWornItem(dogtag:getBodyLocation(), dogtag)
	
	bagcontainer:AddItems("Base.Screwdriver", 1)
	bagcontainer:AddItems("Base.VarmintRifle", 1)
	bagcontainer:AddItems("Base.223Box", 5)
	bagcontainer:AddItems("Base.x8Scope", 1)
	bagcontainer:AddItems("Base.RecoilPad", 1)
end



Events.OnNewGame.Add(initDeploymentItems)