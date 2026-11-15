--!strict
-- Validates untrusted RemoteEvent arguments on the server.
-- Rule: the client sends intent only; the server decides outcomes.

local Validator = {}

function Validator.isFiniteNumber(value: unknown): boolean
	return type(value) == "number" and value == value and math.abs(value) ~= math.huge
end

function Validator.isInteger(value: unknown, minValue: number, maxValue: number): boolean
	if not Validator.isFiniteNumber(value) then
		return false
	end
	local number = value :: number
	return number == math.floor(number) and number >= minValue and number <= maxValue
end

function Validator.isKnownId(value: unknown, catalog: { [string]: unknown }): boolean
	return type(value) == "string" and catalog[value] ~= nil
end

return table.freeze(Validator)
