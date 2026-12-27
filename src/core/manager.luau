const Types = require("@s/types")
const State = require("@s/state")
const Context = State.Context

export type Task = {
	read Name: string,
	read SkipConditions: { Types.TaskSkipCondition? }?,
	read Priority: number,
	read FN: (Types.Context, ...any) -> boolean | string,
}

const Queue: { Task } = {}
const Fallback: { Task } = {}
const EnabledTasks: { [string]: boolean? } = {}

const Priorities: { [string]: number? } = {}
local last_priority = 0

const function find_priority_index(list: { Task }, target_prio: number, high: number, inclusive: boolean): number
	local low = 1

	while low <= high do
		const mid = math.floor((low + high) / 2)
		const mid_prio = list[mid].Priority

		if mid_prio < target_prio or (inclusive and mid_prio == target_prio) then
			low = mid + 1
		else
			high = mid - 1
		end
	end

	return low
end

const function remove_from(list: { Task }, name: string): boolean
	local removed = false

	for index = #list, 1, -1 do
		if list[index].Name == name then
			table.remove(list, index)
			removed = true
		end
	end

	return removed
end

const function find_in(list: { Task }, name: string): Task?
	for _, entry in list do
		if entry.Name == name then
			return entry
		end
	end

	return nil
end

const function Get(name: string): Task?
	return find_in(Queue, name) or find_in(Fallback, name)
end

const function Remove(name: string, fallback: boolean?): boolean
	const first = if fallback then Fallback else Queue
	const second = if fallback then Queue else Fallback
	local removed = remove_from(first, name)

	if remove_from(second, name) then
		removed = true
	end

	Priorities[name] = nil
	return removed
end

const function Add(
	name: string,
	fn: (Types.Context, ...any) -> boolean | string,
	fallback: boolean?,
	skip_conditions: { Types.TaskSkipCondition? }?,
	priority: number?
): Task
	if name == "" then
		error("Task name cannot be empty", 2)
	end
	if type(fn) ~= "function" then
		error("Task callback must be a function", 2)
	end
	if priority and (priority ~= priority or priority == math.huge or priority == -math.huge) then
		error("Task priority must be finite", 2)
	end

	Remove(name)

	const target_queue = if fallback then Fallback else Queue
	const next_prio = priority or (last_priority + 2)
	last_priority = math.max(last_priority, next_prio)
	Priorities[name] = next_prio

	const entry: Task = {
		Name = name,
		SkipConditions = skip_conditions,
		Priority = next_prio,
		FN = fn,
	}

	const count = #target_queue
	if count == 0 or target_queue[count].Priority <= next_prio then
		target_queue[count + 1] = entry
	else
		const index = find_priority_index(target_queue, next_prio, count - 1, true)
		table.insert(target_queue, index, entry)
	end

	return entry
end

const function Cancel(name: string, bool: boolean?, task: Task?, cancel_key: Types.TaskCancelKey, set_value: boolean?)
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

const function CancelTask1(name: string)
	const t1 = State.Task1
	const prio = Priorities[name]

	if t1 and prio and prio < t1.Priority then
		Context.Cancelled = true
	end
end

const function CancelTask2(name: string)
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
	Get = Get,
	Cancel = Cancel,
	CancelTask1 = CancelTask1,
	CancelTask2 = CancelTask2,
}
