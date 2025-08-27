# Define abstract type 
abstract type AbstractType end 

# Implement concrete Pokemon types  
struct Normal <: AbstractType end 
struct Fire <: AbstractType end 
struct Water <: AbstractType end 
struct Electric <: AbstractType end 
struct Grass <: AbstractType end 
struct Ice <: AbstractType end 
struct Fighting <: AbstractType end 
struct Poison <: AbstractType end 
struct Ground <: AbstractType end  

# Define constants 
#const "no effect" == 0 -- black 
#const "not very effective" == 0.5 -- red 
#const "normally effective" == 1  -- white  
#const "super effective" == 2  -- green 
const w, r, g, b = 1, 0.5, 2, 0 


# Function returning effectiveness of attack: 
eff(atk::AbstractType, def::AbstractType) = w
eff(atk::T, def::T) where T<:AbstractType = r  

#Exceptions to sametype = r 
eff(atk::Fighting, def::Fighting) = w 
eff(atk::Ground, def::Ground) = w  


# Function returning effectiveness of attack: Different types  
 #Exceptions attack 
eff(atk::Fire, def::Ice) = g 
eff(atk::Fire, def::Water) = r
eff(atk::Fire, def::Grass) = g 

eff(atk::Water, def::Fire) = g 
eff(atk::Water, def::Grass) = r 
eff(atk::Water, def::Ground) = g 

eff(atk::Electric, def::Ground) = b 
eff(atk::Electric, def::Water) = g 
eff(atk::Electric, def::Grass) = r  

eff(atk::Grass, def::Fire) = r 
eff(atk::Grass, def::Water) = g 
eff(atk::Grass, def::Poison) = r 
eff(atk::Grass, def::Ground) =  g 

eff(atk::Ice, def::Water) = r 
eff(atk::Ice, def::Grass) = g 
eff(atk::Ice, def::Ground) = g  

eff(atk::Fighting, def::Normal) = g 
eff(atk::Fighting, def::Grass) = w 
eff(atk::Fighting, def::Ice) = g 
eff(atk::Fighting, def::Poison) = r 

eff(atk::Poison, def::Grass) = g  
eff(atk::Poison, def::Ground) = r 

eff(atk::Ground, def::Fire) = g 
eff(atk::Ground, def::Poison) = g 
eff(atk::Ground, def::Grass) = r 
 
#Exceptions defense 
eff(atk::Fire, def::Water) = g 
eff(atk::Ground, def::Electric) = g 
eff(atk::Fire, def::Ice) = g 

#attack usually not very effective 
eff(atk::AbstractType, def::Fire) = r 


# Function converting effectiveness to string 
function eff_string(result) 
    if result == w 
        return "normally effective"
    elseif result == r  
        return "not very effective"
    elseif result == g 
        return "super-effective"
    elseif result == b 
        return "not effective" 
    else 
        return "Sorry, I didn't recognise that. Try again" 
    end
end  

# Function to attack 
function attack(atk, def) 
    effectiveness = eff(atk, def)
    result = eff_string(effectiveness)  
    return ("$(typeof(atk)) attacked $(typeof(def)) and it was $result.")
end 
 

# Tests 
#attack(Normal(), Normal())
#attack(Normal(), Fire()) 
#attack(Fighting(), Normal()) 
#attack(Water(), Fighting())
#attack(Ice(), Normal())
#attack(Ice(), Fighting()) 
#attack(Grass(), Grass()) 
#attack (Electric(), Ground()) 
#attack(Poison(), Ground()) 
#attack(Ground(), Poison())