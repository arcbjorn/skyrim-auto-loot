Scriptname AutoLoot extends Quest

bool Property Enabled Auto
int Property MinValue = 10 Auto
float Property MaxWeight = 5.0 Auto

Event OnInit()
    RegisterForSingleUpdate(1.0)
EndEvent

Event OnUpdate()
    if Enabled
        AutoLootNearby()
    endif
    RegisterForSingleUpdate(1.0)
EndEvent

Function AutoLootNearby()
    ObjectReference[] nearbyContainers = Game.FindRandomReferencesOfType(ObjectTypeContainer, PlayerRef, 500.0)
    
    int i = 0
    while i < nearbyContainers.Length
        LootContainer(nearbyContainers[i])
        i += 1
    endWhile
EndFunction

Function LootContainer(ObjectReference akContainer)
    Form[] items = akContainer.GetContainerForms()
    
    int i = 0
    while i < items.Length
        if ShouldLoot(items[i])
            akContainer.RemoveItem(items[i], 1, true, PlayerRef)
        endif
        i += 1
    endWhile
EndFunction

bool Function ShouldLoot(Form akItem)
    if akItem.GetGoldValue() < MinValue
        return false
    endif
    
    if akItem.GetWeight() > MaxWeight
        return false
    endif
    
    return true
EndFunction
