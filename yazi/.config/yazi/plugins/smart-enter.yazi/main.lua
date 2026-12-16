--- @sync entry
-- lf's `l`: enter the hovered directory, open anything else.
return {
	entry = function()
		local h = cx.active.current.hovered
		ya.emit(h and h.cha.is_dir and "enter" or "open", {})
	end,
}
