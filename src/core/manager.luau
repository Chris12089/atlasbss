const Types = require("@s/types")
const Order = require("@s/tasks/order")

const State = require("@s/state")
const Context = State.Context

export type Task = {
	read Name: Types.TaskName,
	read SkipConditions: { Types.TaskSkipCondition? }?,
	read FN: (Types.Context, ...any) -> boolean | string,
	Priority: number,
}

const Queue: { Task } = {}
const Fallback: { Task } = {}
const EnabledTasks: { [Types.TaskName]: boolean? } = {}
const Priorities: { [Types.TaskName]: number? } = {}

const function index_priorities(names: { string }): { [string]: number? }
	const indexes: { [string]: number? } = {}
	for i, name in names do
		indexes[name] = indexes[name] or i
	end
	return indexes
end

const farm_priorities = index_priorities(Order.farm)
const main_priorities = index_priorities(Order.main)

const function find_priority_index(list: { Task }, target_prio: number, high: number, inclusive: boolean): number
	local low = 1

	while low <= high do
		const mid = bit32.rshift(low + high, 1)
		const mid_prio = list[mid].Priority

		if mid_prio < target_prio or (inclusive and mid_prio == target_prio) then
			low = mid + 1
		else
			high = mid - 1
		end
	end

	return low
end

const function Add(
	name: Types.TaskName,
	fn: (Types.Context, ...any) -> boolean | string,
	skip_conditions: { Types.TaskSkipCondition? }?
)
	const farm_priority = farm_priorities[name]
	const priority = farm_priority or assert(main_priorities[name])
	const target_queue = if farm_priority then Fallback else Queue

	Priorities[name] = priority

	const entry = {
		Name = name,
		SkipConditions = skip_conditions,
		Priority = priority,
		FN = fn,
	}

	const count = #target_queue
	if count == 0 or target_queue[count].Priority <= priority then
		target_queue[count + 1] = entry
		return
	end

	const index = find_priority_index(target_queue, priority, count - 1, true)
	table.insert(target_queue, index, entry)
end

const function Remove(name: Types.TaskName)
	-- stylua: ignore start
	const prio = Priorities[name]
	if not prio then return end
	-- stylua: ignore end

	Priorities[name] = nil
	const target_queue = if farm_priorities[name] then Fallback else Queue
	const start_index = find_priority_index(target_queue, prio, #target_queue, false)

	for i = start_index, #target_queue do
		const entry = target_queue[i]
		if entry.Priority ~= prio then
			break
		end

		if entry.Name == name then
			table.remove(target_queue, i)
			break
		end
	end
end

const function SetOrder(names: { string })
	const requested = index_priorities(names)
	const indexes: { number } = {}
	const priorities: { number } = {}
	const entries: { [string]: Task? } = {}

	for i, entry in Fallback do
		if requested[entry.Name] then
			table.insert(indexes, i)
			table.insert(priorities, entry.Priority)
			entries[entry.Name] = entry
		end
	end

	local slot = 0
	for _, name in names do
		const entry = entries[name]
		if not entry then
			continue
		end

		slot += 1
		entry.Priority = priorities[slot]
		Priorities[entry.Name] = priorities[slot]
		Fallback[indexes[slot]] = entry
	end
end

const function Cancel(
	name: Types.TaskName,
	bool: boolean?,
	task: Task?,
	cancel_key: Types.TaskCancelKey,
	set_value: boolean?
)
	if set_value then
		EnabledTasks[name] = bool or nil
	end

	if not task or Context[cancel_key] then
		return
	end

	local cancel: boolean?
	if bool then
		const prio = Priorities[name]
		cancel = if prio then prio <= task.Priority else nil
	else
		cancel = task.Name == name and Priorities[name] == task.Priority
	end

	if cancel then
		Context[cancel_key] = true
	end
end

-- This signal must survive table.clear(Context) inside nested farming loops.
const interrupts: { [Types.TaskName]: boolean? } = {}
const function yieldToBoss(nextTask: Task?): boolean
	const current = nextTask or State.Task1
	for name in interrupts do
		if not EnabledTasks[name] then
			interrupts[name] = nil
		elseif current and (Priorities[name] or math.huge) < current.Priority then
			Context.Cancelled = true
			Context.Cancelled2 = true
			return true
		end
	end
	return false
end

const function takeBoss(name: Types.TaskName)
	interrupts[name] = nil
end

const function CancelTask1(name: Types.TaskName)
	const t1 = State.Task1
	const prio = Priorities[name]
	if
		(name == "vicious" or name == "windy" or name == "mondo")
		and EnabledTasks[name]
		and (not t1 or t1.Name ~= name)
	then
		interrupts[name] = true
		yieldToBoss()
	end
	if t1 and prio and prio < t1.Priority then
		Context.Cancelled = true
	end
end

const function CancelTask2(name: Types.TaskName)
	const t2 = State.Task2
	const prio = Priorities[name]

	if t2 and prio and not Context.Avoid and prio < (Context.Priority or t2.Priority) then
		Context.Cancelled2 = true
	end
end

return {
	Queue = Queue,
	Fallback = Fallback,
	EnabledTasks = EnabledTasks,
	Priorities = Priorities,

	Add = Add,
	Remove = Remove,
	SetOrder = SetOrder,

	Cancel = Cancel,
	CancelTask1 = CancelTask1,
	YieldToBoss = yieldToBoss,
	TakeBoss = takeBoss,
	CancelTask2 = CancelTask2,
}
