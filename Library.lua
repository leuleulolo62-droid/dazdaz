-- REASON: Dumbass customer put their library in a request and flexed his non existant security and ended up getting it leaked by himself... 😭
-- The code here is horrendous this is my 2nd library, the added on code was made to suit the old code however I should have just converted to a newer version of my code kind of an oopsie. 

-- variables
	local uis = cloneref(game:GetService("UserInputService"))
	local players = cloneref(game:GetService("Players"))
	local ws = cloneref(game:GetService("Workspace"))
	local http_service = cloneref(game:GetService("HttpService"))
	local gui_service = cloneref(game:GetService("GuiService"))
	local lighting = cloneref(game:GetService("Lighting"))
	local run = cloneref(game:GetService("RunService"))
	local stats = cloneref(game:GetService("Stats"))
	local coregui = cloneref(game:GetService("CoreGui"))
	local debris = cloneref(game:GetService("Debris"))
	local tween_service = cloneref(game:GetService("TweenService"))
	local sound_service = cloneref(game:GetService("SoundService"))
	local starter_gui = cloneref(game:GetService("StarterGui"))
	local rs = cloneref(game:GetService("ReplicatedStorage"))

	local vec2 = Vector2.new
	local vec3 = Vector3.new
	local dim2 = UDim2.new
	local dim = UDim.new 
	local rect = Rect.new
	local cfr = CFrame.new
	local empty_cfr = cfr()
	local point_object_space = empty_cfr.PointToObjectSpace
	local angle = CFrame.Angles
	local dim_offset = UDim2.fromOffset

	local color = Color3.new
	local hsv = Color3.fromHSV
	local rgb = Color3.fromRGB
	local hex = Color3.fromHex
	local rgbseq = ColorSequence.new
	local rgbkey = ColorSequenceKeypoint.new
	local numseq = NumberSequence.new
	local numkey = NumberSequenceKeypoint.new

	local camera = ws.CurrentCamera
	local lp = players.LocalPlayer 
	local mouse = lp:GetMouse() 
	local gui_offset = gui_service:GetGuiInset().Y

	local max = math.max 
	local floor = math.floor 
	local min = math.min 
	local abs = math.abs 
	local noise = math.noise
	local rad = math.rad 
	local random = math.random 
	local pow = math.pow 
	local sin = math.sin 
	local pi = math.pi 
	local tan = math.tan 
	local atan2 = math.atan2 
	local cos = math.cos 
	local round = math.round;
	local clamp = math.clamp; 
	local ceil = math.ceil; 
	local sqrt = math.sqrt;
	local acos = math.acos; 

	local insert = table.insert 
	local find = table.find 
	local remove = table.remove
	local concat = table.concat
-- 

-- library init
	local library = {
		directory = "Atlanta",
		folders = {
			"/fonts",
			"/configs",
			"/images"
		},
		flags = {},
		config_flags = {},
		visible_flags = {}, 
		guis = {},
		panels = {},
		reorderable_columns = {},
		font_labels = {},
		connections = {},
		cleanups = {},
		tasks = {},
		notifications = {},
		playerlist_data = {},
		playerlist_actions = {
			{name = "Spectate", callback = function(player_obj)
				local hum = player_obj.Character and player_obj.Character:FindFirstChildOfClass("Humanoid")
				local cam = workspace.CurrentCamera
				if not hum or not cam then return end
				if cam.CameraSubject == hum then
					-- Already spectating this player -- press Spectate again to return to yourself.
					local my_hum = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
					cam.CameraSubject = my_hum
					cam.CameraType = Enum.CameraType.Custom
				else
					cam.CameraSubject = hum
					cam.CameraType = Enum.CameraType.Track
				end
			end}
		},

		current_tab,
		current_element_open,
		dock_button_holder,
		old_config;
		notification_side = "Right",
		font, 
		keybind_list,
		binds = {}, 
		
		copied_flag; 
		is_rainbow;

		instances = {}; 
		drawings = {};

		display_orders = 0; 
	}

	local flags = library.flags
	local config_flags = library.config_flags

	local themes = {
		preset = {
			["outline"] = hex("#0A0A0A"), -- 
			["inline"] = hex("#2D2D2D"), --
			["accent"] = hex("#6078BE"), --
			["high_contrast"] = hex("#141414"),
			["low_contrast"] = hex("#1E1E1E"),
			["text"] = hex("#B4B4B4"),
			["text_outline"] = rgb(0, 0, 0),
			["glow"] = hex("#6078BE"), 
		},

		utility = {
			["outline"] = {
				["BackgroundColor3"] = {}, 	
				["Color"] = {},
				["ImageColor3"] = {},
			},
			["inline"] = {
				["BackgroundColor3"] = {}, 	
				["ImageColor3"] = {},
			},
			["accent"] = {
				["BackgroundColor3"] = {}, 	
				["TextColor3"] = {}, 
				["ImageColor3"] = {}, 
				["ScrollBarImageColor3"] = {} 
			},
			["contrast"] = {
				["Color"] = {}, 	
			},
			["text"] = {
				["TextColor3"] = {}, 	
			},
			["text_outline"] = {
				["Color"] = {}, 	
			},
			["glow"] = {
				["ImageColor3"] = {}, 	
			}, 
			["high_contrast"] = {
				["BackgroundColor3"] = {},
			},
			["low_contrast"] = {
				["BackgroundColor3"] = {},
			}
		}, 

		find = {
			["Frame"] = "BackgroundColor3", 
			["TextLabel"] = "TextColor3", 
			["UIGradient"] = "Color",
			["UIStroke"] = "Color",
			["ImageLabel"] = "ImageColor3",
			["TextButton"] = "BackgroundColor3", 
			["ScrollingFrame"] = "ScrollBarImageColor3"
		}
	}

	local keys = {
		[Enum.KeyCode.LeftShift] = "LS",
		[Enum.KeyCode.RightShift] = "RS",
		[Enum.KeyCode.LeftControl] = "LC",
		[Enum.KeyCode.RightControl] = "RC",
		[Enum.KeyCode.Insert] = "INS",
		[Enum.KeyCode.Backspace] = "BS",
		[Enum.KeyCode.Return] = "Ent",
		[Enum.KeyCode.LeftAlt] = "LA",
		[Enum.KeyCode.RightAlt] = "RA",
		[Enum.KeyCode.CapsLock] = "CAPS",
		[Enum.KeyCode.One] = "1",
		[Enum.KeyCode.Two] = "2",
		[Enum.KeyCode.Three] = "3",
		[Enum.KeyCode.Four] = "4",
		[Enum.KeyCode.Five] = "5",
		[Enum.KeyCode.Six] = "6",
		[Enum.KeyCode.Seven] = "7",
		[Enum.KeyCode.Eight] = "8",
		[Enum.KeyCode.Nine] = "9",
		[Enum.KeyCode.Zero] = "0",
		[Enum.KeyCode.KeypadOne] = "Num1",
		[Enum.KeyCode.KeypadTwo] = "Num2",
		[Enum.KeyCode.KeypadThree] = "Num3",
		[Enum.KeyCode.KeypadFour] = "Num4",
		[Enum.KeyCode.KeypadFive] = "Num5",
		[Enum.KeyCode.KeypadSix] = "Num6",
		[Enum.KeyCode.KeypadSeven] = "Num7",
		[Enum.KeyCode.KeypadEight] = "Num8",
		[Enum.KeyCode.KeypadNine] = "Num9",
		[Enum.KeyCode.KeypadZero] = "Num0",
		[Enum.KeyCode.Minus] = "-",
		[Enum.KeyCode.Equals] = "=",
		[Enum.KeyCode.Tilde] = "~",
		[Enum.KeyCode.LeftBracket] = "[",
		[Enum.KeyCode.RightBracket] = "]",
		[Enum.KeyCode.RightParenthesis] = ")",
		[Enum.KeyCode.LeftParenthesis] = "(",
		[Enum.KeyCode.Semicolon] = ",",
		[Enum.KeyCode.Quote] = "'",
		[Enum.KeyCode.BackSlash] = "\\",
		[Enum.KeyCode.Comma] = ",",
		[Enum.KeyCode.Period] = ".",
		[Enum.KeyCode.Slash] = "/",
		[Enum.KeyCode.Asterisk] = "*",
		[Enum.KeyCode.Plus] = "+",
		[Enum.KeyCode.Period] = ".",
		[Enum.KeyCode.Backquote] = "`",
		[Enum.UserInputType.MouseButton1] = "MB1",
		[Enum.UserInputType.MouseButton2] = "MB2",
		[Enum.UserInputType.MouseButton3] = "MB3",
		[Enum.KeyCode.Escape] = "ESC",
		[Enum.KeyCode.Space] = "SPC",
	}
		
	library.__index = library

	-- Filesystem APIs are executor-specific. Build folders when available,
	-- but let the UI work in environments that do not expose them.
	if type(makefolder) == "function" then
		pcall(makefolder, library.directory)
		for _, path in next, library.folders do
			pcall(makefolder, library.directory .. path)
		end
	end 

	-- Built-in Roblox font families instead of a downloaded pixel-tahoma TTF --
	-- no HTTP dependency/download risk, and gives Style a real set of choices
	-- to switch between (library:set_font, wired to a flag so it saves/loads
	-- with the rest of a config).
	library.font_presets = {
		["Gotham Medium"] = Font.fromEnum(Enum.Font.GothamMedium),
		["Gotham Bold"] = Font.fromEnum(Enum.Font.GothamBold),
		Gotham = Font.fromEnum(Enum.Font.Gotham),
		Montserrat = Font.fromEnum(Enum.Font.Montserrat),
		["Source Sans"] = Font.fromEnum(Enum.Font.SourceSans),
		Ubuntu = Font.fromEnum(Enum.Font.Ubuntu),
		Code = Font.fromEnum(Enum.Font.Code),
	}
	library.font = library.font_presets["Gotham Medium"]

	local config_holder 
-- 

-- library functions 
	-- misc functions
		function library:hoverify(hover, parent) 
			local hover_instance = library:create("Frame", {
				Parent = parent,
				BackgroundTransparency = 1,
				BorderColor3 = rgb(0, 0, 0),
				Size = dim2(1, 0, 1, 0),
				BorderSizePixel = 0,
				BackgroundColor3 = themes.preset.accent,
				ZIndex = 1;
			}) library:apply_theme(hover_instance, "accent", "BackgroundColor3") 

			library:connection(hover.MouseEnter, function()
				library:tween(hover_instance, {
					BackgroundTransparency = 0, 
				}) 
			end)
			
			library:connection(hover.MouseLeave, function()
				library:tween(hover_instance, {
					BackgroundTransparency = 1, 
				}) 
			end)

			return hover_instance;
		end 

		function library:hovering(Object)
			if type(Object) == "table" then 
				local Pass = false;

				for _,obj in Object do 
					if library:hovering(obj) then 
						Pass = true
						return Pass
					end 
				end 
			else 
				local y_cond = Object.AbsolutePosition.Y <= mouse.Y and mouse.Y <= Object.AbsolutePosition.Y + Object.AbsoluteSize.Y
				local x_cond = Object.AbsolutePosition.X <= mouse.X and mouse.X <= Object.AbsolutePosition.X + Object.AbsoluteSize.X
				
				return (y_cond and x_cond)
			end 
		end  

		function library:make_resizable(frame) 
			local Frame = Instance.new("TextButton")
			Frame.Position = dim2(1, -10, 1, -10)
			Frame.BorderColor3 = rgb(0, 0, 0)
			Frame.Size = dim2(0, 10, 0, 10)
			Frame.BorderSizePixel = 0
			Frame.BackgroundColor3 = rgb(255, 255, 255)
			Frame.Parent = frame
			Frame.BackgroundTransparency = 1 
			Frame.Text = ""

			local resizing = false 
			local start_size 
			local start 
			local og_size = frame.Size  

			library:connection(Frame.InputBegan, function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 then
					resizing = true
					start = input.Position
					start_size = frame.Size
				end
			end)

			library:connection(Frame.InputEnded, function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 then
					resizing = false
				end
			end)

			library:connection(uis.InputChanged, function(input, game_event) 
				if resizing and input.UserInputType == Enum.UserInputType.MouseMovement then
					local viewport_x = camera.ViewportSize.X
					local viewport_y = camera.ViewportSize.Y

					local current_size = dim2(
						start_size.X.Scale,
						math.clamp(
							start_size.X.Offset + (input.Position.X - start.X),
							og_size.X.Offset,
							viewport_x
						),
						start_size.Y.Scale,
						math.clamp(
							start_size.Y.Offset + (input.Position.Y - start.Y),
							og_size.Y.Offset,
							viewport_y
						)
					)
					frame.Size = current_size
				end
			end)
		end

		function library:draggify(frame)
			local dragging = false
			local start_size = frame.Position
			local start

			library:connection(frame.InputBegan, function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 then
					-- Roblox fires InputBegan on every overlapping GuiObject under
					-- the cursor, not just the topmost one -- a nested interactive
					-- child (ESP/skin preview viewport with its own drag-to-rotate,
					-- or a groupbox title with drag-to-reorder) would otherwise
					-- ALSO drag this whole panel on the same click.
					-- PlayerGui:GetGuiObjectsAtPosition() was tried here first, but
					-- it's unusable for this: it returns the HOST GAME's own (often
					-- invisible/transparent) HUD frames as the topmost hit almost
					-- everywhere on screen, so "is the topmost hit a ViewportFrame"
					-- was essentially never true. Checking our own descendants'
					-- geometry directly is self-contained and immune to that --
					-- and, unlike a flag set inside the child's own InputBegan,
					-- doesn't depend on which instance's InputBegan fires first.
					local x, y = input.Position.X, input.Position.Y
					for _, d in pairs(frame:GetDescendants()) do
						if (d:IsA("ViewportFrame") or d:GetAttribute("_dragHandle")) and d.Visible then
							local pos, size = d.AbsolutePosition, d.AbsoluteSize
							if x >= pos.X and x <= pos.X + size.X and y >= pos.Y and y <= pos.Y + size.Y then
								return
							end
						end
					end
					dragging = true
					start = input.Position
					start_size = frame.Position

					if library.current_element_open then 
						library.current_element_open.set_visible(false)
						library.current_element_open.open = false 
						library.current_element_open = nil 
					end 

					if frame.Parent:IsA("ScreenGui") and frame.Parent.DisplayOrder ~= 999999 then 
						library.display_orders += 1 -- shit code
						frame.Parent.DisplayOrder = library.display_orders
					end   
				end
			end)

			library:connection(frame.InputEnded, function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 then
					dragging = false
				end
			end)

			library:connection(uis.InputChanged, function(input, game_event) 
				if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
					local viewport_x = camera.ViewportSize.X
					local viewport_y = camera.ViewportSize.Y

					local current_position = dim2(
						0,
						clamp(
							start_size.X.Offset + (input.Position.X - start.X),
							0,
							viewport_x - frame.Size.X.Offset
						),
						0,
						clamp(
							start_size.Y.Offset + (input.Position.Y - start.Y),
							0,
							viewport_y - frame.Size.Y.Offset
						)
					)

					frame.Position = current_position
				end
			end)
		end

		function library:new_drawing(class, properties)
			local ins = Drawing.new(class)

			for _, v in next, properties do 
				ins[_] = v
			end 

			insert(library.drawings, ins)

			return ins 
		end 
		
		function library:new_item(class, properties) 
			local ins = Instance.new(class)

			for _, v in next, properties do 
				ins[_] = v
			end 

			insert(library.instances, ins)

			return ins 
		end 

		function library:convert_enum(enum)
			local enum_parts = {}
		
			for part in string.gmatch(enum, "[%w_]+") do
				insert(enum_parts, part)
			end
		
			local enum_table = Enum
			for i = 2, #enum_parts do
				local enum_item = enum_table[enum_parts[i]]
		
				enum_table = enum_item
			end
		
			return enum_table
		end

		function library:tween(obj, properties) 
			local tween = tween_service:Create(obj, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut, 0, false, 0), properties):Play()
				
			return tween
		end 

		function library:config_list_update()
			if not config_holder then return end

			local list = {}
			if type(listfiles) == "function" then
				local ok, files = pcall(listfiles, library.directory .. "/configs")
				if ok and type(files) == "table" then
					for _, file in next, files do
						local normalized = tostring(file):gsub("\\\\", "/")
						local name = normalized:match("([^/]+)%.cfg$")
						if name then list[#list + 1] = name end
					end
				end
			end
			table.sort(list, function(a, b) return string.lower(a) < string.lower(b) end)
			config_holder.refresh_options(list)
		end 

		function library:get_config()
			local Config = {}

			for _, v in flags do
				if type(v) == "table" and v.key then
					Config[_] = {active = v.active, mode = v.mode, key = tostring(v.key)}
				elseif type(v) == "table" and v["Transparency"] and v["Color"] then
					Config[_] = {Transparency = v["Transparency"], Color = v["Color"]:ToHex()}
				else
					Config[_] = v
				end
			end

			-- Dock panels are dragged/resized directly (Position/Size, not a
			-- flag), so they'd otherwise reset to their spawn spot on every
			-- load. Piggyback their layout on the same save under one key.
			local panel_layout = {}
			for name, frame in library.panels do
				if frame and frame.Parent then
					panel_layout[name] = {
						frame.Position.X.Scale, frame.Position.X.Offset,
						frame.Position.Y.Scale, frame.Position.Y.Offset,
						frame.Size.X.Scale, frame.Size.X.Offset,
						frame.Size.Y.Scale, frame.Size.Y.Offset,
					}
				end
			end
			Config.__panel_layout = panel_layout

			-- Groupbox drag-to-reorder (see library:column's reorderable option)
			-- is also just a LayoutOrder on each section, not a flag -- save it
			-- keyed by title text so it survives a save/load same as everything
			-- else. Two same-named groupboxes in one column would collide here;
			-- none currently are, and that's an acceptable tradeoff for not
			-- needing a second id scheme just for this.
			local section_order = {}
			for col_i, column in library.reorderable_columns do
				for i, section in column.sections do
					if section.Parent then
						section_order[column.section_names[i]] = {o = section.LayoutOrder, c = col_i}
					end
				end
			end
			Config.__section_order = section_order

			return http_service:JSONEncode(Config)
		end

		function library:load_config(config_json)
			if type(config_json) ~= "string" or config_json == "" then
				return false, "Config data is empty"
			end

			local decoded, config = pcall(http_service.JSONDecode, http_service, config_json)
			if not decoded or type(config) ~= "table" then
				return false, "Config data is invalid"
			end

			for _, v in next, config do
				if _ == "__panel_layout" then
					for name, p in next, v do
						local frame = library.panels[name]
						if frame then
							frame.Position = dim2(p[1], p[2], p[3], p[4])
							frame.Size = dim2(p[5], p[6], p[7], p[8])
						end
					end
				elseif _ == "__section_order" then
					for name, data in next, v do
						-- old configs saved a plain LayoutOrder number here;
						-- newer ones save {o = LayoutOrder, c = column index}
						-- so a cross-column move survives a save/load too.
						local order = type(data) == "table" and data.o or data
						local col_i = type(data) == "table" and data.c or nil

						for _, column in library.reorderable_columns do
							for i, section in column.sections do
								if column.section_names[i] == name then
									local dest = col_i and library.reorderable_columns[col_i]
									if dest and dest ~= column then
										table.remove(column.sections, i)
										table.remove(column.section_names, i)
										section.Parent = dest.holder
										insert(dest.sections, section)
										insert(dest.section_names, name)
									end
									if order then section.LayoutOrder = order end
									break
								end
							end
						end
					end
				else
					local function_set = library.config_flags[_]

					if function_set then
						if type(v) == "table" and v["Transparency"] and v["Color"] then
							function_set(hex(v["Color"]), v["Transparency"])
						elseif type(v) == "table" and v["active"] then
							function_set(v)
						else
							function_set(v)
						end
					end
				end
			end

			return true
		end
		
		function library:round(number, float) 
			local multiplier = 1 / (float or 1)

			return floor(number * multiplier + 0.5) / multiplier
		end 

		function library:apply_theme(instance, theme, property)
			local utility = themes.utility[theme]
			if not utility then return end
			utility[property] = utility[property] or {}
			insert(utility[property], instance)
		end

		function library:update_theme(theme, new_color)
			local utility = themes.utility[theme]
			if not utility then return false end

			local old_color = themes.preset[theme]
			for property_name, objects in next, utility do
				for index = #objects, 1, -1 do
					local object = objects[index]
					if not object or not object.Parent then
						remove(objects, index)
					else
						pcall(function()
							if object[property_name] == old_color or object:IsA("UIGradient") then
								object[property_name] = new_color
							end
						end)
					end
				end
			end

			themes.preset[theme] = new_color
			return true
		end 

		function library:connection(signal, callback)
			local connection = signal:Connect(callback)
			insert(library.connections, connection)
			return connection
		end

		function library:spawn(callback)
			local token = {cancelled = false}
			insert(self.tasks, token)
			task.spawn(function()
				local ok, err = pcall(callback, token)
				if not ok and not token.cancelled then warn("[Atlanta] " .. tostring(err)) end
			end)
			return token
		end

		-- Full teardown. on_unload registers a cleanup callback (a consumer can restore hooks,
		-- unanchor parts, remove Drawings, etc.); unload runs every registered cleanup FIRST
		-- (so nothing is mid-flight), then disconnects every tracked connection, destroys every
		-- tracked GUI, and stops the music sound -- leaving no traceable UI/connection behind.
		function library:on_unload(callback)
			if type(callback) == "function" then insert(self.cleanups, callback) end
			return callback
		end
		function library:unload()
			if self.unloaded then return end
			self.unloaded = true

			for _, token in ipairs(self.tasks) do token.cancelled = true end
			self.tasks = {}
			for index = #self.cleanups, 1, -1 do pcall(self.cleanups[index]) end
			self.cleanups = {}
			for _, connection in pairs(self.connections) do pcall(function() connection:Disconnect() end) end
			self.connections = {}
			for _, drawing in pairs(self.drawings) do pcall(function() drawing:Remove() end) end
			self.drawings = {}
			for _, gui in pairs(self.guis) do pcall(function() gui:Destroy() end) end
			self.guis = {}
			for _, instance in pairs(self.instances) do pcall(function() instance:Destroy() end) end
			self.instances = {}
			pcall(function() if self._music_sound then self._music_sound:Stop(); self._music_sound:Destroy() end end)
		end

		function library:apply_stroke(parent) 
			local stroke = library:create("UIStroke", {
				Parent = parent,
				Color = themes.preset.text_outline, 
				LineJoinMode = Enum.LineJoinMode.Miter
			}) 
			
			library:apply_theme(stroke, "text_outline", "Color")
		end

		function library:create(instance, options)
			local ins = Instance.new(instance)

			for prop, value in next, options do
				ins[prop] = value
			end

			if instance == "TextLabel" or instance == "TextButton" or instance == "TextBox" then
				library:apply_theme(ins, "text", "TextColor3")
				library:apply_stroke(ins)
				-- Roblox's default AutoLocalize=true lets the HOST GAME's own
				-- LocalizationTable silently retranslate our text whenever it
				-- happens to match one of the game's own strings (this is how
				-- "Settings"/"Search"/"Delete"/etc turned into French on a
				-- French-locale account -- verified live: it's Roblox's engine
				-- doing it, not text we wrote in French). Force it off so this
				-- UI always renders exactly the English text we set.
				ins.AutoLocalize = false
				-- Tracked so library:set_font can live-update every existing
				-- label instead of only affecting elements created afterward.
				insert(library.font_labels, ins)
			elseif instance == "ScreenGui" then
				insert(library.guis, ins)
			end

			return ins
		end

		function library:set_font(font)
			library.font = font
			for _, lbl in pairs(library.font_labels) do
				if lbl.Parent then pcall(function() lbl.FontFace = font end) end
			end
		end
	--

	-- elements 
		local tooltip_sgui = library:create("ScreenGui", {
			Enabled = true,
			Parent = gethui(),
			Name = "",
			DisplayOrder = 500, 
		})

		function library:tool_tip(options) 
			local cfg = {
				name = options.name or "hi", 
				path = options.path or nil, 
			}

			if cfg.path then 
				local watermark_outline = library:create("Frame", {
					Parent = tooltip_sgui,
					Name = "",
					Size = dim2(0, 0, 0, 22),
					Position = dim2(0, 500, 0, 300),
					BorderColor3 = rgb(0, 0, 0),
					BorderSizePixel = 0,
					Visible = false,
					AutomaticSize = Enum.AutomaticSize.X,
					BackgroundColor3 = themes.preset.outline
				})
				
				local watermark_inline = library:create("Frame", {
					Parent = watermark_outline,
					Name = "",
					Position = dim2(0, 1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, -2, 1, -2),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.inline
				})
				
				local watermark_background = library:create("Frame", {
					Parent = watermark_inline,
					Name = "",
					Position = dim2(0, 1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, -2, 1, -2),
					BorderSizePixel = 0,
					BackgroundColor3 = rgb(255, 255, 255)
				})
				
				local UIGradient = library:create("UIGradient", {
					Parent = watermark_background,
					Name = "",
					Color = rgbseq{rgbkey(0, rgb(41, 41, 55)), rgbkey(1, rgb(35, 35, 47))}
				}); library:apply_theme(UIGradient, "contrast", "Color")
				
				local text = library:create("TextLabel", {
					Parent = watermark_background,
					Name = "",
					FontFace = library.font,
					TextColor3 = themes.preset.text,
					BorderColor3 = rgb(0, 0, 0),
					Text = " " .. cfg.name .. " ",
					Size = dim2(0, 0, 1, 0),
					BackgroundTransparency = 1,
					Position = dim2(0, 0, 0, -1),
					BorderSizePixel = 0,
					AutomaticSize = Enum.AutomaticSize.X,
					TextSize = 12,
					BackgroundColor3 = rgb(255, 255, 255)
				})
				
				local UIStroke = library:create("UIStroke", {
					Parent = text,
					Name = "",
					LineJoinMode = Enum.LineJoinMode.Miter
				})

				library:connection(cfg.path.MouseEnter, function()
					watermark_outline.Visible = true 
				end)   

				library:connection(cfg.path.MouseLeave, function()
					watermark_outline.Visible = false 
				end)

				library:connection(uis.InputChanged, function(input)
					if watermark_outline.Visible and input.UserInputType == Enum.UserInputType.MouseMovement then
						watermark_outline.Position = dim_offset(input.Position.X + 10, input.Position.Y + 10)
					end
				end)
			end 
			
			return cfg
		end 

		function library:panel(options) 
			local cfg = {
				name = options.text or options.name or "Window", 
				size = options.size or dim2(0, 530, 0, 590),
				position = options.position or dim2(0, 500, 0, 500),
				anchor_point = options.anchor_point or vec2(0, 0),

				-- button
				image = options.image or "rbxassetid://79856374238119",
				open = options.open ~= false,

				-- ignore
				items = {},
			}
			
			local items = cfg.items do 
				-- Panel
					items.sgui = library:create("ScreenGui", {
						Enabled = true,
						Parent = gethui(),
						Name = "" 
					})
					
					items.main_holder = library:create("CanvasGroup", {
						Parent = items.sgui,
						Name = "",
						AnchorPoint = vec2(cfg.anchor_point.X, cfg.anchor_point.Y),
						Position = cfg.position,
						Active = true,
						BorderColor3 = rgb(0, 0, 0),
						Size = cfg.size,
						GroupTransparency = 0,
						BorderSizePixel = 0,
						BackgroundColor3 = themes.preset.outline
					})
					library:draggify(items.main_holder)
					library:make_resizable(items.main_holder)
					library.panels[cfg.name] = items.main_holder

					local Close = library:create( "TextButton" , {
						Parent = items.main_holder;
						FontFace = library.font;
						Name = "\0";
						AnchorPoint = vec2(1, 0);
						Active = false;
						BorderColor3 = rgb(0, 0, 0);
						Text = "X";
						Size = dim2(0, 0, 0, 0);
						Selectable = false;
						Position = dim2(1, -7, 0, 5);
						BorderSizePixel = 0;
						BackgroundTransparency = 1;
						TextXAlignment = Enum.TextXAlignment.Right;
						AutomaticSize = Enum.AutomaticSize.XY;
						TextColor3 = themes.preset.text;
						TextSize = 12;
						ZIndex = 100;
						BackgroundColor3 = rgb(255, 255, 255)
					});

					library:create( "UIStroke" , {
						Parent = Close
					});         
					
					local shrunk_size = dim2(cfg.size.X.Scale, cfg.size.X.Offset * 0.92, cfg.size.Y.Scale, cfg.size.Y.Offset * 0.92)

					function cfg.set_open(bool)
						if bool then
							items.sgui.Enabled = true
							items.main_holder.Size = shrunk_size
							items.main_holder.GroupTransparency = 1
							library:tween(items.main_holder, {Size = cfg.size, GroupTransparency = 0})
						else
							library:tween(items.main_holder, {Size = shrunk_size, GroupTransparency = 1})
							task.delay(0.22, function()
								if not cfg.open then items.sgui.Enabled = false end
							end)
						end

						cfg.open = bool
					end

					library:connection(Close.MouseButton1Click, function()
						cfg.set_open(false)
					end)

					--library:apply_theme(main_holder, "outline", "BackgroundColor3") 
					
					items.window_inline = library:create("Frame", {
						Parent = items.main_holder,
						Name = "",
						Position = dim2(0, 1, 0, 1),
						BorderColor3 = rgb(0, 0, 0),
						Size = dim2(1, -2, 1, -2),
						BorderSizePixel = 0,
						BackgroundColor3 = themes.preset.accent
					})
					
					library:apply_theme(items.window_inline, "accent", "BackgroundColor3") 
					
					items.window_holder = library:create("Frame", {
						Parent = items.window_inline,
						Name = "",
						Position = dim2(0, 1, 0, 1),
						BorderColor3 = themes.preset.outline,
						Size = dim2(1, -2, 1, -2),
						BorderSizePixel = 0,
						BackgroundColor3 = rgb(255, 255, 255)
					})
								
					items.UIGradient = library:create("UIGradient", {
						Parent = items.window_holder,
						Name = "",
						Rotation = 90,
						Color = rgbseq{
						rgbkey(0, rgb(41, 41, 55)),
						rgbkey(1, rgb(35, 35, 47))
					}
					})
		
					library:apply_theme(items.UIGradient, "contrast", "Color")

					-- Optional square logo badge next to the title text (only
					-- the main window passes properties.logo through -- other
					-- panels built via this same factory just get nil/"").
					local has_logo = options.logo and options.logo ~= ""
					items.logo = library:create("ImageLabel", {
						Parent = items.window_holder,
						Name = "",
						BackgroundTransparency = 1,
						Image = options.logo or "",
						Visible = has_logo,
						ZIndex = 5,
						Position = dim2(0, 2, 0, 2),
						Size = dim2(0, 22, 0, 22),
						ScaleType = Enum.ScaleType.Fit,
					})

					items.text = library:create("TextLabel", {
						Parent = items.window_holder,
						Name = "",
						FontFace = library.font,
						TextColor3 = themes.preset.accent,
						BorderColor3 = rgb(0, 0, 0),
						Text = cfg.name,
						BackgroundTransparency = 1,
						Position = has_logo and dim2(0, 26, 0, 4) or dim2(0, 2, 0, 4),
						BorderSizePixel = 0,
						AutomaticSize = Enum.AutomaticSize.XY,
						TextSize = 12,
						BackgroundColor3 = rgb(255, 255, 255)
					}) library:apply_theme(items.text, "accent", "TextColor3")
					
					items.UIStroke = library:create("UIStroke", {
						Parent = items.text,
						Name = "",
						LineJoinMode = Enum.LineJoinMode.Miter
					})
					
					items.UIPadding = library:create("UIPadding", {
						Parent = items.window_holder,
						Name = "",
						PaddingBottom = dim(0, 4),
						PaddingRight = dim(0, 4),
						PaddingLeft = dim(0, 4)
					})
					
					items.outline = library:create("Frame", {
						Parent = items.window_holder,
						Name = "",
						Position = dim2(0, 0, 0, 18),
						BorderColor3 = rgb(0, 0, 0),
						Size = dim2(1, 0, 1, -18),
						BorderSizePixel = 0,
						BackgroundColor3 = themes.preset.inline
					})
					
					library:apply_theme(items.outline, "inline", "BackgroundColor3") 
					
					items.inline = library:create("Frame", {
						Parent = items.outline,
						Name = "",
						Position = dim2(0, 1, 0, 1),
						BorderColor3 = rgb(0, 0, 0),
						Size = dim2(1, -2, 1, -2),
						BorderSizePixel = 0,
						BackgroundColor3 = themes.preset.outline
					})
					
					library:apply_theme(items.inline, "outline", "BackgroundColor3") 
					
					items.holder = library:create("Frame", {
						Parent = items.inline,
						Name = "",
						Position = dim2(0, 1, 0, 1),
						BorderColor3 = rgb(0, 0, 0),
						Size = dim2(1, -2, 1, -2),
						BorderSizePixel = 0,
						BackgroundColor3 = rgb(255, 255, 255)
					})
					
					items.UIGradient = library:create("UIGradient", {
						Parent = items.holder,
						Name = "",
						Rotation = 90,
						Color = rgbseq{
							rgbkey(0, rgb(41, 41, 55)),
							rgbkey(1, rgb(35, 35, 47))
						}
					})
					
					library:apply_theme(items.UIGradient, "contrast", "Color") 
					
					items.UIPadding = library:create("UIPadding", {
						Parent = items.holder,
						Name = "",
						PaddingTop = dim(0, 5),
						PaddingBottom = dim(0, 5),
						PaddingRight = dim(0, 5),
						PaddingLeft = dim(0, 5)
					})
					
					items.glow = library:create("ImageLabel", {
						Parent = items.main_holder,
						Name = "",
						ImageColor3 = themes.preset.glow,
						ScaleType = Enum.ScaleType.Slice,
						BorderColor3 = rgb(0, 0, 0),
						BackgroundColor3 = rgb(255, 255, 255),
						Visible = true,
						Image = "http://www.roblox.com/asset/?id=18245826428",
						BackgroundTransparency = 1,
						ImageTransparency = 0.8, 
						Position = dim2(0, -20, 0, -20),
						Size = dim2(1, 40, 1, 40),
						ZIndex = 2,
						BorderSizePixel = 0,
						SliceCenter = rect(vec2(21, 21), vec2(79, 79))
					}) library:apply_theme(items.glow, "glow", "ImageColor3") 
				-- 
				
				-- Button
					items.button = library:create("TextButton", {
						Parent = library.dock_holder,
						Name = "",
						TextColor3 = rgb(0, 0, 0),
						BorderColor3 = rgb(0, 0, 0),
						Text = "",
						Size = dim2(0, 25, 0, 25),
						BorderSizePixel = 0,
						TextSize = 14,
						BackgroundColor3 = themes.preset.inline
					})
					
					local button_inline = library:create("Frame", {
						Parent = items.button,
						Name = "",
						Position = dim2(0, 1, 0, 1),
						BorderColor3 = rgb(0, 0, 0),
						Size = dim2(1, -2, 1, -2),
						BorderSizePixel = 0,
						BackgroundColor3 = themes.preset.outline
					}) library:apply_theme(button_inline, "outline", "BackgroundColor3") 
					
					local button_inline = library:create("Frame", {
						Parent = button_inline,
						Name = "",
						Position = dim2(0, 1, 0, 1),
						BorderColor3 = rgb(0, 0, 0),
						Size = dim2(1, -2, 1, -2),
						BorderSizePixel = 0,
						BackgroundColor3 = rgb(255, 255, 255)
					}) library:apply_theme(button_inline, "inline", "BackgroundColor3")
					
					local UIGradient = library:create("UIGradient", {
						Parent = button_inline,
						Name = "",
						Rotation = 90,
						Color = rgbseq{
							rgbkey(0, rgb(35, 35, 47)),
							rgbkey(1, rgb(41, 41, 55))
						}
					}) library:apply_theme(UIGradient, "contrast", "Color") 
					
					items.Icon = library:create("ImageLabel", {
						Parent = button_inline,
						Name = "",
						ImageColor3 = themes.preset.accent,
						Image = cfg.image,
						BackgroundTransparency = 1,
						BorderColor3 = rgb(0, 0, 0),
						Size = dim2(1, 0, 1, 0),
						BorderSizePixel = 0,
						BackgroundColor3 = rgb(255, 255, 255)
					}) library:apply_theme(items.Icon, "accent", "ImageColor3") library:apply_theme(items.Icon, "inline", "ImageColor3") 
					
					local UIPadding = library:create("UIPadding", {
						Parent = button_inline,
						Name = "",
						PaddingTop = dim(0, 4),
						PaddingBottom = dim(0, 4),
						PaddingRight = dim(0, 4),
						PaddingLeft = dim(0, 4)
					})
				-- 

				library:tool_tip({name = cfg.name, path = items.button})
			end 

			library:connection(items.sgui:GetPropertyChangedSignal("Enabled"), function()
				items.Icon.ImageColor3 = items.sgui.Enabled and themes.preset.accent or themes.preset.inline
			end)

			library:connection(items.button.MouseButton1Click, function()
				cfg.set_open(not items.sgui.Enabled)
			end)

			cfg.set_open(cfg.open)
			return setmetatable(cfg, library)
		end 

		local sgui = library:create("ScreenGui", {
			Enabled = true,
			Parent = gethui(),
			Name = "",
			DisplayOrder = 999999, 
		})

		local notif_holder = library:create("ScreenGui", {
			Parent = gethui(),
			Name = "",
			IgnoreGuiInset = true, 
			DisplayOrder = 999999, 
			ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		})

		function library:fold_elements(origin, elements)
			for _, x in next, elements do 
				local flag = library.visible_flags[x]

				if flag then    
					flag(flags[origin])
				end     
			end 
		end 

		function library:indicator() 
			local cfg = {
				items = {};
			}

			local items = cfg.items; do 
				items.Window = library:create( "Frame" , {
					Parent = sgui;
					Name = "\0";
					Position = dim2(0, 400, 0, 500);
					BorderColor3 = rgb(0, 0, 0);
					Size = dim2(0, 322, 0, 147);
					BorderSizePixel = 0;
					BackgroundColor3 = themes.preset.outline
				});	library:apply_theme(items.Window, "outline", "BackgroundColor3"); library:draggify(items.Window)
				
				items.InfoTitle = library:create( "TextLabel" , {
					FontFace = library.font;
					TextColor3 = themes.preset.text;
					BorderColor3 = rgb(0, 0, 0);
					Text = "Indicators";
					Parent = items.Window;
					Name = "\0";
					Size = dim2(1, 0, 0, 0);
					Position = dim2(0, 7, 0, 5);
					BackgroundTransparency = 1;
					TextXAlignment = Enum.TextXAlignment.Left;
					BorderSizePixel = 0;
					ZIndex = 5;
					AutomaticSize = Enum.AutomaticSize.Y;
					TextSize = 12;
				}); 

				items.Accent = library:create( "Frame" , {
					Parent = items.Window;
					Name = "\0";
					Position = dim2(0, 1, 0, 1);
					BorderColor3 = rgb(0, 0, 0);
					Size = dim2(1, -2, 1, -2);
					BorderSizePixel = 0;
					BackgroundColor3 = themes.preset.accent
				});	library:apply_theme(items.Accent, "accent", "BackgroundColor3")
				
				items.Background = library:create( "Frame" , {
					Parent = items.Accent;
					Name = "\0";
					Position = dim2(0, 1, 0, 1);
					BorderColor3 = rgb(0, 0, 0);
					Size = dim2(1, -2, 1, -2);
					BorderSizePixel = 0;
					BackgroundColor3 = themes.preset.high_contrast
				});	library:apply_theme(items.Background, "high_contrast", "BackgroundColor3")
				
				items.Inline = library:create( "Frame" , {
					Parent = items.Background;
					Name = "\0";
					Position = dim2(0, 4, 0, 18);
					BorderColor3 = rgb(0, 0, 0);
					Size = dim2(1, -8, 1, -22);
					BorderSizePixel = 0;
					BackgroundColor3 = themes.preset.outline
				});	library:apply_theme(items.Inline, "outline", "BackgroundColor3")
				
				items.Outline = library:create( "Frame" , {
					Parent = items.Inline;
					Name = "\0";
					Position = dim2(0, 1, 0, 1);
					BorderColor3 = rgb(0, 0, 0);
					Size = dim2(1, -2, 1, -2);
					BorderSizePixel = 0;
					BackgroundColor3 = themes.preset.inline
				});	library:apply_theme(items.Outline, "inline", "BackgroundColor3")
				
				items.LowContrast = library:create( "Frame" , {
					Parent = items.Outline;
					Name = "\0";
					Position = dim2(0, 1, 0, 1);
					BorderColor3 = rgb(0, 0, 0);
					Size = dim2(1, -2, 1, -2);
					BorderSizePixel = 0;
					BackgroundColor3 = themes.preset.low_contrast
				});	library:apply_theme(items.LowContrast, "low_contrast", "BackgroundColor3")
				
				items.Inline = library:create( "Frame" , {
					Parent = items.LowContrast;
					Name = "\0";
					Position = dim2(0, 4, 0, 4);
					BorderColor3 = rgb(0, 0, 0);
					Size = dim2(1, -8, 1, -8);
					BorderSizePixel = 0;
					BackgroundColor3 = themes.preset.inline
				});	library:apply_theme(items.Inline, "inline", "BackgroundColor3")
				
				items.Outline = library:create( "Frame" , {
					Parent = items.Inline;
					Name = "\0";
					Position = dim2(0, 1, 0, 1);
					BorderColor3 = rgb(0, 0, 0);
					Size = dim2(1, -2, 1, -2);
					BorderSizePixel = 0;
					BackgroundColor3 = themes.preset.outline
				});	library:apply_theme(items.Outline, "outline", "BackgroundColor3")
				
				items.LowContrast = library:create( "Frame" , {
					Parent = items.Outline;
					Name = "\0";
					Position = dim2(0, 1, 0, 1);
					BorderColor3 = rgb(0, 0, 0);
					Size = dim2(1, -2, 1, -2);
					BorderSizePixel = 0;
					BackgroundColor3 = themes.preset.low_contrast
				});	library:apply_theme(items.LowContrast, "low_contrast", "BackgroundColor3"); local image_holder = items.LowContrast;
				
				items.Inline = library:create( "Frame" , {
					Parent = items.LowContrast;
					Name = "\0";
					Position = dim2(0, 4, 0, 4);
					BorderColor3 = rgb(0, 0, 0);
					Size = dim2(1, -8, 1, -8);
					BorderSizePixel = 0;
					BackgroundColor3 = themes.preset.inline
				});	library:apply_theme(items.Inline, "inline", "BackgroundColor3")
				
				items.Outline = library:create( "Frame" , {
					Parent = items.Inline;
					Name = "\0";
					Position = dim2(0, 1, 0, 1);
					BorderColor3 = rgb(0, 0, 0);
					Size = dim2(1, -2, 1, -2);
					BorderSizePixel = 0;
					BackgroundColor3 = themes.preset.outline
				});	library:apply_theme(items.Outline, "outline", "BackgroundColor3")
				
				items.LowContrast = library:create( "Frame" , {
					Parent = items.Outline;
					Name = "\0";
					Position = dim2(0, 1, 0, 1);
					BorderColor3 = rgb(0, 0, 0);
					Size = dim2(1, -2, 1, -2);
					BorderSizePixel = 0;
					BackgroundColor3 = themes.preset.low_contrast
				});	library:apply_theme(items.LowContrast, "low_contrast", "BackgroundColor3")

				items.InfoTitle = library:create( "TextLabel" , {
					FontFace = library.font;
					TextColor3 = themes.preset.text;
					BorderColor3 = rgb(0, 0, 0);
					Text = "Info";
					Parent = items.Outline;
					Name = "\0";
					Size = dim2(1, 0, 0, 0);
					Position = dim2(0, 7, 0, 5);
					BackgroundTransparency = 1;
					TextXAlignment = Enum.TextXAlignment.Left;
					BorderSizePixel = 0;
					ZIndex = 5;
					AutomaticSize = Enum.AutomaticSize.Y;
					TextSize = 12;
				});

				library:create( "UIStroke" , {
					Parent = items.InfoTitle
				});
				
				items.Accent = library:create( "Frame" , {
					Name = "\0";
					Parent = items.LowContrast;
					BorderColor3 = rgb(0, 0, 0);
					Size = dim2(1, 0, 0, 2);
					BackgroundColor3 = themes.preset.accent;
					BorderSizePixel = 0;
				});	library:apply_theme(items.Accent, "accent", "BackgroundColor3");
				
				items.Shadow = library:create( "Frame" , {
					AnchorPoint = vec2(0, 1);
					Parent = items.Accent;
					Name = "\0";
					Position = dim2(0, 0, 1, 0);
					BorderColor3 = rgb(0, 0, 0);
					Size = dim2(1, 0, 0, 1);
					BorderSizePixel = 0;
					BackgroundColor3 = themes.preset.accent;
				}); library:apply_theme(items.Shadow, "accent", "BackgroundColor3");
				
				library:create( "UIGradient" , {
					Rotation = 90;
					Parent = items.Shadow;
					Color = rgbseq{rgbkey(0, rgb(150, 150, 150)), rgbkey(1, rgb(150, 150, 150))}
				});
				
				items.holder = library:create( "Frame" , {
					Parent = items.LowContrast;
					Name = "\0";
					Position = dim2(0, 76, 0, 21);
					BorderColor3 = rgb(0, 0, 0);
					Size = dim2(1, -80, 0, 0);
					BorderSizePixel = 0;
				});	

				library:create("UIListLayout", {
					Parent = items.holder,
					Padding = dim(0, 4),
					HorizontalAlignment = Enum.HorizontalAlignment.Center,
					SortOrder = Enum.SortOrder.LayoutOrder
				})

				items.Inline = library:create( "Frame" , {
					Parent = image_holder;
					Name = "\0";
					Position = dim2(0, 10, 0, 28);
					BorderColor3 = rgb(0, 0, 0);
					Size = dim2(0, 68, 0, 67);
					BorderSizePixel = 0;
					BackgroundColor3 = themes.preset.outline
				});	library:apply_theme(items.Inline, "outline", "BackgroundColor3")
				
				items.Outline = library:create( "Frame" , {
					Parent = items.Inline;
					Name = "\0";
					Position = dim2(0, 1, 0, 1);
					BorderColor3 = rgb(0, 0, 0);
					Size = dim2(1, -2, 1, -2);
					BorderSizePixel = 0;
					BackgroundColor3 = themes.preset.inline
				});	library:apply_theme(items.Outline, "inline", "BackgroundColor3")
				
				items.LowContrast = library:create( "Frame" , {
					Parent = items.Outline;
					Name = "\0";
					Position = dim2(0, 1, 0, 1);
					BorderColor3 = rgb(0, 0, 0);
					Size = dim2(1, -2, 1, -2);
					BorderSizePixel = 0;
					BackgroundColor3 = themes.preset.low_contrast
				});	library:apply_theme(items.LowContrast, "low_contrast", "BackgroundColor3")

				items.Profile = library:create( "ImageLabel" , {
					BorderColor3 = rgb(0, 0, 0);
					Parent = items.LowContrast;
					Image = "rbxasset://textures/ui/GuiImagePlaceholder.png";
					BackgroundTransparency = 1;
					Name = "\0";
					Size = dim2(1, 0, 1, 0);
					BorderSizePixel = 0;
				});	

				local section = setmetatable(items, library)
				items.label = section:label({name = "Player: "})
				items.slider = section:slider({name = "Health", custom = rgb(255, 0, 0), min = 0, max = 100, default = 50, input = true})
				
				library:create( "UIStroke" , {
					Parent = items.InfoTitle
				});            
			end

			function cfg.set_visible(bool)
				items.Window.Visible = bool
			end 

			function cfg.change_health(int)
				items.slider.set(int)
			end

			function cfg.change_profile(player)
				items.label.set(string.format("Player: %s (%s)", player.Name, player.DisplayName))
				items.Profile.Image = "https://www.roblox.com/headshot-thumbnail/image?userId=".. player.UserId .."&width=420&height=420&format=png"
			end 

			return setmetatable(cfg, library)
		end     

		function library:window(properties)
			local window = {opened = true}            
			local opened = {}
			local dock_outline;
			local blur = library:create( "BlurEffect" , {
				Parent = lighting;
				Enabled = true;
				Size = 15
			});    
			library:on_unload(function()
				pcall(function() blur:Destroy() end)
			end)

			library.cache = library:create("ScreenGui", {
				Enabled = false,
				Parent = gethui(),
				Name = ""
			})

			-- background fx (visible only while menu is open): None / Snow / Rain / Stars
			local fx_gui = library:create("ScreenGui", {
				Parent = gethui(),
				Name = "",
				DisplayOrder = 999998,
				IgnoreGuiInset = true,
				Enabled = false
			})

			-- Menu cursor. Two copies of Roblox's alpha-masked arrow are layered so
			-- the larger rear copy becomes a clean accent-coloured outline while the
			-- front remains black. Keeping this inside the library makes it follow the
			-- actual window state instead of guessing whether a consumer menu is open.
			local cursor_gui = library:create("ScreenGui", {
				Parent = gethui(),
				Name = "AtlantaCursor",
				DisplayOrder = 2147483647,
				IgnoreGuiInset = true,
				ZIndexBehavior = Enum.ZIndexBehavior.Global,
				Enabled = true
			})
			local cursor_texture = "rbxasset://textures/Cursors/KeyboardMouse/ArrowFarCursor.png"
			-- ArrowFarCursor is a 64x64 texture whose visible pixels only occupy
			-- x=27..47, y=31..59. Crop that transparent padding and anchor both
			-- layers at the original 32,32 hotspot so the visible tip is the click.
			local cursor_rect_offset = vec2(27, 31)
			local cursor_rect_size = vec2(21, 29)
			local cursor_hotspot = vec2(5 / 21, 1 / 29)
			local cursor_outline = library:create("ImageLabel", {
				Parent = cursor_gui,
				Name = "Outline",
				AnchorPoint = cursor_hotspot,
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Image = cursor_texture,
				ImageColor3 = themes.preset.outline,
				ImageRectOffset = cursor_rect_offset,
				ImageRectSize = cursor_rect_size,
				Size = dim2(0, 32, 0, 44),
				Position = dim2(0, 0, 0, 0),
				ZIndex = 1
			})
			library:apply_theme(cursor_outline, "outline", "ImageColor3")
			local cursor_fill = library:create("ImageLabel", {
				Parent = cursor_gui,
				Name = "Fill",
				AnchorPoint = cursor_hotspot,
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Image = cursor_texture,
				ImageColor3 = themes.preset.accent,
				ImageRectOffset = cursor_rect_offset,
				ImageRectSize = cursor_rect_size,
				Size = dim2(0, 28, 0, 39),
				Position = dim2(0, 0, 0, 0),
				ZIndex = 2
			})
			library:apply_theme(cursor_fill, "accent", "ImageColor3")
			local function set_cursor_size(value)
				local width = clamp(tonumber(value) or 28, 16, 44)
				local height = round(width * cursor_rect_size.Y / cursor_rect_size.X)
				local outline_width = width + 4
				local outline_height = round(outline_width * cursor_rect_size.Y / cursor_rect_size.X)
				cursor_fill.Size = dim2(0, width, 0, height)
				cursor_outline.Size = dim2(0, outline_width, 0, outline_height)
			end
			set_cursor_size(28)
			local cursor_owns_mouse = false
			local cursor_connection = library:connection(run.RenderStepped, function()
				local show = window.opened and flags["custom_menu_cursor"] ~= false
					and uis.MouseBehavior ~= Enum.MouseBehavior.LockCenter
				cursor_gui.Enabled = show
				getgenv().__AtlantaMenuCursorVisible = show
				if not show then
					local hide_windows_cursor = flags["hide_windows_cursor"] == true
					if uis.MouseIconEnabled == hide_windows_cursor then
						uis.MouseIconEnabled = not hide_windows_cursor
					end
					cursor_owns_mouse = false
					return
				end

				if uis.MouseIconEnabled then uis.MouseIconEnabled = false end
				cursor_owns_mouse = true
				local position = uis:GetMouseLocation()
				cursor_outline.Position = dim2(0, position.X, 0, position.Y)
				cursor_fill.Position = dim2(0, position.X, 0, position.Y)
			end)
			library:on_unload(function()
				-- Stop the frame owner before restoring MouseIconEnabled. Restoring it
				-- first allowed one final RenderStepped callback to hide it again.
				pcall(function() cursor_connection:Disconnect() end)
				pcall(function() cursor_gui.Enabled = false end)
				cursor_owns_mouse = false
				getgenv().__AtlantaMenuCursorVisible = nil
				getgenv().__AtlantaHideWindowsCursor = nil
				uis.MouseIconEnabled = true
				-- A consumer may tear down its own cursor/menu loop immediately after
				-- Atlanta. Re-assert visibility for a few frames after every owner is gone.
				task.defer(function()
					for _ = 1, 4 do
						run.RenderStepped:Wait()
						pcall(function() uis.MouseIconEnabled = true end)
					end
				end)
			end)

			local function build_particle_holder(count, particle_builder)
				local holder = library:create("Frame", {
					Parent = fx_gui,
					Name = "",
					Visible = false,
					Size = dim2(1, 0, 1, 0),
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					ZIndex = 1
				})

				local particles = {}
				for i = 1, count do
					insert(particles, particle_builder(holder))
				end

				return holder, particles
			end

			local snow_holder, snow_particles = build_particle_holder(50, function(parent)
				local size = 2 + random() * 2
				local instance = library:create("Frame", {
					Parent = parent,
					Name = "",
					AnchorPoint = vec2(0.5, 0.5),
					Size = dim2(0, size, 0, size),
					Position = dim2(random(), 0, random(), 0),
					BackgroundColor3 = rgb(255, 255, 255),
					BackgroundTransparency = 0.15 + random() * 0.35,
					BorderSizePixel = 0,
					ZIndex = 1
				})
				library:create("UICorner", {Parent = instance, CornerRadius = dim(1, 0)})

				return {instance = instance, x = random(), y = random(), speed = 20 + random() * 30, drift = (random() - 0.5) * 0.03, sway = random() * pi * 2}
			end)

			local rain_holder, rain_particles = build_particle_holder(60, function(parent)
				local instance = library:create("Frame", {
					Parent = parent,
					Name = "",
					AnchorPoint = vec2(0.5, 0.5),
					Size = dim2(0, 1, 0, 10 + random() * 8),
					Position = dim2(random(), 0, random(), 0),
					BackgroundColor3 = rgb(180, 200, 220),
					BackgroundTransparency = 0.3 + random() * 0.3,
					BorderSizePixel = 0,
					ZIndex = 1
				})

				return {instance = instance, x = random(), y = random(), speed = 90 + random() * 60}
			end)

			local star_holder, star_particles = build_particle_holder(70, function(parent)
				local size = 1 + random()
				local instance = library:create("Frame", {
					Parent = parent,
					Name = "",
					AnchorPoint = vec2(0.5, 0.5),
					Size = dim2(0, size, 0, size),
					Position = dim2(random(), 0, random(), 0),
					BackgroundColor3 = rgb(255, 255, 255),
					BackgroundTransparency = 0.2,
					BorderSizePixel = 0,
					ZIndex = 1
				})
				library:create("UICorner", {Parent = instance, CornerRadius = dim(1, 0)})

				return {instance = instance, x = random(), y = random(), twinkle = random() * pi * 2, twinkle_speed = 1 + random() * 2}
			end)

			local fx_presets = {
				Snow = {holder = snow_holder, particles = snow_particles},
				Rain = {holder = rain_holder, particles = rain_particles},
				Stars = {holder = star_holder, particles = star_particles}
			}

			local active_fx = "Snow"
			snow_holder.Visible = true

			local function set_background_fx(kind)
				if not fx_presets[kind] and kind ~= "None" then return end

				for name, preset in fx_presets do
					preset.holder.Visible = (name == kind)
				end

				active_fx = kind
			end
			window.set_background_fx = set_background_fx

			local function set_fx_color(kind, color)
				local preset = fx_presets[kind]
				if not preset then return end
				for _, particle in preset.particles do
					particle.instance.BackgroundColor3 = color
				end
			end
			window.set_fx_color = set_fx_color

			local fx_connection;
			local function set_fx_enabled(bool)
				fx_gui.Enabled = bool

				if bool and not fx_connection then
					fx_connection = library:connection(run.Heartbeat, function(dt)
						if active_fx == "None" then return end

						local viewport_y = ws.CurrentCamera and ws.CurrentCamera.ViewportSize.Y or 1080
						if viewport_y <= 0 then viewport_y = 1080 end

						if active_fx == "Snow" then
							for _, flake in snow_particles do
								flake.y = flake.y + (flake.speed * dt / viewport_y)
								flake.sway = flake.sway + dt
								if flake.y > 1.05 then flake.y = -0.05; flake.x = random() end
								flake.instance.Position = dim2(flake.x + sin(flake.sway) * flake.drift, 0, flake.y, 0)
							end
						elseif active_fx == "Rain" then
							for _, drop in rain_particles do
								drop.y = drop.y + (drop.speed * dt / viewport_y)
								if drop.y > 1.05 then drop.y = -0.05; drop.x = random() end
								drop.instance.Position = dim2(drop.x, 0, drop.y, 0)
							end
						elseif active_fx == "Stars" then
							for _, star in star_particles do
								star.y = star.y + (4 * dt / viewport_y)
								star.twinkle = star.twinkle + dt * star.twinkle_speed
								if star.y > 1.05 then star.y = -0.05; star.x = random() end
								star.instance.Position = dim2(star.x, 0, star.y, 0)
								star.instance.BackgroundTransparency = 0.2 + (sin(star.twinkle) * 0.5 + 0.5) * 0.6
							end
						end
					end)
				elseif not bool and fx_connection then
					fx_connection:Disconnect()
					fx_connection = nil
				end
			end

			function window.set_menu_visibility(bool)
				window.opened = bool

				if bool then
					for _,gui in opened do
						gui.Enabled = true
						opened = {}
					end
				else
					for _,gui in library.guis do
						if gui.Enabled then
							gui.Enabled = false
							table.insert(opened, gui)
						end
					end
				end

				library:tween(blur, {Size = bool and (flags["Blur Size"] or 15) or 0})

				dock_outline.Visible = bool;

				sgui.Enabled = true
				notif_holder.Enabled = true
				tooltip_sgui.Enabled = true
				library.cache.Enabled = false

				set_fx_enabled(bool)
				cursor_gui.Enabled = bool

				for _,tooltip in tooltip_sgui:GetChildren() do
					tooltip.Visible = false;
				end

				if library.current_element_open then
					library.current_element_open.set_visible(false)
					library.current_element_open.open = false
					library.current_element_open = nil
				end
			end

			-- dock init
				dock_outline = library:create("Frame", {
					Parent = sgui,
					Name = "",
					Visible = true,
					BorderColor3 = rgb(0, 0, 0),
					AnchorPoint = vec2(0.5, 0),
					Position = dim2(0.5, 0, 0, 20),
					AutomaticSize = Enum.AutomaticSize.X,
					Size = dim2(0, 0, 0, 39),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.outline
				});

				library:apply_theme(dock_outline, "outline", "BackgroundColor3");
				library:draggify(dock_outline);

				local dock_inline = library:create("Frame", {
					Parent = dock_outline,
					Name = "",
					Position = dim2(0, 1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.X,
					Size = dim2(0, 0, 1, -2),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.inline
				}) library:apply_theme(dock_inline, "inline", "BackgroundColor3")

				local dock_holder = library:create("Frame", {
					Parent = dock_inline,
					Name = "",
					AutomaticSize = Enum.AutomaticSize.X,
					Size = dim2(0, 0, 1, -2),
					Position = dim2(0, 1, 0, 1),
					BorderColor3 = themes.preset.outline,
					BorderSizePixel = 0,
					BackgroundColor3 = rgb(255, 255, 255)
				}) library:apply_theme(dock_holder, "outline", "BackgroundColor3")
				
				local accent = library:create("Frame", {
					Parent = dock_holder,
					Name = "",
					Size = dim2(1, 0, 0, 2),
					BorderColor3 = rgb(0, 0, 0),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.accent
				}) library:apply_theme(accent, "accent", "BackgroundColor3") 
				
				local UIGradient = library:create("UIGradient", {
					Parent = accent,
					Name = "",
					Rotation = 90,
					Color = rgbseq{
					rgbkey(0, rgb(255, 255, 255)),
					rgbkey(1, rgb(167, 167, 167))
				}
				})
				
				local button_holder = library:create("Frame", {
					Parent = dock_holder,
					Name = "",
					BackgroundTransparency = 1,
					AutomaticSize = Enum.AutomaticSize.X,
					Size = dim2(0, 0, 1, 0),
					BorderColor3 = rgb(0, 0, 0),
					BorderSizePixel = 0,
					BackgroundColor3 = rgb(255, 255, 255)
				}) library.dock_holder = button_holder;
				
				local UIListLayout = library:create("UIListLayout", {
					Parent = button_holder,
					Name = "",
					Padding = dim(0, 5),
					FillDirection = Enum.FillDirection.Horizontal,
					SortOrder = Enum.SortOrder.LayoutOrder
				})
				
				local UIPadding = library:create("UIPadding", {
					Parent = button_holder,
					Name = "",
					PaddingTop = dim(0, 6),
					PaddingBottom = dim(0, 4),
					PaddingRight = dim(0, 4),
					PaddingLeft = dim(0, 4)
				})
						
				local UIGradient = library:create("UIGradient", {
					Parent = dock_holder,
					Name = "",
					Rotation = 90,
					Color = rgbseq{
						rgbkey(0, rgb(41, 41, 55)),
						rgbkey(1, rgb(35, 35, 47))
					}
				}) library:apply_theme(UIGradient, "contrast", "Color") 
			-- 

			-- keybind list
				local outline = library:create("Frame", {
					Parent = sgui,
					Name = "",
					Visible = false, 
					Active = true,
					Draggable = true, 
					Position = dim2(0, 50, 0, 200),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(0, 182, 0, 25),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.outline
				})
				library:apply_theme(outline, "outline", "BackgroundColor3") 
				library:draggify(outline)
				library:make_resizable(outline)
				library.keybind_list_frame = outline 
				
				local inline = library:create("Frame", {
					Parent = outline,
					Name = "",
					Position = dim2(0, 1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, -2, 1, -2),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.inline
				})
				library:apply_theme(inline, "inline", "BackgroundColor3")

				local background = library:create("Frame", {
					Parent = inline,
					Name = "",
					Position = dim2(0, 1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, -2, 1, -2),
					BorderSizePixel = 0,
					BackgroundColor3 = rgb(255, 255, 255)
				})
				
				local UIGradient = library:create("UIGradient", {
					Parent = background,
					Name = "",
					Rotation = 90,
					Color = rgbseq{
						rgbkey(0, themes.preset.high_contrast),
						rgbkey(1, themes.preset.low_contrast)
					}
				})
				library:apply_theme(UIGradient, "contrast", "Color") 
				
				local bg = library:create("Frame", {
					Parent = background,
					Name = "a",
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, 0, 0, 2),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.accent
				}); library:apply_theme(bg, "accent", "BackgroundColor3")
				
				
				library:create("UIGradient", {
					Parent = bg,
					Name = "",
					Enabled = true, 
					Rotation = 90,
					Color = rgbseq{
						rgbkey(0, rgb(255, 255, 255)),
						rgbkey(1, rgb(167, 167, 167))
					}
				})
				
				local text = library:create("TextLabel", {
					Parent = background,
					Name = "",
					FontFace = library.font,
					TextColor3 = themes.preset.text,
					BorderColor3 = rgb(0, 0, 0),
					Text = "Keybinds",
					BackgroundTransparency = 1,
					TextTruncate = Enum.TextTruncate.AtEnd,
					Size = dim2(1, 0, 1, 0),
					BorderSizePixel = 0,
					TextSize = 12,
					BackgroundColor3 = themes.preset.text
				}, "text")
				
				local UIStroke = library:create("UIStroke", {
					Parent = text,
					Name = "",
					LineJoinMode = Enum.LineJoinMode.Miter
				})
				
				local text_holder = library:create("Frame", {
					Parent = background,
					Name = "",
					Position = dim2(0, -2, 1, 1),
					Size = dim2(1, 4, 0, 0),
					BorderColor3 = rgb(0, 0, 0),
					BorderSizePixel = 0,
					AutomaticSize = Enum.AutomaticSize.Y,
					BackgroundColor3 = themes.preset.outline
				})
				library:apply_theme(text_holder, "outline", "BackgroundColor3")

				local inline = library:create("Frame", {
					Parent = text_holder,
					Name = "",
					Size = dim2(1, -2, 1, -2),
					Position = dim2(0, 1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					BorderSizePixel = 0,
					--AutomaticSize = Enum.AutomaticSize.Y,
					BackgroundColor3 = themes.preset.inline
				})
				library:apply_theme(inline, "inline", "BackgroundColor3")
				
				local background = library:create("Frame", {
					Parent = inline,
					Name = "",
					Size = dim2(1, -2, 1, -2),
					Position = dim2(0, 1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					BorderSizePixel = 0,
					--AutomaticSize = Enum.AutomaticSize.Y,
					BackgroundColor3 = rgb(255, 255, 255)
				})
				library.keybind_list = background
				
				local UIGradient = library:create("UIGradient", {
					Parent = background,
					Name = "",
					Rotation = 90,
					Color = rgbseq{
						rgbkey(0, themes.preset.high_contrast),
						rgbkey(1, themes.preset.low_contrast)
					}
				})
				library:apply_theme(UIGradient, "contrast", "Color") 
				
				library:create("UIListLayout", {
					Parent = background,
					Name = "",
					Padding = dim(0, -1),
					SortOrder = Enum.SortOrder.LayoutOrder
				})
				
				library:create("UIPadding", {
					Parent = background,
					Name = "",
					PaddingBottom = dim(0, 4),
					PaddingLeft = dim(0, 5)
				})
			--  

			-- main window
				properties = properties or {}
				local window_size = properties.size or dim2(0, 604, 0, 628)
				local window_position = properties.position or dim2(
					0, (camera.ViewportSize.X - window_size.X.Offset) / 2,
					0, (camera.ViewportSize.Y - window_size.Y.Offset) / 2
				)
				local main_window = library:panel({
					name = properties.name or "Atlanta | ",
					size = window_size,
					position = window_position,
					image = "rbxassetid://98823308062942",
					logo = properties.logo,
				})

				local items = main_window.items

				window["tab_holder"] = library:create("Frame", {
					Parent = items.holder,
					Name = " ",
					BackgroundTransparency = 1,
					Size = dim2(1, 0, 0, 22),
					BorderColor3 = rgb(0, 0, 0),
					ZIndex = 5,
					BorderSizePixel = 0,
					BackgroundColor3 = rgb(255, 255, 255)
				})

				library:create("UIListLayout", {
					Parent = window["tab_holder"],
					FillDirection = Enum.FillDirection.Horizontal,
					HorizontalFlex = Enum.UIFlexAlignment.Fill,
					Padding = dim(0, 2),
					SortOrder = Enum.SortOrder.LayoutOrder
				})

				local section_holder = library:create("Frame", {
					Parent = items.holder,
					Name = " ",
					BackgroundTransparency = 1,
					Position = dim2(0, -1, 0, 19),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, 0, 1, -22),
					BorderSizePixel = 0,
					BackgroundColor3 = rgb(255, 255, 255)
				})
				window["section_holder"] = section_holder

				local outline = library:create("Frame", {
					Parent = section_holder,
					Name = "\0",
					Position = dim2(0, 1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, 0, 1, 2),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.outline
				})
				
				library:apply_theme(outline, "outline", "BackgroundColor3") 

				local inline = library:create("Frame", {
					Parent = outline,
					Name = "\0",
					Position = dim2(0, 1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, -2, 1, -2),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.inline
				})
				
				library:apply_theme(inline, "inline", "BackgroundColor3") 

				local background = library:create("Frame", {
					Parent = inline,
					Name = "\0",
					Position = dim2(0, 1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, -2, 1, -2),
					BorderSizePixel = 0,
					BackgroundColor3 = rgb(255, 255, 255)
				})

				library.section_holder = background

				library:create("UIPadding", {
					Parent = background,
					PaddingTop = dim(0, 4),
					PaddingBottom = dim(0, 4),
					PaddingRight = dim(0, 4),
					PaddingLeft = dim(0, 4)
				})

				local UIGradient = library:create("UIGradient", {
					Parent = background,
					Rotation = 90,
					Color = rgbseq{
						rgbkey(0, rgb(41, 41, 55)),
						rgbkey(1, rgb(35, 35, 47))
					}
				})
				
				library:apply_theme(UIGradient, "contrast", "Color") 
				library:make_resizable(items.main_holder) 
			-- 

			-- theming 
				local style = library:panel({
					name = "Style", 
					anchor_point = vec2(0, 0),
					size = dim2(0, 394, 0, 464),
					position = dim2(0, main_window.items.main_holder.AbsolutePosition.X + main_window.items.main_holder.AbsoluteSize.X + 2, 0, main_window.items.main_holder.AbsolutePosition.Y),
					image = "rbxassetid://115194686863276",
				})

				local watermark = library:watermark({default = os.date('Atlanta |  - %b %d %Y - %H:%M:%S')})
				window.watermark = watermark -- exposed so a caller script can drive its own text (FPS/ping/title/etc) without a second watermark fighting this one

				local items = style.items

				local column = setmetatable(items, library):column() 
				local section = column:section({name = "Theme"})
				section:label({name = "Accent"})
				:colorpicker({name = "Accent", color = themes.preset.accent, flag = "accent", callback = function(color, alpha)
					library:update_theme("accent", color)
				end, flag = "Accent"})
				section:label({name = "Contrast"})
				:colorpicker({name = "Low", color = themes.preset.low_contrast, flag = "low_contrast", callback = function(color)
					if (flags["high_contrast"] and flags["low_contrast"]) then 
						library:update_theme("contrast", rgbseq{
							rgbkey(0, flags["low_contrast"].Color),
							rgbkey(1, flags["high_contrast"].Color)
						})
					end 

					library:update_theme("low_contrast", flags["low_contrast"].Color)
				end})
				:colorpicker({name = "High", color = themes.preset.high_contrast, flag = "high_contrast", callback = function(color)
					library:update_theme("contrast", rgbseq{
						rgbkey(0, flags["low_contrast"].Color),
						rgbkey(1, flags["high_contrast"].Color)
					})

					library:update_theme("high_contrast", flags["high_contrast"].Color)
				end})
				section:label({name = "Inline"})
				:colorpicker({name = "Inline", color = themes.preset.inline, callback = function(color, alpha)
					library:update_theme("inline", color)
				end, flag = "Inline"})
				section:label({name = "Outline"})
				:colorpicker({name = "Outline", color = themes.preset.outline, callback = function(color, alpha)
					library:update_theme("outline", color)
				end, flag = "Outline"})
				section:label({name = "Text Color"})
				:colorpicker({name = "Main", color = themes.preset.text, callback = function(color, alpha)
					library:update_theme("text", color)
				end, flag = "Main"})
				:colorpicker({name = "Outline", color = themes.preset.text_outline, callback = function(color, alpha)
					library:update_theme("text_outline", color)
				end, flag = "Outline"})
				section:dropdown({name = "Font", items = {"Gotham Medium", "Gotham Bold", "Gotham", "Montserrat", "Source Sans", "Ubuntu", "Code"}, default = "Gotham Medium", flag = "menu_font", callback = function(name)
					local font = library.font_presets[name]
					if font then library:set_font(font) end
				end})
				section:label({name = "Glow"})
				:colorpicker({name = "Glow", color = themes.preset.glow, callback = function(color, alpha)
					library:update_theme("glow", color)
				end, flag = "Glow"})
				section:slider({name = "Blur Size", flag = "Blur Size", min = 0, max = 56, default = 15, interval = 1, callback = function(int)
					if window.opened then
						blur.Size = int
					end
				end})
				section:dropdown({name = "Background FX", items = {"None", "Snow", "Rain", "Stars"}, default = "Snow", flag = "background_fx", callback = function(text)
					window.set_background_fx(text)
				end})
				section:label({name = "Snow Color"}):colorpicker({name = "Snow Color", color = rgb(255, 255, 255), flag = "background_fx_snow_color", callback = function(color) window.set_fx_color("Snow", color) end})
				section:label({name = "Rain Color"}):colorpicker({name = "Rain Color", color = rgb(180, 200, 220), flag = "background_fx_rain_color", callback = function(color) window.set_fx_color("Rain", color) end})
				section:label({name = "Star Color"}):colorpicker({name = "Star Color", color = rgb(255, 255, 255), flag = "background_fx_star_color", callback = function(color) window.set_fx_color("Stars", color) end})
				local section = column:section({name = "Other"})
				section:label({name = "UI Bind"})
				:keybind({callback = window.set_menu_visibility, key = Enum.KeyCode.Insert})
				section:toggle({name = "Keybind List", flag = "keybind_list", callback = function(bool)
					library.keybind_list_frame.Visible = bool
				end})
				section:toggle({name = "Watermark", flag = "watermark", callback = function(bool)
					watermark.set_visible(bool)
				end})
				section:toggle({name = "Custom Cursor", flag = "custom_menu_cursor", default = true})
				section:slider({name = "Cursor Size", flag = "cursor_size", min = 16, max = 44, default = 28, interval = 1, callback = function(value)
					set_cursor_size(value)
				end})
				section:toggle({name = "Hide Windows Cursor", flag = "hide_windows_cursor", callback = function(bool)
					getgenv().__AtlantaHideWindowsCursor = bool
					if not window.opened then uis.MouseIconEnabled = not bool end
				end})
				section:button_holder({})
				section:button({name = "Panic", callback = function()
					-- Full kill: the loader script exposes getgenv().S43_Panic, which
					-- turns off every toggle, reverts the character morph, and
					-- restores the anti-aim hooks + settings. Fall back to just
					-- clearing toggles if that hook isn't present.
					local panic = getgenv().S43_Panic
					if type(panic) == "function" then
						pcall(panic)
					else
						local Toggles = getgenv().Toggles
						if Toggles then
							for _, t in pairs(Toggles) do pcall(function() if t.Value then t:SetValue(false) end end) end
						end
					end
					pcall(function() window.set_menu_visibility(false) end)
				end})
				section:button_holder({})
				section:button({name = "Copy JobId", callback = function()
					if getgenv().__S43StreamerMode then return end
					setclipboard(game.JobId)
				end})
				section:button_holder({})
				section:button({name = "Copy GameID", callback = function()
					if getgenv().__S43StreamerMode then return end
					setclipboard(game.GameId)
				end})
				section:button_holder({})
				section:button({name = "Rejoin", callback = function()
					local ts = game:GetService("TeleportService")
					-- TeleportToPlaceInstance to the SAME JobId you're already in is
					-- often rejected. Alone -> Kick+Teleport (fresh instance); with
					-- others -> back into the same instance.
					-- Roblox REJECTS TeleportToPlaceInstance into the JobId you are ALREADY in,
					-- so the old 2+ players branch silently did nothing. Reliable rejoin is
					-- queue-then-teleport: queueonteleport survives the disconnect and hops you
					-- back into the same JobId once you land.
					local placeId, jobId = game.PlaceId, game.JobId
					pcall(function()
						if queueonteleport then
							queueonteleport(([[
								task.wait(2)
								pcall(function()
									game:GetService("TeleportService"):TeleportToPlaceInstance(%d, "%s", game:GetService("Players").LocalPlayer)
								end)
							]]):format(placeId, jobId))
						end
					end)
					local ok = pcall(function() ts:Teleport(placeId, lp) end)
					if not ok then pcall(function() ts:TeleportToPlaceInstance(placeId, jobId, lp) end) end
				end})
				section:button_holder({})
				section:button({name = "Join New Server", callback = function()
					local raw
					pcall(function() raw = game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Desc&limit=100") end)
					if not raw then pcall(function() raw = game:HttpGetAsync("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Desc&limit=100") end) end
					local res
					pcall(function() res = game:GetService("HttpService"):JSONDecode(raw) end)
					if type(res) ~= "table" or not res.data then return end
					-- Skip the current server + full servers (the old code could pick
					-- either, so nothing happened).
					local candidates = {}
					for _, s in pairs(res.data) do
						if type(s) == "table" and s.id and s.playing and s.maxPlayers and s.id ~= game.JobId and s.playing < s.maxPlayers then
							candidates[#candidates + 1] = s.id
						end
					end
					if #candidates > 0 then
						pcall(function() game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, candidates[random(1, #candidates)], lp) end)
					end
				end})
				-- Server browser: a selectable list is more useful than a blind random hop.
				-- Roblox's public endpoint does not expose player names, only real occupancy,
				-- so each entry deliberately shows its player count, ping, and FPS instead.
				local serverChoices, selectedServer = {}, nil
				local serverPicker = section:dropdown({name = "Server Browser", items = {"Loading servers..."}, default = "Loading servers...", flag = "server_browser_selected", callback = function(label)
					selectedServer = serverChoices[label]
				end})
				local function refreshServerBrowser()
					task.spawn(function()
						local entries, cursor, pages = {}, nil, 0
						repeat
							local url = "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Desc&limit=100"
							if cursor then url = url .. "&cursor=" .. game:GetService("HttpService"):UrlEncode(cursor) end
							local raw
							pcall(function() raw = game:HttpGet(url) end)
							if not raw then pcall(function() raw = game:HttpGetAsync(url) end) end
							local data; pcall(function() data = game:GetService("HttpService"):JSONDecode(raw) end)
							if type(data) ~= "table" then break end
							for _, s in ipairs(data.data or {}) do
								if s.id and s.id ~= game.JobId and s.playing and s.maxPlayers and s.playing < s.maxPlayers then
									local label = string.format("%d/%d players | %d ms | %d fps", s.playing, s.maxPlayers, math.floor(s.ping or 0), math.floor(s.fps or 0))
									while serverChoices[label] do label = label .. " " end
									serverChoices[label] = s
									entries[#entries + 1] = label
								end
							end
							cursor, pages = data.nextPageCursor, pages + 1
						until not cursor or pages >= 10 -- avoids freezing the menu in very large games
						if #entries == 0 then entries[1] = "No joinable servers found" end
						serverPicker:refresh_options(entries)
						selectedServer = serverChoices[entries[1]]
					end)
				end
				refreshServerBrowser()
				section:button_holder({})
				section:button({name = "Join Selected Server", callback = function()
					if selectedServer and selectedServer.id then
						pcall(function() game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, selectedServer.id, lp) end)
					end
				end})
				section:button_holder({})
				section:button({name = "Refresh Server List", callback = refreshServerBrowser})

				-- ===================== MUSIC OVERLAY =====================
				-- A transparent floating GUI (no background, just text + album art) that
				-- mirrors the music player + Spotify sync. Draggable, position saved,
				-- toggle saved to config. Stays visible when menu is closed.
				-- Raw Instance.new (NOT library:create) so set_menu_visibility
				-- doesn't add it to the opened/closed toggle set. library:create
				-- adds ScreenGuis to library.guis, and set_menu_visibility(false)
				-- disables ALL enabled guis in library.guis — which would hide the
				-- overlay every time the menu is toggled closed, and NOT re-enable
				-- it when the menu reopens (it starts Enabled=false so it's never
				-- in the "opened" restore table). Using a raw Instance.new keeps it
				-- out of library.guis entirely, so the overlay stays visible
				-- independently of the menu toggle. Cleanup is handled manually in
				-- the Unload Menu button + S43 Script_Cleanup (both scan gethui for
				-- "S43MusicOverlay").
				local overlay_gui = Instance.new("ScreenGui")
				overlay_gui.Name = "S43MusicOverlay"
				overlay_gui.ResetOnSpawn = false
				overlay_gui.DisplayOrder = 999997
				overlay_gui.ZIndexBehavior = Enum.ZIndexBehavior.Global
				overlay_gui.IgnoreGuiInset = true
				overlay_gui.Enabled = false
				-- PlayerGui is the reliable visible layer. Some executors return a
				-- gethui object that accepts the GUI but never renders it, which made
				-- the toggle appear to work while the overlay stayed invisible.
				local overlay_parent
				pcall(function()
					local player = game:GetService("Players").LocalPlayer
					overlay_parent = player and (player:FindFirstChildOfClass("PlayerGui") or player:WaitForChild("PlayerGui", 5))
				end)
				if not overlay_parent then pcall(function() if gethui then overlay_parent = gethui() end end) end
				if not overlay_parent then overlay_parent = coregui end
				local parent_ok = pcall(function() overlay_gui.Parent = overlay_parent end)
				if not parent_ok or not overlay_gui.Parent then
					pcall(function() overlay_gui.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui") end)
				end
				-- stash in _G so the S43 Script_Cleanup can Destroy it directly (cloneref-safe:
				-- the stored ref is the same object regardless of which CoreGui/gethui ref the
				-- cleanup sees). The library's own Unload Menu also scans by name as a fallback.
				if _G then _G.__S43MusicOverlayGui = overlay_gui end

				local overlay_frame = Instance.new("Frame")
				overlay_frame.Name = ""
				-- A subtle panel makes the overlay identifiable even before a track and
				-- artwork have loaded; a fully transparent frame looked like no overlay.
				overlay_frame.BackgroundColor3 = Color3.fromRGB(15, 15, 22)
				overlay_frame.BackgroundTransparency = 0.2
				overlay_frame.BorderSizePixel = 0
				overlay_frame.Size = UDim2.new(0, 300, 0, 88)
				-- load saved position
				local ov_saved_pos = nil
				pcall(function()
					if readfile then
						local f = readfile("S43_music_overlay_pos.txt")
						if f and f ~= "" then
							local xs, ys = f:match("([^|]+)|([^|]+)")
							if xs and ys then ov_saved_pos = UDim2.new(0, tonumber(xs) or 20, 0, tonumber(ys) or -100) end
						end
					end
				end)
				overlay_frame.Position = ov_saved_pos or UDim2.new(0, 20, 1, -100)
				overlay_frame.Active = true
				overlay_frame.Visible = true
				overlay_frame.Parent = overlay_gui
				local function keep_overlay_on_screen()
					local camera = workspace.CurrentCamera
					if not camera then return end
					local viewport = camera.ViewportSize
					local absolute = overlay_frame.AbsolutePosition
					if absolute.X < 0 or absolute.Y < 0 or absolute.X + overlay_frame.AbsoluteSize.X > viewport.X or absolute.Y + overlay_frame.AbsoluteSize.Y > viewport.Y then
						overlay_frame.Position = UDim2.fromOffset(
							math.clamp(absolute.X, 0, math.max(0, viewport.X - overlay_frame.AbsoluteSize.X)),
							math.clamp(absolute.Y, 0, math.max(0, viewport.Y - overlay_frame.AbsoluteSize.Y))
						)
					end
				end
				task.spawn(function() task.wait() keep_overlay_on_screen() end)

				local overlay_art = Instance.new("ImageLabel")
				overlay_art.Name = ""
				overlay_art.Image = "rbxasset://textures/ui/GuiImagePlaceholder.png"
				overlay_art.BackgroundTransparency = 1
				overlay_art.Size = UDim2.new(0, 56, 0, 56)
				overlay_art.Position = UDim2.new(0, 8, 0, 16)
				overlay_art.Parent = overlay_frame

				local overlay_title = Instance.new("TextLabel")
				overlay_title.Name = ""
				overlay_title.Font = Enum.Font.Gotham
				overlay_title.TextColor3 = Color3.fromRGB(255, 255, 255)
				overlay_title.Text = "No track"
				overlay_title.BackgroundTransparency = 1
				overlay_title.TextStrokeTransparency = 0.4
				overlay_title.Position = UDim2.new(0, 72, 0, 13)
				overlay_title.Size = UDim2.new(1, -80, 0, 16)
				overlay_title.TextXAlignment = Enum.TextXAlignment.Left
				overlay_title.TextSize = 14
				overlay_title.Parent = overlay_frame

				local overlay_time = Instance.new("TextLabel")
				overlay_time.Name = ""
				overlay_time.Font = Enum.Font.Gotham
				overlay_time.TextColor3 = Color3.fromRGB(180, 180, 200)
				overlay_time.Text = "0:00 / 0:00"
				overlay_time.BackgroundTransparency = 1
				overlay_time.TextStrokeTransparency = 0.4
				overlay_time.Position = UDim2.new(0, 72, 0, 34)
				overlay_time.Size = UDim2.new(1, -80, 0, 14)
				overlay_time.TextXAlignment = Enum.TextXAlignment.Left
				overlay_time.TextSize = 11
				overlay_time.Parent = overlay_frame

				local overlay_bar_bg = Instance.new("Frame")
				overlay_bar_bg.Name = ""
				overlay_bar_bg.Position = UDim2.new(0, 72, 0, 57)
				overlay_bar_bg.Size = UDim2.new(1, -80, 0, 4)
				overlay_bar_bg.BorderSizePixel = 0
				overlay_bar_bg.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
				overlay_bar_bg.BackgroundTransparency = 0.2
				overlay_bar_bg.Parent = overlay_frame

				local overlay_bar_fill = Instance.new("Frame")
				overlay_bar_fill.Name = ""
				overlay_bar_fill.Size = UDim2.new(0, 0, 1, 0)
				overlay_bar_fill.BorderSizePixel = 0
				overlay_bar_fill.BackgroundColor3 = themes.preset.accent
				overlay_bar_fill.Parent = overlay_bar_bg
				-- Keep only the elapsed-time fill in sync with the menu accent. The
				-- overlay panel/background intentionally stays independent of themes.
				library:apply_theme(overlay_bar_fill, "accent", "BackgroundColor3")

				local function fmt_time(t)
					if not t or t <= 0 then return "0:00" end
					local m = math.floor(t / 60)
					local s = math.floor(t % 60)
					return m .. ":" .. (s < 10 and "0" or "") .. s
				end

				-- DRAG: make the overlay movable, save position on release
				local ov_dragging = false
				local ov_drag_start = nil
				local ov_frame_start = nil
				overlay_library:connection(frame.InputBegan, function(input)
					if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
						ov_dragging = true
						ov_drag_start = input.Position
						ov_frame_start = overlay_frame.Position
					end
				end)
				library:connection(overlay_frame.InputChanged, function(input)
					if ov_dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
						local delta = input.Position - ov_drag_start
						overlay_frame.Position = UDim2.new(ov_frame_start.X.Scale, ov_frame_start.X.Offset + delta.X, ov_frame_start.Y.Scale, ov_frame_start.Y.Offset + delta.Y)
					end
				end)
				overlay_library:connection(frame.InputEnded, function(input)
					if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
						ov_dragging = false
						-- save position to file
						pcall(function()
							if writefile then
								local p = overlay_frame.Position
								writefile("S43_music_overlay_pos.txt", tostring(p.X.Offset) .. "|" .. tostring(p.Y.Offset))
							end
						end)
					end
				end)

				-- store ref so music_player can push album art to the overlay
				library._music_overlay = {
					art = overlay_art,
					title = overlay_title,
					time = overlay_time,
					bar_fill = overlay_bar_fill,
					gui = overlay_gui,
				}

				-- Both the floating overlay and the in-panel player read the same
				-- timeline function. Spotify is preferred while Spotify Sync is on;
				-- otherwise the normal Roblox Sound is displayed.
				local overlay_conn
				local function refresh_overlay()
					local pos, len, source = 0, 0, "none"
					if library._music_get_timeline then
						pos, len, source = library._music_get_timeline()
					end
					if source == "spotify" then
						local track = library._spotify_track or {}
						local trackName = (track.song or "Spotify") .. (track.isAd and " (Ad)" or "")
						overlay_title.Text = (track.isPlaying and trackName) or ("Paused: " .. trackName)
						if library._music_art_label and library._music_art_label.Image ~= "rbxasset://textures/ui/GuiImagePlaceholder.png" then
							overlay_art.Image = library._music_art_label.Image
						end
					elseif source == "sound" then
						local snd = library._music_sound
						overlay_title.Text = (library._music_title_label and library._music_title_label.Text) or (snd and snd.Name) or "Playing"
						if library._music_art_label and library._music_art_label.Image ~= "rbxasset://textures/ui/GuiImagePlaceholder.png" then
							overlay_art.Image = library._music_art_label.Image
						end
					else
						overlay_title.Text = "No track loaded"
					end
					overlay_time.Text = fmt_time(pos) .. " / " .. fmt_time(len)
					overlay_bar_fill.Size = dim2((len > 0 and math.clamp(pos / len, 0, 1) or 0), 0, 1, 0)
				end
				library._music_overlay_update = refresh_overlay
				local function start_overlay_sync()
					if not overlay_gui.Parent then
						pcall(function() overlay_gui.Parent = overlay_parent or coregui end)
					end
					overlay_gui.Enabled = true
					task.spawn(function() task.wait() keep_overlay_on_screen() end)
					if overlay_conn then overlay_conn:Disconnect() end
					overlay_conn = library:connection(run.Heartbeat, refresh_overlay)
					refresh_overlay()
				end
				library._show_music_overlay = start_overlay_sync
				section:toggle({name = "Music Overlay", flag = "music_overlay", default = false, callback = function(bool)
					overlay_gui.Enabled = bool
					if bool then
						start_overlay_sync()
					else
						if overlay_conn then overlay_conn:Disconnect() overlay_conn = nil end
					end
				end})
				section:toggle({name = "Overlay Background Invisible", flag = "music_overlay_background_invisible", default = false, callback = function(bool)
					overlay_frame.BackgroundTransparency = bool and 1 or 0.2
				end})
			--

			-- cfg holder
				local holder = library:panel({
					name = "Configurations",
					size = dim2(0, 324, 0, 410),
					position = dim2(0, items.main_holder.AbsolutePosition.X + items.main_holder.AbsoluteSize.X + 2, 0, items.main_holder.AbsolutePosition.Y),
					image = "rbxassetid://105199726008012",
				}) 

				local items = holder.items

				local function sanitize_config_name(name)
					name = tostring(name or ""):match("^%s*(.-)%s*$")
					if name == "" or #name > 64 or name:find("[\\/:*?\"<>|]") or name:find("%.%.", 1, true) then
						return nil
					end
					return name
				end

				local function config_path(name)
					local safe_name = sanitize_config_name(name)
					return safe_name and (library.directory .. "/configs/" .. safe_name .. ".cfg") or nil, safe_name
				end

				local function notify_config_error(message)
					library:notification({text = message, time = 3})
				end

				getgenv().load_config = function(name)
					local path = config_path(name)
					if not path or type(readfile) ~= "function" then return false end
					local ok, data = pcall(readfile, path)
					if not ok then return false end
					return library:load_config(data)
				end

				local column = setmetatable(items, library):column()
				local section = column:section({name = "Options"})
					section:dropdown({name = "Notification Side", items = {"Right", "Left"}, default = "Right", flag = "notification_side", callback = function(text)
						library.notification_side = text
					end})
					config_holder = section:list({flag = "config_name_list"})
					section:textbox({flag = "config_name_text_box"})
					section:button_holder({})
					section:button({name = "Create", callback = function()
						local path, name = config_path(flags["config_name_text_box"])
						if not path or type(writefile) ~= "function" then return notify_config_error("Enter a valid config name") end
						local ok = pcall(writefile, path, library:get_config())
						if not ok then return notify_config_error("Could not create config") end
						library:config_list_update()
						library:notification({text = "Created Config: " .. name, time = 3})
					end})
					section:button({name = "Delete", callback = function()
						local path, name = config_path(flags["config_name_list"])
						if not path or type(delfile) ~= "function" then return notify_config_error("Select a config first") end
						local ok = pcall(delfile, path)
						if not ok then return notify_config_error("Could not delete config") end
						library:config_list_update()
						library:notification({text = "Deleted Config: " .. name, time = 3})
					end})
					section:button({name = "Rename", callback = function()
						local old_path, old_name = config_path(flags["config_name_list"])
						local new_path, new_name = config_path(flags["config_name_text_box"])
						if not old_path or not new_path or type(readfile) ~= "function" or type(writefile) ~= "function" or type(delfile) ~= "function" then
							return notify_config_error("Select a config and enter a valid name")
						end
						local read_ok, data = pcall(readfile, old_path)
						if not read_ok then return notify_config_error("Could not read selected config") end
						local write_ok = pcall(writefile, new_path, data)
						if not write_ok then return notify_config_error("Could not rename config") end
						pcall(delfile, old_path)
						library:config_list_update()
						library:notification({text = "Renamed Config: " .. old_name .. " -> " .. new_name, time = 3})
					end})
					section:button_holder({})
					section:button({name = "Load", callback = function()
						local path, name = config_path(flags["config_name_list"])
						if not path or type(readfile) ~= "function" then return notify_config_error("Select a config first") end
						local read_ok, data = pcall(readfile, path)
						if not read_ok then return notify_config_error("Could not read config") end
						local loaded, message = library:load_config(data)
						if not loaded then return notify_config_error(message) end
						library:notification({text = "Loaded Config: " .. name, time = 3})
					end})
					section:button({name = "Save", callback = function()
						local path, name = config_path(flags["config_name_list"])
						if not path or type(writefile) ~= "function" then return notify_config_error("Select a config first") end
						local ok = pcall(writefile, path, library:get_config())
						if not ok then return notify_config_error("Could not save config") end
						library:config_list_update()
						library:notification({text = "Saved Config: " .. name, time = 3})
					end})
					section:button_holder({})
					section:button({name = "Refresh Configs", callback = function()
						library:config_list_update()
					end})
					section:button_holder({})
					section:button({name = "Unload Config", callback = function()
						library:load_config(library.old_config)
					end})
					section:button({name = "Unload Menu", callback = function()
						-- A bad/missing old config must never abort teardown.
						pcall(function()
							if library.old_config then library:load_config(library.old_config) end
						end)

						-- A consumer such as Site 43 owns more than the library itself, so
						-- let its master lifecycle restore hooks, cursor state and external
						-- overlays. Standalone Atlanta still uses its tracked unload method.
						local master_unload = getgenv and getgenv().__S43MasterUnload
						if type(master_unload) == "function" then
							pcall(master_unload)
						end

						-- Always finish the library-local teardown too. This is idempotent
						-- when the master already called it and is the fallback when it was
						-- unavailable, locked, or raised inside an executor primitive.
						pcall(function() library:unload() end)
						pcall(function() blur:Destroy() end)
						pcall(function()
							if getgenv and getgenv().__S43LeftLogo then
								getgenv().__S43LeftLogo:Destroy()
								getgenv().__S43LeftLogo = nil
							end
						end)
						pcall(function()
							if _G and _G.__S43MusicOverlayGui then
								_G.__S43MusicOverlayGui:Destroy()
								_G.__S43MusicOverlayGui = nil
							end
						end)
						pcall(function()
							uis.MouseBehavior = Enum.MouseBehavior.Default
							uis.MouseIconEnabled = true
						end)
					end})
			--

			-- esp preview
				local holder = library:panel({
					name = "ESP Preview", 
					anchor_point = vec2(0, 0),
					size = dim2(0, 300, 0, 325),
					position = dim2(0, style.items.main_holder.AbsolutePosition.X, 0, style.items.main_holder.AbsolutePosition.Y + style.items.main_holder.AbsoluteSize.Y + 2),
					image = "rbxassetid://77684377836328",
				})  
				
				local items = holder.items
				
				local column = setmetatable(items, library):column() 
				window.esp_section = column:section({name = "Main"})
			--  

			-- playerlist 
				local holder = library:panel({
					name = "Playerlist", 
					anchor_point = vec2(0, 0),
					size = dim2(0, 529, 0, 445),
					position = dim2(0, main_window.items.main_holder.AbsolutePosition.X - 531, 0, main_window.items.main_holder.AbsolutePosition.Y),
					image = "rbxassetid://107070078834415",
				})  
				
				local items = holder.items

				local column = setmetatable(items, library):column() 
				local section = column:section({name = "Playerlist"})
				local playerlist = section:playerlist({})
			--

			-- music player (its own floating panel + dock icon, like Configurations/Playerlist)
				local music_holder = library:panel({
					name = "Music",
					anchor_point = vec2(0, 0),
					size = dim2(0, 300, 0, 210),
					position = dim2(0, holder.items.main_holder.AbsolutePosition.X, 0, holder.items.main_holder.AbsolutePosition.Y + holder.items.main_holder.AbsoluteSize.Y + 2),
					image = "" -- no asset dependency, a vector note icon is drawn below instead
				})

				-- draw a small quarter-note icon (no image asset needed, so it always renders correctly)
				do
					music_holder.items.Icon.Visible = false
					local icon_parent = music_holder.items.Icon.Parent

					local note_head = library:create("Frame", {
						Parent = icon_parent,
						Name = "",
						AnchorPoint = vec2(0, 1),
						Position = dim2(0.1, 0, 1, 0),
						Size = dim2(0.55, 0, 0.4, 0),
						BorderSizePixel = 0,
						BackgroundColor3 = themes.preset.accent
					}) library:apply_theme(note_head, "accent", "BackgroundColor3")
					library:create("UICorner", {Parent = note_head, CornerRadius = dim(1, 0)})

					local note_stem = library:create("Frame", {
						Parent = icon_parent,
						Name = "",
						AnchorPoint = vec2(1, 1),
						Position = dim2(0.65, 0, 1, 0),
						Size = dim2(0, 2, 0.95, 0),
						BorderSizePixel = 0,
						BackgroundColor3 = themes.preset.accent
					}) library:apply_theme(note_stem, "accent", "BackgroundColor3")

					local note_flag = library:create("Frame", {
						Parent = icon_parent,
						Name = "",
						AnchorPoint = vec2(0, 1),
						Position = dim2(0.65, 0, 0.3, 0),
						Size = dim2(0.3, 0, 0, 2),
						Rotation = 35,
						BorderSizePixel = 0,
						BackgroundColor3 = themes.preset.accent
					}) library:apply_theme(note_flag, "accent", "BackgroundColor3")

					-- items.Icon's ImageColor3 dims/brightens on open/close (see the
					-- sgui Enabled connection in library:panel) — these plain Frames
					-- need the same treatment or the icon looks permanently "active".
					local function sync_note_color()
						local color = music_holder.items.sgui.Enabled and themes.preset.accent or themes.preset.inline
						note_head.BackgroundColor3 = color
						note_stem.BackgroundColor3 = color
						note_flag.BackgroundColor3 = color
					end
					library:connection(music_holder.items.sgui:GetPropertyChangedSignal("Enabled"), sync_note_color)
					sync_note_color()
				end

				local music_items = music_holder.items
				local music_column = setmetatable(music_items, library):column()
				window.music_section = music_column:section({name = "Music"})
			--

			-- lock the dock's screen position now that every icon has been added and it has its final width
			dock_outline.Position = dim2(0, dock_outline.AbsolutePosition.X, 0, dock_outline.AbsolutePosition.Y)
			dock_outline.AnchorPoint = vec2(0, 0)

			return setmetatable(window, library)
		end

		function library:watermark(options) 
			local cfg = {
				default = options.text or options.default or os.date('drain.lol | %b %d %Y | %H:%M')
			}

			local watermark_outline = library:create("Frame", {
				Parent = sgui,
				Name = "",
				BorderColor3 = rgb(0, 0, 0),
				AnchorPoint = vec2(1, 1),
				Position = dim2(1, -20, 0, 20),
				Size = dim2(0, 0, 0, 24),
				BorderSizePixel = 0,
				AutomaticSize = Enum.AutomaticSize.X,
				BackgroundColor3 = themes.preset.outline
			}) library:apply_theme(watermark_outline, "outline", "BackgroundColor3") 
			watermark_outline.Position = dim_offset(watermark_outline.AbsolutePosition.X, watermark_outline.AbsolutePosition.Y)
			library:draggify(watermark_outline)

			local watermark_inline = library:create("Frame", {
				Parent = watermark_outline,
				Name = "",
				Position = dim2(0, 1, 0, 1),
				BorderColor3 = rgb(0, 0, 0),
				Size = dim2(1, -2, 1, -2),
				BorderSizePixel = 0,
				BackgroundColor3 = themes.preset.inline
			}) library:apply_theme(watermark_inline, "inline", "BackgroundColor3") 
			
			local watermark_background = library:create("Frame", {
				Parent = watermark_inline,
				Name = "",
				Position = dim2(0, 1, 0, 1),
				BorderColor3 = rgb(0, 0, 0),
				Size = dim2(1, -2, 1, -2),
				BorderSizePixel = 0,
				BackgroundColor3 = rgb(255, 255, 255)
			})
			
			local UIGradient = library:create("UIGradient", {
				Parent = watermark_background,
				Name = "",
				Rotation = 90,
				Color = rgbseq{
					rgbkey(0, rgb(41, 41, 55)),
					rgbkey(1, rgb(35, 35, 47))
				}
			}) library:apply_theme(UIGradient, "contrast", "Color") 
			
			local text = library:create("TextLabel", {
				Parent = watermark_background,
				Name = "",
				FontFace = library.font,
				TextColor3 = themes.preset.text,
				BorderColor3 = rgb(0, 0, 0),
				Text = "  drain.lol | Beta | Aug 29 2024 | 07:29:00  ",
				Size = dim2(0, 0, 1, 0),
				BackgroundTransparency = 1,
				Position = dim2(0, -1, 0, 1),
				BorderSizePixel = 0,
				AutomaticSize = Enum.AutomaticSize.X,
				TextSize = 12,
				BackgroundColor3 = rgb(255, 255, 255)
			})
			
			library:create("UIStroke", {
				Parent = text,
				Name = "",
				LineJoinMode = Enum.LineJoinMode.Miter
			})
			
			local accent = library:create("Frame", {
				Parent = watermark_outline,
				Name = "",
				Position = dim2(0, 2, 0, 2),
				BorderColor3 = rgb(0, 0, 0),
				Size = dim2(1, -4, 0, 2),
				BorderSizePixel = 0,
				BackgroundColor3 = themes.preset.accent
			}) library:apply_theme(accent, "accent", "BackgroundColor3") 
			
			local UIGradient = library:create("UIGradient", {
				Parent = accent,
				Name = "",
				Rotation = 90,
				Color = rgbseq{
					rgbkey(0, rgb(255, 255, 255)),
					rgbkey(1, rgb(167, 167, 167))
				}
			})
			
			-- base text (from change_text) and the FPS/Ping suffix are tracked separately
			-- and composed together, so this loop never fights a caller's own change_text loop
			cfg.base_text = cfg.default
			cfg.stats_suffix = ""

			local function repaint()
				text.Text = "  ".. cfg.base_text .. cfg.stats_suffix .."  "
			end

			function cfg.change_text(input)
				cfg.base_text = input
				repaint()
			end

			function cfg.set_visible(bool)
				watermark_outline.Visible = bool
			end

			function cfg.set_stats_visible(bool)
				cfg.stats_suffix = ""
				repaint()
				cfg.stats_enabled = bool
			end

			-- FPS + ping suffix, refreshed twice a second (opt-in via options.stats)
			cfg.stats_enabled = options.stats or false
			local stats_elapsed = 0
			library:connection(run.Heartbeat, function(dt)
				if not cfg.stats_enabled then return end

				stats_elapsed = stats_elapsed + dt
				if stats_elapsed < 0.5 then return end
				stats_elapsed = 0

				local fps = dt > 0 and round(1 / dt) or 0
				local ping = 0
				local ping_ok, ping_result = pcall(function()
					return stats.Network.ServerStatsItem["Data Ping"]:GetValue()
				end)
				if ping_ok then ping = round(ping_result) end

				cfg.stats_suffix = string.format(" | FPS: %d | Ping: %dms", fps, ping)
				repaint()
			end)

			cfg.change_text(cfg.default)

			return cfg

		end

		function library:esp_preview(properties)
			local cfg = {items = {}, rotation = 0; objects = {}; player = properties.player or lp; dragging = false; frame_offset_y = 0; distance = 6; zoom = 1}

			-- esp_preview can be used standalone (no matching Enabled/Names/Box_Color/etc
			-- flags registered elsewhere) so every flag read falls back to a sane default
			-- instead of indexing nil and crashing preview construction. A caller whose
			-- own flag names don't match this library's (e.g. a shim with its own
			-- "ESPEnabled"/"ESPBox" naming) can instead push live values directly via
			-- cfg.set_state({Enabled=true, Boxes=true, Box_Color=Color3...}) -- those
			-- override the flags/default lookup entirely once set.
			cfg.overrides = nil
			local function fget(name, default)
				if cfg.overrides and cfg.overrides[name] ~= nil then return cfg.overrides[name] end
				local f = flags[name]
				if f == nil then return default end
				return f
			end
			local function fcolor(name, default)
				if cfg.overrides and cfg.overrides[name] ~= nil then return cfg.overrides[name] end
				local f = flags[name]
				return (type(f) == "table" and f.Color) or default
			end

			local function compute_frame(char)
				local root = char.PrimaryPart or char:FindFirstChild("HumanoidRootPart")
				if not root then return 0, 6 end

				local ok, bbox_cf, bbox_size = pcall(function() return char:GetBoundingBox() end)
				if not ok then return 0, 6 end

				local offset_y = bbox_cf.Position.Y - root.Position.Y
				local dist = clamp(bbox_size.Y * 1.3, 6, 14)
				return offset_y, dist
			end

			cfg.player.Character.Archivable = true
			local character = cfg.player.Character:Clone()
			character.Animate:Destroy()
			cfg.frame_offset_y, cfg.distance = compute_frame(character)

			-- Parented to library.cache (not the character) so it survives
			-- set_player() swapping/destroying the cloned character -- only
			-- Adornee needs to be repointed there, not this Highlight itself.
			local chams_highlight = library:create("Highlight", {
				Parent = library.cache;
				Adornee = character;
				FillTransparency = 0;
				OutlineTransparency = 1;
				Enabled = false;
			})

			-- China Hat preview: a real Part+SpecialMesh (unlike Highlight, this
			-- DOES render in a ViewportFrame), positioned above the clone's head.
			-- Declared before apply_chams_tint so that closure can skip it by
			-- identity (it's a BasePart under `character` once shown, and the
			-- tint loop would otherwise repaint/attribute-pollute it too).
			local china_hat = library:create("Part", {
				Parent = library.cache;
				Name = "\0";
				Size = vec3(0.2, 1.6, 0.2);
				Anchored = false;
				CanCollide = false;
				CanQuery = false;
				CanTouch = false;
				Color = rgb(255, 0, 0);
				Material = Enum.Material.Neon;
			})
			local china_hat_mesh = library:create("SpecialMesh", {
				Parent = china_hat;
				MeshType = Enum.MeshType.FileMesh;
				MeshId = "rbxassetid://1033714";
				Scale = vec3(2, 0.8, 2);
			})

			-- Highlight instances don't render inside ViewportFrame (a platform
			-- limitation, not a config bug) -- so Chams needs a second, real
			-- technique for the preview: tint the clone's parts directly.
			-- Original colors are stashed via attribute so toggling off restores them.
			local function apply_chams_tint(on, color)
				for _, part in character:GetDescendants() do
					if part:IsA("BasePart") and part ~= china_hat then
						if on then
							if part:GetAttribute("_chamsOrigColor") == nil then
								part:SetAttribute("_chamsOrigColor", part.Color)
							end
							part.Color = color
							part.Material = Enum.Material.Neon
						else
							local orig = part:GetAttribute("_chamsOrigColor")
							if orig then part.Color = orig; part:SetAttribute("_chamsOrigColor", nil) end
							part.Material = Enum.Material.SmoothPlastic
						end
					end
				end
			end

			local function update_china_hat(on, color)
				local head = character:FindFirstChild("Head")
				if on and head then
					china_hat.Parent = character
					china_hat.Color = color
					china_hat.CFrame = head.CFrame * cfr(0, 1, 0)
				else
					china_hat.Parent = library.cache
				end
			end

			-- Walk/Stand/Jump animation preview -- the clone's own "Animate"
			-- script is destroyed on creation (it fights the manual rotate loop
			-- above), so these are loaded straight onto the clone's Animator.
			-- R15 and R6 are different skeletons with different joint names --
			-- an R15 animation loaded onto an R6 rig (or vice versa) reports
			-- IsPlaying=true and TimePosition ticking forward like normal, but
			-- silently applies zero poses since none of its joint names exist
			-- on the rig, so nothing visibly moves. Confirmed live: TimePosition
			-- advanced but a limb's position relative to the root never changed.
			local ANIM_IDS_R15 = {
				Stand = "rbxassetid://507766388",
				Walk = "rbxassetid://913402848",
				Jump = "rbxassetid://507765000",
			}
			local ANIM_IDS_R6 = {
				Stand = "rbxassetid://180435571",
				Walk = "rbxassetid://180426354",
				Jump = "rbxassetid://125750702",
			}
			cfg.current_anim_kind = "Stand"
			local current_anim_track
			local function play_animation(kind)
				cfg.current_anim_kind = kind
				local humanoid = character:FindFirstChildOfClass("Humanoid")
				local is_r15 = character:FindFirstChild("UpperTorso") ~= nil
				local id = (is_r15 and ANIM_IDS_R15 or ANIM_IDS_R6)[kind]
				if not humanoid or not id then return end
				local animator = humanoid:FindFirstChildOfClass("Animator") or library:create("Animator", {Parent = humanoid})
				if current_anim_track then
					pcall(function() current_anim_track:Stop(0) end)
					current_anim_track = nil
				end
				local anim = Instance.new("Animation")
				anim.AnimationId = id
				local ok, track = pcall(function() return animator:LoadAnimation(anim) end)
				if ok and track then
					track.Looped = true
					track:Play()
					current_anim_track = track
				end
			end
			cfg.set_animation = play_animation

			local items = cfg.items; do
				items.viewportframe = library:create( "ViewportFrame" , {
					Parent = self.holder;
					BackgroundTransparency = 1;
					Size = dim2(1, 0, 0, 220);
					BorderColor3 = rgb(0, 0, 0);
					ZIndex = 1;
					Position = dim2(0, 0, 0, 10);
					BorderSizePixel = 0;
					BackgroundColor3 = rgb(255, 255, 255)
				});

				items.camera = library:create( "Camera" , {
					FieldOfView = 70.00022888183594;
					CameraType = Enum.CameraType.Scriptable;
					Parent = ws;
					Name = "\0"
				});

				items.viewportframe.CurrentCamera = items.camera -- sick
				-- A ViewportFrame's contents are otherwise just a static render
				-- snapshot -- AnimationTracks report IsPlaying=true but never
				-- actually advance (TimePosition stays 0) unless the rig lives
				-- inside a WorldModel, which gets real per-frame simulation.
				items.world_model = library:create("WorldModel", {Parent = items.viewportframe})
				character.Parent = items.world_model
				-- The character used to be what orbited (rotated in place every
				-- frame via SetPrimaryPartCFrame) with a static camera -- but
				-- that rigid whole-model transform fights a Motor6D-driven
				-- animation for control of the same parts every frame, so an
				-- AnimationTrack could report itself as playing/advancing while
				-- never visibly moving. The camera orbits a now-static character
				-- instead, leaving the rig free for the animation system.
				character:SetPrimaryPartCFrame(cfr(0, 1 - cfg.frame_offset_y, 0))

				-- drag to rotate (mouse or touch), pauses auto-spin while held
				local drag_start_x = 0
				items.viewportlibrary:connection(frame.InputBegan, function(input)
					if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
						cfg.dragging = true
						drag_start_x = input.Position.X
					end
				end)

				library:connection(items.viewportframe.InputChanged, function(input)
					if cfg.dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
						cfg.rotation = cfg.rotation - (input.Position.X - drag_start_x) * 0.5
						drag_start_x = input.Position.X
					elseif input.UserInputType == Enum.UserInputType.MouseWheel then
						cfg.zoom = clamp(cfg.zoom - input.Position.Z * 0.1, 0.5, 2.5)
					end
				end)

				items.viewportlibrary:connection(frame.InputEnded, function(input)
					if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
						cfg.dragging = false
					end
				end)

				-- The panel's own content lives in a ScrollingFrame, which by
				-- default also consumes MouseWheel to scroll its canvas --
				-- fighting our own zoom handler for the same scroll gesture.
				-- Disabling it only while the cursor is over the viewport
				-- leaves normal panel scrolling untouched everywhere else.
				do
					local scroll_ancestor = items.viewportframe.Parent
					while scroll_ancestor and not scroll_ancestor:IsA("ScrollingFrame") do
						scroll_ancestor = scroll_ancestor.Parent
					end
					if scroll_ancestor then
						library:connection(items.viewportframe.MouseEnter, function() scroll_ancestor.ScrollingEnabled = false end)
						library:connection(items.viewportframe.MouseLeave, function() scroll_ancestor.ScrollingEnabled = true end)
					end
				end

				library:connection(run.RenderStepped, function()
					task.wait()
					if not cfg.dragging then
						cfg.rotation += 0.5
					end
					local charPos = Vector3.new(0, 1 - cfg.frame_offset_y, 0)
					local camPos = charPos + (angle(0, math.rad(cfg.rotation), 0) * Vector3.new(0, 0, -cfg.distance * cfg.zoom))
					items.camera.CFrame = cfr(camPos, charPos)
						-- Skeleton preview: keep bones in the WorldModel permanently and hide
						-- them with Transparency. Moving an instance back to library.cache after
						-- the preview is destroyed causes Roblox's "Parent property is locked"
						-- error from this RenderStepped callback.
						local function new_skeleton_bone()
							return library:create("Part", {
								Parent = items.world_model; Name = "\0";
								Anchored = true; CanCollide = false; CanQuery = false; CanTouch = false;
								Material = Enum.Material.Neon; Color = rgb(255, 255, 255);
								Size = vec3(0.12, 0.12, 1); Transparency = 1;
							})
						end
						if not cfg._skel then
							cfg._skel = {}
							cfg._skel_pairs = { {"Head", "Torso"}, {"Torso", "Left Arm"}, {"Torso", "Right Arm"}, {"Torso", "Left Leg"}, {"Torso", "Right Leg"} }
							for i = 1, #cfg._skel_pairs do cfg._skel[i] = new_skeleton_bone() end
						end
						do
							local show = fget("Skeleton", false)
							local color = fcolor("Skeleton_Color", rgb(255, 255, 255))
							for i, pr in ipairs(cfg._skel_pairs) do
								local a, b = character:FindFirstChild(pr[1]), character:FindFirstChild(pr[2])
							local bone = cfg._skel[i]
							-- An unload may have destroyed the old preview parts while this
							-- callback is finishing. Recreate the one invalid bone instead of
							-- attempting to re-parent a destroyed/locked instance.
							local read_ok, parent = bone and pcall(function() return bone.Parent end)
							local valid = read_ok and parent ~= nil
							if not valid then
								bone = new_skeleton_bone()
								cfg._skel[i] = bone
							end
							if show and a and b then
								local pa, pb = a.Position, b.Position
								bone.Size = vec3(0.12, 0.12, (pb - pa).Magnitude)
								bone.CFrame = cfr((pa + pb) / 2, pb)
								bone.Color = color
								bone.Transparency = 0
							else
								bone.Transparency = 1
							end
							end
						end
				end)

				play_animation(cfg.current_anim_kind)
			end

			local objects = cfg.objects; do 
				objects[ "holder" ] = library:create( "Frame" , {
					Parent = items.viewportframe;
					Name = "\0";
					BackgroundTransparency = 1;
					Position = dim2(0.5, 0, 0.5, 10);
					BorderColor3 = rgb(0, 0, 0);
					Size = dim2(0, 135, 0, 190);
					BorderSizePixel = 0;
					AnchorPoint = vec2(0.5, 0.5);
					BackgroundColor3 = rgb(255, 255, 255)
				});
				
				objects[ "box_outline" ] = library:create( "UIStroke" , {
					Parent = library.cache;
					LineJoinMode = Enum.LineJoinMode.Miter
				});
				
				objects[ "name" ] = library:create( "TextLabel" , {
					FontFace = library.font;
					Parent = library.cache;
					TextColor3 = fcolor("Name_Color", rgb(255, 255, 255));
					BorderColor3 = rgb(0, 0, 0);
					Text = string.format("%s (@%s)", cfg.player.DisplayName, cfg.player.Name);
					Name = "\0";
					TextStrokeTransparency = 0;
					AnchorPoint = vec2(0, 1);
					Size = dim2(1, 0, 0, 0);
					BackgroundTransparency = 1;
					Position = dim2(0, 0, 0, -5);
					BorderSizePixel = 0;
					AutomaticSize = Enum.AutomaticSize.Y;
					TextSize = 12;
				});

				-- Staff rank tag: sits above the name, same as the in-world ESP. The name label
				-- is AnchorPoint(0,1) at y=-5 and ~14px tall, so -21 clears it.
				objects[ "staff_tag" ] = library:create( "TextLabel" , {
					FontFace = library.font;
					Parent = library.cache;
					TextColor3 = rgb(255, 0, 0);
					BorderColor3 = rgb(0, 0, 0);
					Text = "[STAFF] Moderator";
					Name = "\0";
					TextStrokeTransparency = 0;
					AnchorPoint = vec2(0, 1);
					Size = dim2(1, 0, 0, 0);
					BackgroundTransparency = 1;
					Position = dim2(0, 0, 0, -21);
					BorderSizePixel = 0;
					AutomaticSize = Enum.AutomaticSize.Y;
					TextSize = 12;
				});

				-- Tracer: in-world it runs from the bottom of the screen to the target, so in the
				-- preview it runs from the bottom of the VIEWPORT to the box. Length/x-offset are
				-- recomputed per frame in change_health (the box moves as the clone animates).
				objects[ "tracer" ] = library:create( "Frame" , {
					Parent = library.cache;
					Name = "\0";
					AnchorPoint = vec2(0.5, 1);
					Position = dim2(0.5, 0, 1, 0);
					Size = dim2(0, 1, 0, 0);
					BorderSizePixel = 0;
					BackgroundColor3 = rgb(255, 255, 255);
				});

				objects[ "box_handler" ] = library:create( "Frame" , {
					Parent = library.cache;
					Name = "\0";
					BackgroundTransparency = 1;
					Position = dim2(0, 1, 0, 1);
					BorderColor3 = rgb(0, 0, 0);
					Size = dim2(1, -2, 1, -2);
					BorderSizePixel = 0;
					BackgroundColor3 = rgb(255, 255, 255)
				});
				
				objects[ "box_color" ] = library:create( "UIStroke" , {
					Color = rgb(255, 255, 255);
					LineJoinMode = Enum.LineJoinMode.Miter;
					Name = "\0";
					Parent = objects[ "box_handler" ]
				});
				
				objects[ "outline" ] = library:create( "Frame" , {
					Parent = objects[ "box_handler" ];
					Name = "\0";
					BackgroundTransparency = 1;
					Position = dim2(0, 1, 0, 1);
					BorderColor3 = rgb(0, 0, 0);
					Size = dim2(1, -2, 1, -2);
					BorderSizePixel = 0;
					BackgroundColor3 = rgb(255, 255, 255)
				});
				
				library:create( "UIStroke" , {
					Parent = objects[ "outline" ];
					LineJoinMode = Enum.LineJoinMode.Miter
				});  
				
				-- Corner Boxes
					objects[ "corners" ] = library:create( "Frame" , {
						Visible = true;
						BorderColor3 = rgb(0, 0, 0);
						Parent = library.cache;
						BackgroundTransparency = 1;
						Position = dim2(0, -1, 0, 2);
						Name = "\0";
						Size = dim2(1, 0, 1, 0);
						BorderSizePixel = 0;
						BackgroundColor3 = rgb(255, 255, 255)
					});

					objects[ "1" ] = library:create( "Frame" , {
						Parent = objects[ "corners" ];
						Name = "line";
						Position = dim2(0, 0, 0, -2);
						BorderColor3 = rgb(0, 0, 0);
						Size = dim2(0.4, 0, 0, 3);
						BorderSizePixel = 0;
						BackgroundColor3 = rgb(0, 0, 0)
					});
					
					library:create( "Frame" , {
						Parent = objects[ "1" ];
						Position = dim2(0, 1, 0, 1);
						BorderColor3 = rgb(0, 0, 0);
						Size = dim2(1, -2, 1, -2);
						BorderSizePixel = 0;
						BackgroundColor3 = fcolor("Box_Color", rgb(255, 0, 0))
					});
					
					objects[ "2" ] = library:create( "Frame" , {
						Parent = objects[ "corners" ];
						Name = "line";
						Position = dim2(0, 0, 0, 1);
						BorderColor3 = rgb(0, 0, 0);
						Size = dim2(0, 3, 0.25, 0);
						BorderSizePixel = 0;
						BackgroundColor3 = rgb(0, 0, 0)
					});
					
					library:create( "Frame" , {
						Parent = objects[ "2" ];
						Position = dim2(0, 1, 0, -2);
						BorderColor3 = rgb(0, 0, 0);
						Size = dim2(1, -2, 1, 1);
						BorderSizePixel = 0;
						BackgroundColor3 = fcolor("Box_Color", rgb(255, 0, 0))
					});
					
					objects[ "3" ] = library:create( "Frame" , {
						AnchorPoint = vec2(1, 0);
						Parent = objects[ "corners" ];
						Name = "line";
						Position = dim2(1, 0, 0, -2);
						BorderColor3 = rgb(0, 0, 0);
						Size = dim2(0.4, 0, 0, 3);
						BorderSizePixel = 0;
						BackgroundColor3 = rgb(0, 0, 0)
					});
					
					library:create( "Frame" , {
						Parent = objects[ "3" ];
						Position = dim2(0, 1, 0, 1);
						BorderColor3 = rgb(0, 0, 0);
						Size = dim2(1, -2, 1, -2);
						BorderSizePixel = 0;
						BackgroundColor3 = fcolor("Box_Color", rgb(255, 0, 0))
					});
					
					objects[ "4" ] = library:create( "Frame" , {
						AnchorPoint = vec2(1, 0);
						Parent = objects[ "corners" ];
						Name = "line";
						Position = dim2(1, 0, 0, 1);
						BorderColor3 = rgb(0, 0, 0);
						Size = dim2(0, 3, 0.25, 0);
						BorderSizePixel = 0;
						BackgroundColor3 = rgb(0, 0, 0)
					});
					
					library:create( "Frame" , {
						Parent = objects[ "4" ];
						Position = dim2(0, 1, 0, -2);
						BorderColor3 = rgb(0, 0, 0);
						Size = dim2(1, -2, 1, 1);
						BorderSizePixel = 0;
						BackgroundColor3 = fcolor("Box_Color", rgb(255, 0, 0))
					});
					
					objects[ "5" ] = library:create( "Frame" , {
						AnchorPoint = vec2(0, 1);
						Parent = objects[ "corners" ];
						Name = "line";
						Position = dim2(0, -1, 1, -2);
						BorderColor3 = rgb(0, 0, 0);
						Size = dim2(0.4, 0, 0, 3);
						BorderSizePixel = 0;
						BackgroundColor3 = rgb(0, 0, 0)
					});
					
					library:create( "Frame" , {
						Parent = objects[ "5" ];
						Position = dim2(0, 1, 0, 1);
						BorderColor3 = rgb(0, 0, 0);
						Size = dim2(1, -2, 1, -2);
						BorderSizePixel = 0;
						BackgroundColor3 = fcolor("Box_Color", rgb(255, 0, 0))
					});
					
					objects[ "6" ] = library:create( "Frame" , {
						BorderColor3 = rgb(0, 0, 0);
						Rotation = 180;
						Parent = objects[ "corners" ];
						Name = "line";
						Position = dim2(0, 0, 1, -4);
						AnchorPoint = vec2(0, 1);
						Size = dim2(0, 3, 0.25, 1);
						BorderSizePixel = 0;
						BackgroundColor3 = rgb(0, 0, 0)
					});
					
					library:create( "Frame" , {
						Parent = objects[ "6" ];
						Position = dim2(0, 1, 0, -2);
						BorderColor3 = rgb(0, 0, 0);
						Size = dim2(1, -2, 1, 1);
						BorderSizePixel = 0;
						BackgroundColor3 = fcolor("Box_Color", rgb(255, 0, 0))
					});
					
					objects[ "7" ] = library:create( "Frame" , {
						AnchorPoint = vec2(1, 1);
						Parent = objects[ "corners" ];
						Name = "line";
						Position = dim2(1, -1, 1, -2);
						BorderColor3 = rgb(0, 0, 0);
						Size = dim2(0.4, 0, 0, 3);
						BorderSizePixel = 0;
						BackgroundColor3 = rgb(0, 0, 0)
					});
					
					library:create( "Frame" , {
						Parent = objects[ "7" ];
						Position = dim2(0, 1, 0, 1);
						BorderColor3 = rgb(0, 0, 0);
						Size = dim2(1, -2, 1, -2);
						BorderSizePixel = 0;
						BackgroundColor3 = fcolor("Box_Color", rgb(255, 0, 0))
					});
					
					objects[ "7" ] = library:create( "Frame" , {
						BorderColor3 = rgb(0, 0, 0);
						Rotation = 180;
						Parent = objects[ "corners" ];
						Name = "line";
						Position = dim2(1, 0, 1, -4);
						AnchorPoint = vec2(1, 1);
						Size = dim2(0, 3, 0.25, 1);
						BorderSizePixel = 0;
						BackgroundColor3 = rgb(0, 0, 0)
					});
					
					library:create( "Frame" , {
						Parent = objects[ "7" ];
						Position = dim2(0, 1, 0, -2);
						BorderColor3 = rgb(0, 0, 0);
						Size = dim2(1, -2, 1, 1);
						BorderSizePixel = 0;
						BackgroundColor3 = fcolor("Box_Color", rgb(255, 0, 0))
					});
				-- 
				
				-- Healthbar
					objects[ "healthbar_holder" ] = library:create( "Frame" , {
						AnchorPoint = vec2(1, 0);
						Parent = library.cache;
						Name = "\0";
						Position = dim2(0, -5, 0, 0);
						BorderColor3 = rgb(0, 0, 0);
						Size = dim2(0, 4, 1, 0);
						BorderSizePixel = 0;
						BackgroundColor3 = rgb(0, 0, 0)
					});
					
					objects[ "healthbar" ] = library:create( "Frame" , {
						Parent = objects[ "healthbar_holder" ];
						Name = "\0";
						Position = dim2(0, 1, 0, 1);
						BorderColor3 = rgb(0, 0, 0);
						Size = dim2(1, -2, 1, -2);
						BorderSizePixel = 0;
						BackgroundColor3 = rgb(255, 255, 255)
					});
					objects[ "healthbar_gradient" ] = library:create( "UIGradient" , {
						Parent = objects[ "healthbar" ];
						Rotation = 90;
						Enabled = false;
					});
				--

				-- Distance esp
					objects[ "distance" ] = library:create( "TextLabel" , {
						FontFace = library.font;
						TextColor3 = fcolor("Distance_Color", rgb(200, 200, 200));
						BorderColor3 = rgb(0, 0, 0);
						Text = "127st";
						Parent = library.cache;
						TextStrokeTransparency = 0;
						Name = "\0";
						Size = dim2(1, 0, 0, 0);
						BackgroundTransparency = 1;
						Position = dim2(0, 0, 1, 5);
						BorderSizePixel = 0;
						AutomaticSize = Enum.AutomaticSize.Y;
						TextSize = 12;
					});                
				-- 

				-- Weapon esp
					objects[ "weapon" ] = library:create( "TextLabel" , {
						FontFace = library.font;
						TextColor3 = fcolor("Weapon_Color", rgb(200, 200, 200));
						BorderColor3 = rgb(0, 0, 0);
						Text = "[ Weapon ]";
						Parent = library.cache;
						TextStrokeTransparency = 0;
						Name = "\0";
						Size = dim2(1, 0, 0, 0);
						BackgroundTransparency = 1;
						Position = dim2(0, 0, 1, 19);
						BorderSizePixel = 0;
						AutomaticSize = Enum.AutomaticSize.Y;
						TextSize = 12;
					});
				--

				-- Team name esp
					objects[ "team_name" ] = library:create( "TextLabel" , {
						FontFace = library.font;
						TextColor3 = fcolor("Team_Name_Color", rgb(200, 200, 200));
						BorderColor3 = rgb(0, 0, 0);
						Text = "[ Team ]";
						Parent = library.cache;
						TextStrokeTransparency = 0;
						Name = "\0";
						Size = dim2(1, 0, 0, 0);
						BackgroundTransparency = 1;
						Position = dim2(0, 0, 1, 33);
						BorderSizePixel = 0;
						AutomaticSize = Enum.AutomaticSize.Y;
						TextSize = 12;
					});
				--

				-- Health text (numeric HP next to the bar)
					objects[ "health_text" ] = library:create( "TextLabel" , {
						FontFace = library.font;
						TextColor3 = rgb(255, 255, 255);
						BorderColor3 = rgb(0, 0, 0);
						Text = "100";
						Parent = library.cache;
						TextStrokeTransparency = 0;
						Name = "\0";
						Size = dim2(0, 24, 0, 14);
						BackgroundTransparency = 1;
						AnchorPoint = vec2(1, 0.5);
						-- Its right edge sits left of the bar (bar spans roughly -9..-5).
						Position = dim2(0, -12, 0, 7);
						BorderSizePixel = 0;
						TextSize = 12;
					});
				--

				-- Filled box (translucent fill inside the outline)
					objects[ "box_filled" ] = library:create( "Frame" , {
						Parent = library.cache;
						Name = "\0";
						Position = dim2(0, 1, 0, 1);
						BorderColor3 = rgb(0, 0, 0);
						Size = dim2(1, -2, 1, -2);
						BackgroundTransparency = 0.7;
						BorderSizePixel = 0;
						ZIndex = 0;
						BackgroundColor3 = fcolor("Box_Filled_Color", rgb(255, 0, 0))
					});
					-- The preview is real GUI, so unlike the in-world Drawing ESP (which fakes a
					-- gradient with stacked quads) this can use an actual UIGradient.
					objects[ "box_filled_gradient" ] = library:create( "UIGradient" , {
						Parent = objects[ "box_filled" ];
						Rotation = 90;
						Enabled = false;
					});
				--
			end

			cfg.change_health = function()
				-- Tracer geometry is per-frame (the box moves as the clone animates), so it runs
				-- here rather than in refresh_elements, which only fires on a flag change.
				if objects[ "tracer" ].Parent ~= library.cache then
					local vp, holder = items.viewportframe, objects[ "holder" ]
					local vpBottom = vp.AbsolutePosition.Y + vp.AbsoluteSize.Y
					local boxBottom = holder.AbsolutePosition.Y + holder.AbsoluteSize.Y
					local boxCenterX = holder.AbsolutePosition.X + holder.AbsoluteSize.X / 2
					local vpCenterX = vp.AbsolutePosition.X + vp.AbsoluteSize.X / 2
					objects[ "tracer" ].Size = dim2(0, 1, 0, math.max(0, vpBottom - boxBottom))
					objects[ "tracer" ].Position = dim2(0.5, boxCenterX - vpCenterX, 1, 0)
				end

				if objects[ "healthbar_holder" ].Parent ~= objects[ "holder" ] then
					return
				end

				local humanoid = character.Humanoid

				local multiplier = humanoid.MaxHealth * math.abs(math.sin(tick() * 2)) / humanoid.MaxHealth
				-- The in-world ESP paints the bar ONE flat colour (ESPHealthColor), so honour that
				-- when the caller pushes it; fall back to the Low->High lerp for standalone use.
				local flat = cfg.overrides and cfg.overrides["Healthbar_Color"]
				local color = flat or fcolor("Health_Low", rgb(255, 0, 0)):Lerp(fcolor("Health_High", rgb(0, 255, 0)), multiplier)

				objects[ "healthbar" ].Size = UDim2.new(1, -2, multiplier, -2)
				objects[ "healthbar" ].Position = UDim2.new(0, 1, 1 - multiplier, 1)
				objects[ "healthbar" ].BackgroundColor3 = color
				objects[ "health_text" ].Text = tostring(math.floor(multiplier * humanoid.MaxHealth))
				-- Follow the top of the filled health amount while remaining completely
				-- beside the bar instead of overlapping it.
				objects[ "health_text" ].Position = UDim2.new(0, -12, math.clamp(1 - multiplier, 0, 1), 7)
			end

			function cfg.refresh_elements( )
				objects.holder.Parent = fget("Enabled", true) and items.viewportframe or library.cache

				local temp = {
					["Names"] = objects["name"];
					["Name_Color"] = {objects["name"]};
					["Healthbar"] = objects[ "healthbar_holder" ];
					["Distance"] = objects[ "distance" ];
					["Weapon"] = objects[ "weapon" ];
					["Distance_Color"] = {objects[ "distance" ]};
					["Weapon_Color"] = {objects[ "weapon" ]};
					["Team_Name"] = objects[ "team_name" ];
					["Team_Name_Color"] = {objects[ "team_name" ]};
					["Health_Text_Color"] = {objects[ "health_text" ]};
					["Staff_Color"] = {objects[ "staff_tag" ]};
				}

				local color_defaults = {
					["Name_Color"] = rgb(255, 255, 255);
					["Distance_Color"] = rgb(200, 200, 200);
					["Weapon_Color"] = rgb(200, 200, 200);
					["Team_Name_Color"] = rgb(200, 200, 200);
					["Health_Text_Color"] = rgb(255, 255, 255);
					["Staff_Color"] = rgb(255, 0, 0);
				}

				for flag,object in temp do
					if type(object) == "table" then
						object[1].TextColor3 = fcolor(flag, color_defaults[flag])
					else
						object.Parent = fget(flag, true) and objects[ "holder" ] or library.cache
					end
				end

				local is_corner = fget("Box_Type", "Corner") == "Corner"

				if fget("Boxes", true) then
					if is_corner then
						objects[ "corners" ].Parent = objects["holder"]
						objects[ "box_handler" ].Parent = library.cache
						objects[ "box_outline" ].Parent = library.cache
					else
						objects[ "box_handler" ].Parent = objects[ "holder" ]
						objects[ "box_outline" ].Parent = objects[ "holder" ]
						objects[ "corners" ].Parent = library.cache
					end
				else
					objects[ "corners" ].Parent =  library.cache
					objects[ "box_handler" ].Parent = library.cache
					objects[ "box_outline" ].Parent = library.cache
				end

				objects[ "box_color" ].Color = fcolor("Box_Color", rgb(255, 0, 0))

				for _, corner in objects[ "corners" ]:GetChildren() do
					corner.Frame.BackgroundColor3 = fcolor("Box_Color", rgb(255, 0, 0))
				end

				-- 2-corner = the diagonal pair (top-left + bottom-right), matching the in-world
				-- ESP. Frames 1/2 are TL, 3/4 TR, 5/6 BL, 7/8 BR -- so drop TR and BL.
				local four_corners = tostring(fget("Corner_Count", "4")) == "4"
				for _, i in ipairs({ "3", "4", "5", "6" }) do
					objects[ i ].Visible = four_corners
				end

				objects[ "box_filled" ].Parent = fget("Box_Filled", false) and objects[ "holder" ] or library.cache
				objects[ "box_filled" ].BackgroundColor3 = fcolor("Box_Filled_Color", rgb(255, 0, 0))

				-- These two are handled outside the temp loop above: that loop defaults every flag
				-- to TRUE and parents to the box holder, but the staff tag must default OFF and the
				-- tracer belongs to the viewport (it runs from the screen bottom, not the box).
				objects[ "staff_tag" ].Parent = fget("Staff", false) and objects[ "holder" ] or library.cache
				objects[ "staff_tag" ].Text = tostring(fget("Staff_Text", "[STAFF] Moderator"))

				objects[ "tracer" ].Parent = fget("Tracer", false) and items.viewportframe or library.cache
				objects[ "tracer" ].BackgroundColor3 = fcolor("Tracer_Color", rgb(255, 255, 255))

				-- Gradient: mirrors the in-world ESP, which gates the box gradient on Filled Box
				-- being on. "Half" finishes the ramp at the midpoint (bottom half flat c2),
				-- "Full" ramps across the whole box.
				local grad_on = fget("Gradient", false) and fget("Box_Filled", false)
				local grad_c1 = fcolor("Gradient_Color1", rgb(119, 120, 255))
				local grad_c2 = fcolor("Gradient_Color2", rgb(0, 0, 0))
				local grad_half = fget("Gradient_Mode", "Full") == "Half"
				local function ramp()
					if grad_half then
						return ColorSequence.new({
							ColorSequenceKeypoint.new(0, grad_c1),
							ColorSequenceKeypoint.new(0.5, grad_c2),
							ColorSequenceKeypoint.new(1, grad_c2),
						})
					end
					return ColorSequence.new(grad_c1, grad_c2)
				end
				objects[ "box_filled_gradient" ].Enabled = grad_on
				if grad_on then objects[ "box_filled_gradient" ].Color = ramp() end

				-- health bar gradient rides the master Gradient toggle, not Filled Box
				local hp_grad_on = fget("Gradient", false) and fget("Healthbar_Gradient", false)
				objects[ "healthbar_gradient" ].Enabled = hp_grad_on
				if hp_grad_on then objects[ "healthbar_gradient" ].Color = ramp() end

				objects[ "health_text" ].Parent = fget("Health_Text", false) and objects[ "holder" ] or library.cache
				objects[ "health_text" ].Text = tostring(math.floor(character.Humanoid.Health))

				local chams_on = fget("Chams", false)
				local chams_color = fcolor("Chams_Color", rgb(138, 43, 226))
				-- Approximate the in-world Chams styles. A Highlight has one flat FillColor and no
				-- gradient, so Gradient shows its top colour and Thermal its hot end -- enough to
				-- tell the styles apart in a 133x188 preview without rebuilding the slab rig here.
				local style = tostring(fget("Chams_Type", "Flat"))
				local fill_t, outline_t = 0, 1
				if style == "Modulated" then fill_t = 0.45
				elseif style == "Bloom" then fill_t = 0.6; outline_t = 0
				elseif style == "Black Mat" then chams_color = rgb(0, 0, 0)
				elseif style == "Thermal" then chams_color = rgb(255, 40, 0); fill_t = 0.15
				elseif style == "Gradient" or style == "Gradient Chams" or style == "Normal Chams" or style == "Normal Gradient Chams" then chams_color = fcolor("Chams_Grad_Color1", chams_color)
				end
				chams_highlight.Enabled = chams_on
				chams_highlight.FillColor = chams_color
				chams_highlight.FillTransparency = fill_t
				chams_highlight.OutlineTransparency = outline_t
				chams_highlight.OutlineColor = chams_color
				apply_chams_tint(chams_on, chams_color)

				update_china_hat(fget("ChinaHat", false), fcolor("ChinaHat_Color", rgb(255, 0, 0)))
			end

			cfg.refresh_elements()

			function cfg.set_state(state)
				cfg.overrides = state
				cfg.refresh_elements()
			end

			library:spawn(function(token)
				while not token.cancelled and not library.unloaded do
					task.wait()
					cfg.change_health()
				end
			end)

			function cfg.set_player(new_player)
				if not new_player or not new_player.Character then return end

				cfg.player = new_player
				new_player.Character.Archivable = true

				local old_character = character
				character = new_player.Character:Clone()
				if character:FindFirstChild("Animate") then
					character.Animate:Destroy()
				end

				character.Parent = items.world_model
				chams_highlight.Adornee = character
				objects["name"].Text = string.format("%s (@%s)", new_player.DisplayName, new_player.Name)
				cfg.frame_offset_y, cfg.distance = compute_frame(character)
				character:SetPrimaryPartCFrame(cfr(0, 1 - cfg.frame_offset_y, 0))
				cfg.refresh_elements()
				play_animation(cfg.current_anim_kind)

				old_character:Destroy()
			end

			return setmetatable(cfg, library)
		end

		function library:music_player(options)
			local cfg = {}

			cfg.sound = library:create("Sound", {
				Parent = sound_service,
				Name = "",
				Looped = options.loop or false,
				Volume = options.volume or 0.5
			})

			-- expose sound to the music overlay so it can sync playtime
			library._music_sound = cfg.sound

			local holder = library:create("Frame", {
				Parent = self.holder,
				Name = "",
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Size = dim2(1, 0, 0, 90)
			})

			local art = library:create("ImageLabel", {
				Parent = holder,
				Name = "",
				Image = "rbxasset://textures/ui/GuiImagePlaceholder.png",
				BackgroundColor3 = rgb(255, 255, 255),
				BorderColor3 = rgb(0, 0, 0),
				BorderSizePixel = 0,
				Size = dim2(0, 64, 0, 64),
				Position = dim2(0, 0, 0, 0)
			})

			local title = library:create("TextLabel", {
				Parent = holder,
				Name = "",
				FontFace = library.font,
				TextColor3 = themes.preset.text,
				BorderColor3 = rgb(0, 0, 0),
				Text = "No track loaded",
				BackgroundTransparency = 1,
				Position = dim2(0, 72, 0, 0),
				Size = dim2(1, -72, 0, 16),
				TextXAlignment = Enum.TextXAlignment.Left,
				TextSize = 13
			}) library:apply_theme(title, "text", "TextColor3")

			-- expose the title + art labels so the music overlay can sync them
			library._music_title_label = title
			library._music_art_label = art

			local subtitle = library:create("TextLabel", {
				Parent = holder,
				Name = "",
				FontFace = library.font,
				TextColor3 = themes.preset.text,
				BorderColor3 = rgb(0, 0, 0),
				Text = "",
				BackgroundTransparency = 1,
				Position = dim2(0, 72, 0, 18),
				Size = dim2(1, -72, 0, 14),
				TextXAlignment = Enum.TextXAlignment.Left,
				TextSize = 11
			}) library:apply_theme(subtitle, "text", "TextColor3")

			-- ponytail: progress bar is display-only (no click-to-seek), add if scrubbing is needed
			local progress_outline = library:create("Frame", {
				Parent = holder,
				Name = "",
				Position = dim2(0, 72, 0, 38),
				Size = dim2(1, -72, 0, 6),
				BorderColor3 = rgb(0, 0, 0),
				BorderSizePixel = 0,
				BackgroundColor3 = themes.preset.outline
			}) library:apply_theme(progress_outline, "outline", "BackgroundColor3")

			local progress_fill = library:create("Frame", {
				Parent = progress_outline,
				Name = "",
				Size = dim2(0, 0, 1, 0),
				BorderSizePixel = 0,
				BackgroundColor3 = themes.preset.accent
			}) library:apply_theme(progress_fill, "accent", "BackgroundColor3")

			-- time label showing current pos / total length
			local time_label = library:create("TextLabel", {
				Parent = holder,
				Name = "",
				FontFace = library.font,
				TextColor3 = themes.preset.text,
				BorderColor3 = rgb(0, 0, 0),
				Text = "0:00 / 0:00",
				BackgroundTransparency = 1,
				Position = dim2(0, 72, 0, 46),
				Size = dim2(1, -72, 0, 14),
				TextXAlignment = Enum.TextXAlignment.Left,
				TextSize = 11
			}) library:apply_theme(time_label, "text", "TextColor3")

			local function fmt_time(t)
				if not t or t <= 0 then return "0:00" end
				local m = math.floor(t / 60)
				local s = math.floor(t % 60)
				return m .. ":" .. (s < 10 and "0" or "") .. s
			end

			-- One authoritative timeline for both the panel and the floating overlay.
			-- Spotify sends sampled position/duration once per second; while it is
			-- playing we advance locally between samples so the clock stays smooth.
			cfg.spotify_on = false
			cfg.spotify_track = nil
			local function current_timeline()
				local track = cfg.spotify_on and cfg.spotify_track
				if track then
					local pos = (tonumber(track.positionMs) or 0) / 1000
					local len = (tonumber(track.durationMs) or 0) / 1000
					if track.isPlaying then
						if track.receivedAt then pos = pos + math.max(0, os.clock() - track.receivedAt) end
					end
					if len > 0 then pos = math.clamp(pos, 0, len) end
					return pos, len, "spotify"
				end
				if cfg.sound and cfg.sound.SoundId ~= "" then
					return cfg.sound.TimePosition, cfg.sound.TimeLength, "sound"
				end
				return 0, 0, "none"
			end
			library._music_get_timeline = current_timeline

			-- The normal player and Spotify Sync use the same display values.
			library:connection(run.Heartbeat, function()
				local pos, len = current_timeline()
				time_label.Text = fmt_time(pos) .. " / " .. fmt_time(len)
				if len > 0 then
					progress_fill.Size = dim2(math.clamp(pos / len, 0, 1), 0, 1, 0)
				else
					progress_fill.Size = dim2(0, 0, 1, 0)
				end
			end)

			local input_flag = options.flag or "music_input"

			self:button_holder({})
			self:button({name = "Play", callback = function()
				if cfg.spotify_on and cfg.spotify_request then
					cfg.spotify_request("play")
				elseif cfg.sound.SoundId ~= "" then
					cfg.sound:Play()
				end
			end})
			self:button({name = "Pause", callback = function()
				if cfg.spotify_on and cfg.spotify_request then
					cfg.spotify_request("pause")
				else
					cfg.sound:Pause()
				end
			end})
			self:button({name = "Next", callback = function()
				if cfg.spotify_on and cfg.spotify_request then
					cfg.spotify_request("next")
				else
					library:notification({text = "Next is available with Spotify Sync", time = 2})
				end
			end})
			self:slider({name = "Volume", flag = "music_volume", min = 0, max = 100, default = math.floor((options.volume or 0.5) * 100), suffix = "%", callback = function(value)
				cfg.sound.Volume = value / 100
				if cfg.spotify_on and cfg.spotify_request then
					-- Sliders fire continuously while dragged. Send only the final stable
					-- value so the bridge does not launch a Windows audio-session call for
					-- every pixel of movement.
					cfg.spotify_volume_generation = (cfg.spotify_volume_generation or 0) + 1
					local generation = cfg.spotify_volume_generation
					task.spawn(function()
						task.wait(0.2)
						if cfg.spotify_on and generation == cfg.spotify_volume_generation then
							cfg.spotify_request("volume?value=" .. tostring(math.floor(value + 0.5)))
						end
					end)
				end
			end})

			self:textbox({placeholder = "Paste rbxassetid or library link...", flag = input_flag})

			self:button_holder({})
			self:button({name = "Load Track", callback = function()
				local input = flags[input_flag] or ""
				local id = string.match(input, "%d+")

				if not id then
					library:notification({text = "Couldn't find an asset id in that input", time = 3})
					return
				end

				cfg.sound.SoundId = "rbxassetid://" .. id
				title.Text = "Loading..."
				subtitle.Text = ""
				art.Image = "rbxasset://textures/ui/GuiImagePlaceholder.png"

				task.spawn(function()
					-- fetch track details: try executor request first (more reliable), fall back to HttpGet
					local function http_get(url)
						local env = getgenv and getgenv() or {}
						local fn = (typeof(env.request) == "function" and env.request)
							or (typeof(env.http_request) == "function" and env.http_request)
							or (env.syn and env.syn.request)
						if fn then
							local ok, res = pcall(fn, {Url = url, Method = "GET"})
							if ok and res and res.Body then return res.Body end
						end
						local ok, body = pcall(game.HttpGetAsync, game, url)
						if ok and body then return body end
						ok, body = pcall(game.HttpGet, game, url)
						if ok and body then return body end
						return nil
					end

					local details_body = http_get("https://economy.roblox.com/v2/assets/" .. id .. "/details")
					local ok, details = pcall(function() return details_body and http_service:JSONDecode(details_body) end)

					if ok and details and details.Name then
						title.Text = details.Name
						subtitle.Text = (details.Creator and details.Creator.Name) or ""
					else
						title.Text = "rbxassetid://" .. id
						library:notification({text = "Couldn't load track info", time = 3})
					end

					-- fetch thumbnail: use the executor request for the thumbnails API (HttpGet can fail on it)
					local thumb_body = http_get("https://thumbnails.roblox.com/v1/assets?assetIds=" .. id .. "&size=150x150&format=Png")
					local thumb_ok, thumb = pcall(function() return thumb_body and http_service:JSONDecode(thumb_body) end)

					if thumb_ok and thumb and thumb.data and thumb.data[1] and thumb.data[1].imageUrl then
						art.Image = thumb.data[1].imageUrl
					end
				end)

				-- Play in a spawn that waits for TimeLength > 0 before playing.
				-- Without this, :Play() fires on an unloaded sound -> TimeLength
				-- stays 0 and TimePosition never advances, so the progress bar +
				-- time label never move. IsLoaded can be stale from a previous
				-- track, so we wait for TimeLength > 0 (the actual condition the
				-- progress bar needs) instead.
				task.spawn(function()
					pcall(function()
						local deadline = os.clock() + 15
						while cfg.sound.TimeLength <= 0 and os.clock() < deadline do
							if cfg.sound.SoundId == "" then return end
							task.wait(0.1)
						end
					end)
					task.wait(0.05)
					if cfg.sound.SoundId ~= "" then
						cfg.sound:Play()
					end
				end)
			end})

			-- SPOTIFY INTEGRATION: polls local server, fetches album art, falls back to Roblox asset mode
			cfg.spotify_last_song = ""

			local function spotify_http(url)
				local env = getgenv and getgenv() or {}
				local fn = (typeof(env.request) == "function" and env.request)
					or (typeof(env.http_request) == "function" and env.http_request)
					or (env.syn and env.syn.request)
				if fn then
					local ok, res = pcall(fn, {Url = url, Method = "GET"})
					if ok and res and res.Body then return res.Body end
				end
				return nil
			end
			cfg.spotify_request = function(action)
				local body = spotify_http("http://localhost:3000/control/" .. tostring(action))
				local ok, result = pcall(function() return body and http_service:JSONDecode(body) end)
				if not (ok and result and result.ok) then
					local message = result and result.error or ("Spotify " .. tostring(action) .. " failed")
					library:notification({text = tostring(message), time = 3})
				end
			end

			local function spotify_parse(body)
				if not body then return nil end
				local ok, decoded = pcall(function() return http_service:JSONDecode(body) end)
				if ok and type(decoded) == "table" then
					return {
						song = tostring(decoded.song or ""), artist = tostring(decoded.artist or ""),
						albumArt = tostring(decoded.albumArt or ""), isPlaying = decoded.isPlaying == true,
						isAd = decoded.isAd == true,
						positionMs = tonumber(decoded.positionMs) or 0, durationMs = tonumber(decoded.durationMs) or 0,
						sampledAt = tonumber(decoded.sampledAt) or 0,
						error = decoded.error == true,
					}
				end
				local song = body:match('"song":"([^"]*)"') or body:match('"song":%s*"([^"]*)"')
				local artist = body:match('"artist":"([^"]*)"') or body:match('"artist":%s*"([^"]*)"')
				local art_url = body:match('"albumArt":"([^"]*)"') or body:match('"albumArt":%s*"([^"]*)"')
				local is_playing = body:find('"isPlaying":true') ~= nil
				local has_error = body:find('"error":true') ~= nil
				if not song then return nil end
				return {
					song = song,
					artist = artist or "",
					albumArt = art_url or "",
					isPlaying = is_playing,
					isAd = body:find('"isAd":true') ~= nil,
					error = has_error,
					positionMs = tonumber(body:match('"positionMs":(%d+)')) or 0,
					durationMs = tonumber(body:match('"durationMs":(%d+)')) or 0,
					sampledAt = tonumber(body:match('"sampledAt":(%d+)')) or 0,
				}
			end

			local function spotify_download_art(url)
				if not url or url == "" then return nil end
				local asset_loader = getcustomasset or getsynasset
				if not writefile or type(asset_loader) ~= "function" then return nil end
				cfg.spotify_art_cache = cfg.spotify_art_cache or {}
				if cfg.spotify_art_cache[url] then return cfg.spotify_art_cache[url] end
				local hash = 0
				for i = 1, #url do hash = (hash * 31 + string.byte(url, i)) % 2147483647 end
				local art_path = "S43_spotify_art_" .. tostring(hash) .. ".jpg"
				local body
				pcall(function()
					local env = getgenv and getgenv() or {}
					local request = (typeof(env.request) == "function" and env.request)
						or (typeof(env.http_request) == "function" and env.http_request)
						or (env.syn and env.syn.request)
					if request then
						local response = request({Url = url, Method = "GET"})
						body = response and response.Body
					end
					if not body then body = game:HttpGet(url) end
					if body and #body > 0 then writefile(art_path, body) end
				end)
				-- isfile is absent on some executors even though writefile and the asset
				-- loader are available. Try the loader directly instead of rejecting art.
				local ok, asset = pcall(asset_loader, art_path)
				if ok and asset then
					cfg.spotify_art_cache[url] = asset
					return asset
				end
				return nil
			end

			local function spotify_update_display(track)
				if track.error then
					title.Text = "Spotify: Server Offline"
					subtitle.Text = "Run spotify_server.js"
					art.Image = "rbxasset://textures/ui/GuiImagePlaceholder.png"
					return
				end
				local displaySong = track.song .. (track.isAd and " (Ad)" or "")
				if track.isPlaying then
					title.Text = displaySong
					subtitle.Text = "by " .. track.artist
				else
					title.Text = "Paused: " .. displaySong
					subtitle.Text = track.artist ~= "" and ("by " .. track.artist) or ""
				end
				if track.albumArt and track.albumArt ~= "" then
					local asset_id = spotify_download_art(track.albumArt)
					if asset_id then
						art.Image = asset_id
					end
				end
			end

			local function spotify_poll()
				while cfg.spotify_on do
					local body = spotify_http("http://localhost:3000")
					if body then
						local track = spotify_parse(body)
						if track then
							local now = os.clock()
							local incoming = (track.positionMs or 0) / 1000
							local previous = cfg.spotify_track
							if previous and previous.song == track.song and previous.artist == track.artist and previous.isPlaying and track.isPlaying and previous.receivedAt then
								local expected = ((previous.positionMs or 0) / 1000) + math.max(0, now - previous.receivedAt)
								-- The local clock is the display clock. Bridge samples arrive on
								-- uneven boundaries, so applying their tiny drift every second is
								-- what made the bar stutter or reverse. Only accept a meaningful
								-- difference as an intentional Spotify seek.
								if math.abs(incoming - expected) < 3 then incoming = expected end
							end
							track.positionMs = math.floor(incoming * 1000 + 0.5)
							track.receivedAt = now
							cfg.spotify_track = track
							library._spotify_track = track
							local trackKey = track.song .. "\0" .. track.artist .. "\0" .. tostring(track.isPlaying) .. "\0" .. tostring(track.isAd) .. "\0" .. track.albumArt
							if trackKey ~= cfg.spotify_last_song then
								cfg.spotify_last_song = trackKey
								spotify_update_display(track)
							end
							if library._music_overlay_update then library._music_overlay_update() end
						end
					else
						cfg.spotify_track = {song = "Spotify: Server Offline", artist = "", isPlaying = false, positionMs = 0, durationMs = 0}
						library._spotify_track = cfg.spotify_track
						if cfg.spotify_last_song ~= "__offline" then
							cfg.spotify_last_song = "__offline"
							title.Text = "Spotify: Server Offline"
							subtitle.Text = "Run spotify_server.js on your PC"
							art.Image = "rbxasset://textures/ui/GuiImagePlaceholder.png"
						end
						if library._music_overlay_update then library._music_overlay_update() end
					end
					task.wait(1)
				end
			end

			-- SPOTIFY AUTO SYNC. This used to be two buttons (Spotify Sync / Disable
			-- Spotify Sync) with no persistence at all -- every single script run
			-- needed a fresh manual click before sync would start. Replaced with one
			-- proper flagged toggle so it (a) saves/loads through the exact same config
			-- Save/Load system every other setting in this menu already uses (flag =
			-- "spotify_auto_sync" registers it in library.config_flags automatically,
			-- same as every toggle/slider/dropdown in this file), and (b) also mirrors
			-- its own state to one small dedicated file so it comes back ON BY ITSELF
			-- the next time this script runs, without needing a config to be manually
			-- loaded first -- that's the actual "auto" part. Both persistence paths
			-- write the same boolean; either one alone would cover a different restore
			-- flow (a saved/loaded named config vs. just re-running the script), so both
			-- are kept rather than picking one.
			local autosync_path = library.directory .. "/spotify_autosync.cfg"
			local function spotify_autosync_write(bool)
				if type(writefile) ~= "function" then return end
				pcall(function() writefile(autosync_path, bool and "1" or "0") end)
			end
			local function spotify_autosync_read()
				if type(isfile) == "function" then
					local ok, exists = pcall(isfile, autosync_path)
					if not ok or not exists then return false end
				end
				if type(readfile) ~= "function" then return false end
				local ok, body = pcall(readfile, autosync_path)
				return ok and body == "1"
			end

			local function spotify_set_enabled(bool)
				cfg.spotify_on = bool
				if bool then
					library._spotify_active = true
					cfg.spotify_last_song = ""
					-- Do not leave an old Roblox asset playing underneath Spotify.
					pcall(function() cfg.sound:Pause() end)
					library:notification({text = "Spotify sync started - polling localhost:3000", time = 3})
					task.spawn(spotify_poll)
				else
					-- The poll loop tests cfg.spotify_on on every pass, so clearing it here
					-- immediately disconnects the in-game player from the local bridge --
					-- same effect the old dedicated "Disable" button had, now just "turn
					-- the toggle off" instead of a second, easy-to-forget button.
					library._spotify_active = false
					cfg.spotify_track = nil
					library._spotify_track = nil
					title.Text = "Spotify sync stopped"
					subtitle.Text = ""
					if library._music_overlay_update then library._music_overlay_update() end
					library:notification({text = "Spotify sync stopped", time = 2})
				end
				spotify_autosync_write(bool)
			end

			self:button_holder({})
			local spotify_toggle = self:toggle({name = "Spotify Auto Sync", flag = "spotify_auto_sync", default = false, callback = function(bool)
				spotify_set_enabled(bool)
			end})

			-- Auto-restore: if it was on the last time this script ran, turn it back on
			-- right now -- through the toggle's own .set so the checkbox visually shows
			-- ON too, not just the underlying sync state. Deferred one frame so the panel
			-- has finished laying out first.
			if spotify_autosync_read() and spotify_toggle and spotify_toggle.set then
				task.spawn(function()
					task.wait()
					spotify_toggle.set(true)
				end)
			end

			return setmetatable(cfg, library)
		end

		function library:notification_x()
			if library.notification_side == "Left" then
				return dim2(0, 20, 0, 0)
			else
				return dim2(1, -20, 0, 0)
			end
		end

		function library:notification_anchors()
			-- (start, rest) — start is used at creation and as the destroy target,
			-- rest is where the entrance tween settles.
			if library.notification_side == "Left" then
				return vec2(1, 0), vec2(0, 0)
			else
				return vec2(0, 0), vec2(1, 0)
			end
		end

		function library:refresh_notifications()
			local x = library:notification_x()
			for _, notif in next, library.notifications do
				tween_service:Create(notif, TweenInfo.new(0.3, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut), {Position = dim2(x.X.Scale, x.X.Offset, 0, 72 + (_ * 28))}):Play()
			end
		end

		function library:notification(properties)
			local cfg = {
				time = properties.time or 5,
				text = properties.text or properties.name or "Notification",
				flashing = false, 
			}
		
			-- Instances
				local notif_start_anchor, notif_rest_anchor = library:notification_anchors()
				local notif_x = library:notification_x()

				local watermark_outline = library:create("Frame", {
					Parent = notif_holder,
					Name = "",
					Size = UDim2.new(0, 0, 0, 24),
					BorderColor3 = rgb(0, 0, 0),
					BorderSizePixel = 0,
					Position = UDim2.new(notif_x.X.Scale, notif_x.X.Offset, 0, 72 + (#library.notifications * 28)),
					AutomaticSize = Enum.AutomaticSize.X,
					BackgroundColor3 = themes.preset.outline,
					AnchorPoint = notif_start_anchor
				})
			
				local watermark_inline = library:create("Frame", {
					Parent = watermark_outline,
					Name = "",
					Position = UDim2.new(0, 1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					Size = UDim2.new(1, -2, 1, -2),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.inline
				})

				local watermark_background = library:create("Frame", {
					Parent = watermark_inline,
					Name = "",
					Position = UDim2.new(0, 1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					Size = UDim2.new(1, -2, 1, -2),
					BorderSizePixel = 0,
					BackgroundColor3 = rgb(255, 255, 255)
				})
		
				local UIGradient = library:create("UIGradient", {
					Parent = watermark_background,
					Name = "",
					Color = ColorSequence.new{
						rgbkey(0, themes.preset.high_contrast),
						rgbkey(1, themes.preset.low_contrast)
					}
				})
		
				local text = library:create("TextLabel", {
					Parent = watermark_background,
					Name = "",
					FontFace = library.font,
					TextColor3 = themes.preset.text,
					BorderColor3 = rgb(0, 0, 0),
					Text = "  " .. cfg.text .. "  ",
					Size = UDim2.new(0, 0, 1, 0),
					BackgroundTransparency = 1,
					Position = UDim2.new(0, 0, 0, -1),
					BorderSizePixel = 0,
					AutomaticSize = Enum.AutomaticSize.X,
					TextSize = 12,
					BackgroundColor3 = rgb(255, 255, 255)
				})
		
				local accent = library:create("Frame", {
					Parent = watermark_outline,
					Name = "",
					Position = UDim2.new(0, 2, 0, 2),
					BorderColor3 = rgb(0, 0, 0),
					Size = UDim2.new(0, 1, 1, -4),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.accent
				})

				library:apply_theme(accent, "accent", "BackgroundColor3")
		
				local UIGradient = library:create("UIGradient", {
					Parent = accent,
					Name = "",
					Rotation = 90,
					Color = ColorSequence.new{
						rgbkey(0, rgb(255, 255, 255)),
						rgbkey(1, rgb(167, 167, 167))
					}
				})
				
				local accent_bottom = library:create("Frame", {
					Parent = watermark_outline,
					Name = "",
					Position = UDim2.new(0, 2, 1, -3),
					BorderColor3 = rgb(0, 0, 0),
					Size = UDim2.new(0, -4, 0, 1),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.accent
				})
				
				local UIGradient = library:create("UIGradient", {
					Parent = accent,
					Name = "",
					Rotation = 90,
					Color = ColorSequence.new{
						rgbkey(0, rgb(255, 255, 255)),
						rgbkey(1, rgb(167, 167, 167))
					}
				})

				local index = #library.notifications + 1
				library.notifications[index] =watermark_outline

				library:refresh_notifications()

				tween_service:Create(watermark_outline, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {AnchorPoint = notif_rest_anchor}):Play()
				
				tween_service:Create(accent_bottom, TweenInfo.new(cfg.time, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {Size = UDim2.new(1, -4, 0, 1)}):Play()
			--
			
			task.spawn(function()
				task.wait(cfg.time)

				library.notifications[index] = nil

				tween_service:Create(watermark_outline, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {AnchorPoint = notif_start_anchor, BackgroundTransparency = 1}):Play()
				
				for _, v in next, watermark_outline:GetDescendants() do 
					if v:IsA("TextLabel") then 
						tween_service:Create(v, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {TextTransparency = 1}):Play()
					elseif v:IsA("Frame") then 
						tween_service:Create(v, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {BackgroundTransparency = 1}):Play()
					elseif v:IsA("ImageLabel") then
						tween_service:Create(v, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {ImageTransparency = 1}):Play()
					elseif v:IsA("UIStroke") then 
						tween_service:Create(v, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {Transparency = 1}):Play()
					end 
				end 

				task.wait(1)

				watermark_outline:Destroy()
			end)    
		end 

		function library:tab(options)	
			local cfg = {
				name = options.name or "tab", 
				enabled = false, 
			}
			
			-- button instances
				local tab_holder = library:create("TextButton", {
					Parent = self.tab_holder,
					FontFace = library.font,
					TextColor3 = themes.preset.text,
					BorderColor3 = rgb(0, 0, 0),
					Text = "",
					Name = "\0",
					BorderSizePixel = 0,
					Size = dim2(0, 0, 1, -2),
					ZIndex = 5,
					TextSize = 12,
					BackgroundColor3 = themes.preset.outline,
					AutoButtonColor = false
				}) library:apply_theme(tab_holder, "outline", "BackgroundColor3") 

				local inline = library:create("Frame", {
					Parent = tab_holder,
					Size = dim2(1, -2, 1, 0),
					Name = "\0",
					Position = dim2(0, 1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					ZIndex = 5,
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.inline
				}) library:apply_theme(inline, "inline", "BackgroundColor3") 

				local background = library:create("Frame", {
					Parent = inline,
					Size = dim2(1, -2, 1, -1),
					Name = "\0",
					Position = dim2(0, 1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					ZIndex = 5,
					BorderSizePixel = 0,
					BackgroundColor3 = rgb(255, 255, 255)
				})

				local UIGradient = library:create("UIGradient", {
					Parent = background,
					Rotation = 90,
					Color = rgbseq{rgbkey(0, rgb(41, 41, 55)), rgbkey(1, rgb(35, 35, 47))}
				}) library:apply_theme(UIGradient, "contrast", "Color") 

				local text = library:create("TextLabel", {
					Parent = background,
					FontFace = library.font,
					TextColor3 = themes.preset.text,
					BorderColor3 = rgb(0, 0, 0),
					Text = cfg.name,
					Name = "\0",
					BackgroundTransparency = 1,
					Size = dim2(1, 0, 1, 0),
					BorderSizePixel = 0,
					AutomaticSize = Enum.AutomaticSize.X,
					TextSize = 12,
					ZIndex = 5,
					BackgroundColor3 = rgb(255, 255, 255)
				}, "text")
				library:apply_theme(text, "accent", "TextColor3")
			-- 

			-- section instances
				-- The whole tab owns one vertical scrollbar on its far-right edge. Both
				-- columns are children of this canvas, so they move together instead of
				-- showing a separate scrollbar on each side.
				local section_holder = library:create("ScrollingFrame", {
					Parent = library.section_holder,
					BackgroundTransparency = 1,
					Name = "\0",
					BorderColor3 = rgb(0, 0, 0),
					-- Keep the one shared scrollbar on the absolute far-right edge.
					Size = dim2(1, 0, 1, 0),
					BorderSizePixel = 0,
					Visible = false,
					BackgroundColor3 = rgb(255, 255, 255),
					Active = true,
					AutomaticCanvasSize = Enum.AutomaticSize.Y,
					CanvasSize = dim2(0, 0, 0, 0),
					ScrollingDirection = Enum.ScrollingDirection.Y,
					ScrollBarThickness = 2,
					ScrollBarImageColor3 = themes.preset.accent,
				}) library:apply_theme(section_holder, "accent", "ScrollBarImageColor3")
			
				cfg["holder"] = section_holder

				-- Reserve content space inside the shared scroller, without moving its
				-- scrollbar. Horizontal Fill then assigns exactly equal usable width to
				-- the left and right main-tab columns across every script tab.
				library:create("UIPadding", {
					Parent = section_holder,
					PaddingRight = dim(0, 4),
				})

				library:create("UIListLayout", {
					Parent = section_holder,
					FillDirection = Enum.FillDirection.Horizontal,
					HorizontalFlex = Enum.UIFlexAlignment.Fill,
					Padding = dim(0, 4),
					SortOrder = Enum.SortOrder.LayoutOrder
				})
			-- 

			function cfg.open_tab()
				if library.current_tab and library.current_tab[1] ~= background then
					local button = library.current_tab[1]
					button.Size = dim2(1, -2, 1, -1)
					button:FindFirstChildOfClass("UIGradient").Rotation = 90
					button:FindFirstChildOfClass("TextLabel").TextColor3 = themes.preset.text

					library.current_tab[2].Visible = false

					library.current_tab = nil
				end

				library.current_tab = {
					background, section_holder
				}

				local button = library.current_tab[1]
				button.Size = dim2(1, -2, 1, 0) -- ENABLED
				button:FindFirstChildOfClass("UIGradient").Rotation = -90
				button:FindFirstChildOfClass("TextLabel").TextColor3 = themes.preset.accent

				section_holder.Visible = true

				if library.current_element_open and library.current_element_open ~= cfg then
					library.current_element_open.set_visible(false)
					library.current_element_open.open = false 
					library.current_element_open = nil 
				end
			end
			
			library:connection(tab_holder.MouseButton1Click, cfg.open_tab)
			
			return setmetatable(cfg, library) 
		end

		function library:column(path, options)
			local cfg = {}

			local holder = path or self.holder
			local reorderable = options and options.reorderable == true

			-- Main-tab columns are content-height children of the tab's one shared
			-- scroller. Standalone panels (Style, Configurations, Music, Preview,
			-- Playerlist) keep their original full-height/flex layout so they cannot
			-- overflow or collapse after the main-tab scrolling improvement.
			local column = library:create("Frame", {
				Parent = holder,
				BackgroundTransparency = 1,
				Name = "\0",
				BorderColor3 = rgb(0, 0, 0),
				Size = reorderable and dim2(1, 0, 0, 0) or dim2(1, 0, 1, 0),
				BorderSizePixel = 0,
				BackgroundColor3 = themes.preset.inline,
			}) library:apply_theme(column, "inline", "BackgroundColor3")

			local column_layout = library:create("UIListLayout", {
				Parent = column,
				Padding = dim(0, 4),
				SortOrder = Enum.SortOrder.LayoutOrder,
			})
			if not reorderable then column_layout.VerticalFlex = Enum.UIFlexAlignment.Fill end

			if reorderable then
				local function update_column_height()
					column.Size = dim2(1, 0, 0, max(column_layout.AbsoluteContentSize.Y, holder.AbsoluteSize.Y))
				end
				library:connection(column_layout:GetPropertyChangedSignal("AbsoluteContentSize"), update_column_height)
				library:connection(holder:GetPropertyChangedSignal("AbsoluteSize"), update_column_height)
				task.defer(update_column_height)
			end

			cfg["holder"] = column

			-- Section drag-to-reorder is opt-in (only the main window's tab
			-- columns request it -- Style/Configurations/ESP Preview/Playerlist/
			-- Music all build their own layout through this same function and
			-- must not grow drag handles too).
			if options and options.reorderable then
				cfg.reorderable = true
				cfg.section_count = 0
				cfg.sections = {}
				cfg.section_names = {}
				cfg.indicator = library:create("Frame", {
					Parent = column,
					Name = "\0",
					BackgroundColor3 = rgb(80, 160, 255),
					BorderSizePixel = 0,
					Size = dim2(1, 0, 0, 3),
					ZIndex = 50,
					Visible = false,
				})
				insert(library.reorderable_columns, cfg)
			end

			return setmetatable(cfg, library)
		end

		function library:multi_section(options)
			local cfg = {
				names = options.names or {"First", "Second", "Third"}, 
				sections = {},
			}

			local section = library:create("Frame", {
				Parent = self.holder,
				Name = "",
				BorderColor3 = rgb(0, 0, 0),
				-- A tabbed multi-section is intentionally a substantial groupbox and
				-- keeps its own inner scrolling area.
				Size = self.reorderable and dim2(1, 0, 0, options.height or 360) or dim2(1, 0, 1, 0),
				BorderSizePixel = 0,
				BackgroundColor3 = themes.preset.inline
			}) library:apply_theme(section, "inline", "BackgroundColor3")
			
			local inline = library:create("Frame", {
				Parent = section,
				Name = "",
				Position = dim2(0, 1, 0, 1),
				BorderColor3 = rgb(0, 0, 0),
				Size = dim2(1, -2, 1, -2),
				BorderSizePixel = 0,
				BackgroundColor3 = themes.preset.outline
			}) library:apply_theme(inline, "outline", "BackgroundColor3") 
			
			local __background = library:create("Frame", {
				Parent = inline,
				Name = "",
				ClipsDescendants = true,
				Position = dim2(0, 1, 0, 1),
				BorderColor3 = rgb(0, 0, 0),
				Size = dim2(1, -2, 1, -2),
				BorderSizePixel = 0,
				ZIndex = 1,
				BackgroundColor3 = rgb(255, 255, 255)
			})
			
			local accent = library:create("Frame", {
				Parent = __background,
				Name = "",
				Size = dim2(1, 0, 0, 2),
				BorderColor3 = rgb(0, 0, 0),
				ZIndex = 3,
				BorderSizePixel = 0,
				BackgroundColor3 = themes.preset.accent
			}) library:apply_theme(accent, "accent", "BackgroundColor3")
			
			local UIGradient = library:create("UIGradient", {
				Parent = accent,
				Name = "",
				Rotation = 90,
				Color = rgbseq{rgbkey(0, rgb(255, 255, 255)), rgbkey(1, rgb(167, 167, 167))}
			}) 
			
			local UIGradient = library:create("UIGradient", {
				Parent = __background,
				Name = "",
				Rotation = 90,
				Color = rgbseq{rgbkey(0, rgb(41, 41, 55)), rgbkey(1, rgb(35, 35, 47))}
			}) library:apply_theme(UIGradient, "contrast", "Color") 
			
			local tab_holder = library:create("Frame", {
				Parent = __background,
				Name = "",
				ClipsDescendants = true,
				BackgroundTransparency = 1,
				Position = dim2(0, -1, 0, 0),
				BorderColor3 = rgb(0, 0, 0),
				Size = dim2(1, 2, 0, 21),
				BorderSizePixel = 0,
				BackgroundColor3 = rgb(255, 255, 255)
			}) 
			
			library:create("UIListLayout", {
				Parent = tab_holder,
				Name = "",
				FillDirection = Enum.FillDirection.Horizontal,
				HorizontalFlex = Enum.UIFlexAlignment.Fill,
				Padding = dim(0, -3),
				SortOrder = Enum.SortOrder.LayoutOrder
			})
			
			for _, tab in next, cfg.names do 
				local multi = {
					open = false, 
				} 

				-- Tab
					local tabb = library:create("TextButton", {
						Parent = tab_holder,
						Name = "",
						AutoButtonColor = false,
						FontFace = library.font,
						TextColor3 = themes.preset.text,
						BorderColor3 = rgb(0, 0, 0),
						Text = "",
						BorderSizePixel = 0,
						Size = dim2(0, 0, 1, 0),
						ZIndex = 1,
						TextSize = 12,
						BackgroundColor3 = themes.preset.outline
					}) library:apply_theme(tabb, "outline", "BackgroundColor3") 
					
					local background = library:create("Frame", {
						Parent = tabb,
						Name = "",
						Size = dim2(1, 0, 1, -2),
						Position = dim2(0, 1, 0, 1),
						BorderColor3 = rgb(0, 0, 0),
						ZIndex = 1,
						BorderSizePixel = 0,
						BackgroundColor3 = rgb(255, 255, 255)
					})
					
					local UIGradient = library:create("UIGradient", {
						Parent = background,
						Name = "",
						Rotation = 90,
						Color = rgbseq{rgbkey(0, rgb(41, 41, 55)), rgbkey(1, rgb(35, 35, 47))}
					}) library:apply_theme(UIGradient, "contrast", "Color")
					
					local text = library:create("TextLabel", {
						Parent = background,
						Name = "",
						FontFace = library.font,
						TextColor3 = themes.preset.text,
						BorderColor3 = rgb(0, 0, 0),
						Text = tab,
						BackgroundTransparency = 1,
						Size = dim2(1, 0, 1, 0),
						BorderSizePixel = 0,
						AutomaticSize = Enum.AutomaticSize.X,
						TextSize = 12,
						BackgroundColor3 = rgb(255, 255, 255)
					}) library:apply_theme(text, "accent", "TextColor3")
					
					local UIStroke = library:create("UIStroke", {
						Parent = text,
						Name = "",
						LineJoinMode = Enum.LineJoinMode.Miter
					})
				-- 

				-- Element Handler
					local ScrollingFrame = library:create("ScrollingFrame", {
						Parent = __background,
						Name = "",
						ScrollBarImageColor3 = themes.preset.accent,
						Active = true,
						MidImage = "rbxassetid://103468666327206",
						TopImage = "rbxassetid://103468666327206",
						BottomImage = "rbxassetid://103468666327206",
						AutomaticCanvasSize = Enum.AutomaticSize.Y,
						ScrollBarThickness = 2,
						Size = dim2(1, 0, 1, -20),
						Visible = false, 
						BackgroundTransparency = 1,
						Position = dim2(0, 0, 0, 24),
						BackgroundColor3 = rgb(255, 255, 255),
						BorderColor3 = rgb(0, 0, 0),
						BorderSizePixel = 0,
						ScrollBarThickness = 2,
						CanvasSize = dim2(0, 0, 0, 0)
					}) library:apply_theme(ScrollingFrame, "accent", "ScrollBarImageColor3") 
					
					local elements = library:create("Frame", {
						Parent = ScrollingFrame,
						Name = "",
						BorderColor3 = rgb(0, 0, 0),
						Size = dim2(1, 0, 0, 0),
						BorderSizePixel = 0,
						BackgroundColor3 = rgb(255, 255, 255)
					}) multi.holder = elements
					
					local UIListLayout = library:create("UIListLayout", {
						Parent = elements,
						Name = "",
						SortOrder = Enum.SortOrder.LayoutOrder,
						HorizontalAlignment = Enum.HorizontalAlignment.Center,
						Padding = dim(0, 4)
					})
					
					local UIPadding = library:create("UIPadding", {
						Parent = ScrollingFrame,
						Name = "",
						PaddingBottom = dim(0, 60)
					})
				--
				
				function multi:open_tab(bool) 
					ScrollingFrame.Visible = bool 
					UIGradient.Rotation = bool and -90 or 90
					tabb.Size = dim2(0, 0, 1, bool and 1 or 0)
					text.TextColor3 = bool and themes.preset.accent or themes.preset.text
				end

				library:connection(tabb.MouseButton1Click, function()
					for _, multi_s in next, cfg.sections do 
						multi_s:open_tab(false)
					end

					if library.current_element_open then 
						library.current_element_open.set_visible(false)
						library.current_element_open.open = false 
						library.current_element_open = nil 
					end

					multi:open_tab(true) 
				end)

				cfg.sections[#cfg.sections + 1] = setmetatable(multi, library)
			end 

			cfg.sections[1]:open_tab(true)

			return unpack(cfg.sections)
		end 

		function library:section(options)
			local cfg = {
				name = options.name or "Section", 
			}
			
			local section = library:create("Frame", {
				Parent = self.holder,
				Name = "\0",
				BorderColor3 = rgb(0, 0, 0),
				-- Main-tab groups become content-height; standalone panel sections keep
				-- their original full-height sizing and are managed by column flex.
				Size = self.reorderable and dim2(1, 0, 0, 82) or dim2(1, 0, 1, 0),
				BorderSizePixel = 0,
				BackgroundColor3 = themes.preset.inline
			}) library:apply_theme(section, "inline", "BackgroundColor3") 

			local inline = library:create("Frame", {
				Parent = section,
				Name = "\0",
				Position = dim2(0, 1, 0, 1),
				BorderColor3 = rgb(0, 0, 0),
				Size = dim2(1, -2, 1, -2),
				BorderSizePixel = 0,
				BackgroundColor3 = themes.preset.outline
			}) library:apply_theme(inline, "outline", "BackgroundColor3") 

			local background = library:create("Frame", {
				Parent = inline,
				Name = "\0",
				Position = dim2(0, 1, 0, 1),
				BorderColor3 = rgb(0, 0, 0),
				Size = dim2(1, -2, 1, -2),
				BorderSizePixel = 0,
				BackgroundColor3 = rgb(255, 255, 255)
			})

			local text = library:create("TextLabel", {
				Parent = background,
				FontFace = library.font,
				TextColor3 = themes.preset.text,
				BorderColor3 = rgb(0, 0, 0),
				Text = cfg.name,
				Name = "\0",
				BackgroundTransparency = 1,
				Position = dim2(0, 6, 0, 4),
				BorderSizePixel = 0,
				AutomaticSize = Enum.AutomaticSize.XY,
				TextSize = 12,
				BackgroundColor3 = rgb(255, 255, 255)
			})

			library:create("UIStroke", {
				Parent = text,
				LineJoinMode = Enum.LineJoinMode.Miter
			})

			local accent = library:create("Frame", {
				Parent = background,
				Name = "\0",
				BorderColor3 = rgb(0, 0, 0),
				Size = dim2(1, 0, 0, 2),
				BorderSizePixel = 0,
				BackgroundColor3 = themes.preset.accent
			}) library:apply_theme(accent, "accent", "BackgroundColor3") 

			local UIGradient = library:create("UIGradient", {
				Parent = accent,
				Rotation = 90,
				Color = rgbseq{
					rgbkey(0, rgb(255, 255, 255)),
					rgbkey(1, rgb(167, 167, 167))
				}
			})

			local UIGradient = library:create("UIGradient", {
				Parent = background,
				Rotation = 90,
				Color = rgbseq{
					rgbkey(0, rgb(41, 41, 55)),
					rgbkey(1, rgb(35, 35, 47))
				}
			}) library:apply_theme(UIGradient, "contrast", "Color") 

			local ScrollingFrame = library:create("ScrollingFrame", {
				Parent = background,
				ScrollBarImageColor3 = themes.preset.accent,
				Active = true,
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				ScrollBarThickness = 2,
				MidImage = "rbxassetid://103468666327206",
				TopImage = "rbxassetid://103468666327206",
				BottomImage = "rbxassetid://103468666327206",
				Size = dim2(1, 0, 1, -20),
				BackgroundTransparency = 1,
				Position = dim2(0, 0, 0, 20),
				BackgroundColor3 = rgb(255, 255, 255),
				BorderColor3 = rgb(0, 0, 0),
				BorderSizePixel = 0,
				CanvasSize = dim2(0, 0, 0, 0)
			}) library:apply_theme(ScrollingFrame, "accent", "ScrollBarImageColor3") 

			library:connection(ScrollingFrame:GetPropertyChangedSignal("CanvasPosition"), function()
				if library.current_element_open then 
					library.current_element_open.set_visible(false)
					library.current_element_open.open = false 
					library.current_element_open = nil
				end
			end) 

			local elements = library:create("Frame", {
				Parent = ScrollingFrame,
				Name = "\0",
				BorderColor3 = rgb(0, 0, 0),
				Size = dim2(1, 0, 0, 0),
				BorderSizePixel = 0,
				BackgroundColor3 = rgb(255, 255, 255)
			})
			cfg.holder = elements

			local element_layout = library:create("UIListLayout", {
				Parent = elements,
				Padding = dim(0, 8),
				HorizontalAlignment = Enum.HorizontalAlignment.Center,
				SortOrder = Enum.SortOrder.LayoutOrder
			})

			library:create("UIPadding", {
				Parent = ScrollingFrame,
				PaddingBottom = dim(0, 10)
			})

			-- Normal main-tab groupboxes expand to all controls; the tab owns the
			-- sole far-right scrollbar. Standalone panels deliberately skip this.
			if self.reorderable then
				local function update_section_height()
					local content_height = element_layout.AbsoluteContentSize.Y
					section.Size = dim2(1, 0, 0, max(content_height + 32, 82))
				end
				library:connection(element_layout:GetPropertyChangedSignal("AbsoluteContentSize"), update_section_height)
				task.defer(update_section_height)
			end

			-- Drag-to-reorder, opt-in per column (see library:column). The
			-- indicator's position is driven by LayoutOrder (half-steps between
			-- the two sections it'd land between) instead of manual Position math,
			-- so it rides the SAME UIListLayout the sections do rather than
			-- fighting it.
			if self.reorderable then
				self.section_count = self.section_count + 1
				section.LayoutOrder = self.section_count
				insert(self.sections, section)
				insert(self.section_names, cfg.name)

				local drag_stroke = library:create("UIStroke", {
					Parent = section,
					Color = rgb(80, 160, 255),
					Thickness = 2,
					Enabled = false,
				})

				-- owner.col is the column this section CURRENTLY lives in --
				-- kept in a table (not a plain local) because a cross-column
				-- move below reassigns it, and this same closure has to see
				-- the new value on the section's next drag.
				local owner = {col = self}
				local dragging = false
				local pending_target, pending_before, pending_col = nil, true, nil

				text.Active = true
				text:SetAttribute("_dragHandle", true)
				library:connection(text.InputBegan, function(input)
					if input.UserInputType == Enum.UserInputType.MouseButton1 then
						dragging = true
						drag_stroke.Enabled = true
					end
				end)

				library:connection(uis.InputChanged, function(input)
					if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
						local mouse_x, mouse_y = input.Position.X, input.Position.Y

						-- A groupbox's title can be dropped on the OTHER
						-- column of the same tab (left<->right), not just
						-- reordered within its own -- pick whichever
						-- reorderable column under the same parent the
						-- cursor is horizontally over.
						local target_col = owner.col
						for _, other in library.reorderable_columns do
							if other.holder.Parent == owner.col.holder.Parent then
								local pos, size = other.holder.AbsolutePosition, other.holder.AbsoluteSize
								if mouse_x >= pos.X and mouse_x <= pos.X + size.X then
									target_col = other
									break
								end
							end
						end

						local best, best_before, best_dist = nil, true, math.huge
						for _, sib in target_col.sections do
							if sib.Parent and sib ~= section then
								local pos, size = sib.AbsolutePosition, sib.AbsoluteSize
								local mid = pos.Y + size.Y / 2
								local dist = abs(mouse_y - mid)
								if dist < best_dist then
									best_dist = dist
									best = sib
									best_before = mouse_y < mid
								end
							end
						end

						-- LayoutOrder is an int on the real Instance (a
						-- half-step here silently truncates), but the
						-- indicator is purely cosmetic during the drag --
						-- close enough to show the right gap. The actual
						-- drop below re-sequences everyone with clean ints.
						target_col.indicator.LayoutOrder = best and (best_before and (best.LayoutOrder - 0.5) or (best.LayoutOrder + 0.5)) or 0.5
						target_col.indicator.Visible = true
						for _, col in library.reorderable_columns do
							if col ~= target_col then col.indicator.Visible = false end
						end
						pending_target = best
						pending_before = best_before
						pending_col = target_col
					end
				end)

				library:connection(uis.InputEnded, function(input)
					if dragging and input.UserInputType == Enum.UserInputType.MouseButton1 then
						dragging = false
						drag_stroke.Enabled = false
						for _, col in library.reorderable_columns do col.indicator.Visible = false end

						local dest = pending_col or owner.col
						if dest ~= owner.col then
							local src = owner.col
							for i, sib in src.sections do
								if sib == section then
									table.remove(src.sections, i)
									table.remove(src.section_names, i)
									break
								end
							end
							section.Parent = dest.holder
							insert(dest.sections, section)
							insert(dest.section_names, cfg.name)
							owner.col = dest
						end

						-- Re-sequence every section in the destination column
						-- with clean integer LayoutOrder values instead of
						-- reusing the indicator's (possibly truncated)
						-- half-step -- avoids ties/collisions accumulating
						-- over repeated drags.
						local ordered = {}
						for _, sib in dest.sections do
							if sib.Parent and sib ~= section then
								insert(ordered, sib)
							end
						end
						table.sort(ordered, function(a, b) return a.LayoutOrder < b.LayoutOrder end)
						local insert_at = #ordered + 1
						if pending_target and pending_target.Parent then
							for i, sib in ordered do
								if sib == pending_target then
									insert_at = pending_before and i or (i + 1)
									break
								end
							end
						end
						table.insert(ordered, insert_at, section)
						for i, sib in ordered do
							sib.LayoutOrder = i
						end

						pending_target = nil
						pending_before = true
						pending_col = nil
					end
				end)
			end

			return setmetatable(cfg, library)
		end

		function library:slider(options)
			local cfg = {
				name = options.name or nil,
				suffix = options.suffix or "",
				flag = options.flag or tostring(2^789),
				callback = options.callback or function() end, 
				visible = options.visible ~= false,
				tooltip = options.tooltip,
				input_disabled = options.input == true,
				custom_color = options.custom or nil; 

				min = options.min or options.minimum or 0,
				max = options.max or options.maximum or 100,
				intervals = options.interval or options.decimal or 1,
				default = options.default ~= nil and options.default or 10,

				dragging = false,
				value = options.default ~= nil and options.default or 10, 
			} 

			-- instances 
				local slider_REAL = library:create("TextLabel", {
					Parent = self.holder, 
					FontFace = library.font,
					TextColor3 = themes.preset.text,
					BorderColor3 = rgb(0, 0, 0),
					Text = "",
					Name = "slider",
					ZIndex = 1,
					-- Reserve the real label + track height. The old 12px automatic holder
					-- contained a zero-height child, so layouts measured only the label and
					-- allowed the visible track to overlap the following control.
					Size = dim2(1, -8, 0, cfg.name and 30 or 15),
					BorderSizePixel = 0,
					BackgroundTransparency = 1,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextYAlignment = Enum.TextYAlignment.Top,
					TextSize = 12,
					BackgroundColor3 = rgb(255, 255, 255)
				})
				
				local TEXT_LABEL; 
				if cfg.name then 
					local left_components = library:create("Frame", {
						Parent = slider_REAL,
						Name = "left_components",
						BackgroundTransparency = 1,
						Position = dim2(0, 2, 0, -1),
						BorderColor3 = rgb(0, 0, 0),
						Size = dim2(0, 0, 0, 14),
						BorderSizePixel = 0,
						BackgroundColor3 = rgb(255, 255, 255)
					})
					
					TEXT_LABEL = library:create("TextLabel", {
						Parent = left_components,
						FontFace = library.font,
						TextColor3 = themes.preset.text,
						BorderColor3 = rgb(0, 0, 0),
						Text = cfg.name,
						Name = "text",
						BackgroundTransparency = 1,
						Size = dim2(0, 0, 1, -1),
						BorderSizePixel = 0,
						AutomaticSize = Enum.AutomaticSize.X,
						TextSize = 12,
						BackgroundColor3 = rgb(255, 255, 255)
					}, "text")

					library:create("UIListLayout", {
						Parent = left_components,
						Padding = dim(0, 5),
						Name = "_",
						FillDirection = Enum.FillDirection.Horizontal
					})
				end 
				
				local bottom_components = library:create("Frame", {
					Parent = slider_REAL,
					Name = "bottom_components",
					Position = dim2(0, 0, 0, cfg.name and 15 or 0),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, 0, 0, 14),
					BorderSizePixel = 0,
					BackgroundTransparency = 1,
					BackgroundColor3 = rgb(255, 255, 255)
				})
				
				local slider = library:create("TextButton", {
					Parent = bottom_components,
					Name = "slider",
					Position = dim2(0, 0, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, -1, 0, 12),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.outline,
					Text = "",
					AutoButtonColor = false,
				}) library:apply_theme(slider, "outline", "BackgroundColor3") 

				if not cfg.input_disabled then 
					library:hoverify(slider_REAL, slider)
				end

				local inline = library:create("Frame", {
					Parent = slider,
					Name = "inline",
					Position = dim2(0, 1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, -2, 1, -2),
					BorderSizePixel = 0,
					ZIndex = 1;
					BackgroundColor3 = themes.preset.inline
				}) library:apply_theme(inline, "inline", "BackgroundColor3") 

				local background = library:create("Frame", {
					Parent = inline,
					Name = "background",
					Position = dim2(0, 1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, -2, 1, -2),
					BorderSizePixel = 0,
				}) 
				
				local contrast = library:create("Frame", {
					Parent = background,
					Name = "contrast",
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, 0, 1, 0),
					BorderSizePixel = 0,
					BackgroundColor3 = rgb(255, 255, 255)
				})
				
				local slidertext = library:create("TextLabel", {
					Parent = contrast,
					FontFace = library.font,
					TextColor3 = themes.preset.text,
					BorderColor3 = rgb(0, 0, 0),
					Text = "12.50/100.00",
					Name = "text",
					BackgroundTransparency = 1,
					Position = dim2(0, 0, 0, -1),
					Size = dim2(1, 0, 1, 0),
					BorderSizePixel = 0,
					TextSize = 12,
					ZIndex = 2,
					BackgroundColor3 = rgb(255, 255, 255)
				})
				
				local fill = library:create("Frame", {
					Parent = contrast,
					Name = "fill",
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, 0, 1, 0),
					BorderSizePixel = 0,
					BackgroundColor3 = cfg.custom_color or themes.preset.accent
				}) if not cfg.custom_color then library:apply_theme(fill, "accent", "BackgroundColor3") end; 
				
				local UIGradient = library:create("UIGradient", {
					Parent = fill,
					Rotation = 90,
					Color = rgbseq{
						rgbkey(0, rgb(255, 255, 255)),
						rgbkey(1, rgb(167, 167, 167))
					}
				})
				
				local UIGradient = library:create("UIGradient", {
					Parent = contrast,
					Rotation = 90,
					Color = rgbseq{
						rgbkey(0, rgb(41, 41, 55)),
						rgbkey(1, rgb(35, 35, 47))
					}
				}); library:apply_theme(UIGradient, "contrast", "Color")
				
				local UIGradient = library:create("UIGradient", {
					Parent = background,
					Rotation = 90,
					Color = rgbseq{
						rgbkey(0, rgb(255, 255, 255)),
						rgbkey(1, rgb(167, 167, 167))
					}
				})
				
				library:create("UIListLayout", {
					Parent = bottom_components,
					Padding = dim(0, 10),
					Name = "_",
					SortOrder = Enum.SortOrder.LayoutOrder
				})
			--  

			function cfg.set(value)
				if type(value) == "userdata" then 
					return 
				end

				cfg.value = math.clamp(library:round(value, cfg.intervals), cfg.min, cfg.max)

				local range = cfg.max - cfg.min
				local ratio = range ~= 0 and math.clamp((cfg.value - cfg.min) / range, 0, 1) or 0
				local fill_size = dim2(ratio, 0, 1, 0)
				if cfg.dragging then
					fill.Size = fill_size
				else
					library:tween(fill, {Size = fill_size})
				end
				slidertext.Text = tostring(cfg.value) .. cfg.suffix .. "/" .. tostring(cfg.max) .. cfg.suffix
				flags[cfg.flag] = cfg.value

				cfg.callback(flags[cfg.flag])
			end

			function cfg.set_element_visible(bool)
				slider_REAL.Visible = bool 

				if TEXT_LABEL then 
					TEXT_LABEL.Visible = bool 
				end 
			end

			if not cfg.input_disabled then 
				library:connection(uis.InputChanged, function(input)
					if cfg.dragging and input.UserInputType == Enum.UserInputType.MouseMovement then 
						local size_x = (input.Position.X - slider.AbsolutePosition.X) / slider.AbsoluteSize.X
						local value = ((cfg.max - cfg.min) * size_x) + cfg.min
						cfg.set(value)
					end
				end)

				library:connection(uis.InputEnded, function(input)
					if input.UserInputType == Enum.UserInputType.MouseButton1 then
						cfg.dragging = false 
					end 
				end)

				library:connection(slider.MouseButton1Down, function(x)
					cfg.dragging = true
					if slider.AbsoluteSize.X > 0 then
						local value = ((cfg.max - cfg.min) * math.clamp((x - slider.AbsolutePosition.X) / slider.AbsoluteSize.X, 0, 1)) + cfg.min
						cfg.set(value)
					end
				end)
			end

			if cfg.tooltip then 
				library:tool_tip({name = cfg.tooltip, path = slider_REAL})
			end

			cfg.set(cfg.default)
			cfg.set_element_visible(cfg.visible)
					
			config_flags[cfg.flag] = cfg.set

			library.config_flags[cfg.flag] = cfg.set
			library.visible_flags[cfg.flag] = cfg.set_element_visible

			return setmetatable(cfg, library) 
		end 

		function library:toggle(options)
			local cfg = {
				enabled = options.enabled or nil,
				name = options.name or "Toggle",
				flag = options.flag or tostring(random(1,9999999)),
				callback = options.callback or function() end,
				default = options.default or false,
				colorpicker = options.color or nil,
				visible = options.visible ~= false,
				tooltip = options.tooltip or nil,
			}

			-- instances
				local toggle_holder = library:create("TextButton", {
					Parent = self.holder,
					FontFace = library.font,
					TextColor3 = rgb(151, 151, 151),
					BorderColor3 = rgb(0, 0, 0),
					Text = "",
					Name = "toggle",
					ZIndex = 1,
					Size = dim2(1, -8, 0, 12),
					BorderSizePixel = 0,
					BackgroundTransparency = 1,
					TextXAlignment = Enum.TextXAlignment.Left,
					AutomaticSize = Enum.AutomaticSize.Y,
					TextYAlignment = Enum.TextYAlignment.Top,
					TextSize = 12,
					BackgroundColor3 = rgb(255, 255, 255)
				})
				
				local right_components = library:create("Frame", {
					Parent = toggle_holder,
					Name = "right_components",
					Position = dim2(1, -1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(0, 0, 0, 12),
					BorderSizePixel = 0,
					BackgroundColor3 = rgb(255, 255, 255)
				})
				cfg["right_holder"] = right_components
			
				local list = library:create("UIListLayout", {
					Parent = right_components,
					VerticalAlignment = Enum.VerticalAlignment.Center,
					FillDirection = Enum.FillDirection.Horizontal,
					HorizontalAlignment = Enum.HorizontalAlignment.Right,
					Padding = dim(0, 4),
					Name = "list",
					SortOrder = Enum.SortOrder.LayoutOrder
				})
			
				library:create("UIPadding", {
					Parent = toggle_holder
				})
			
				local left_components = library:create("Frame", {
					Parent = toggle_holder,
					Name = "left_components",
					BackgroundTransparency = 1,
					Position = dim2(0, 0, 0, 0),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(0, 0, 0, 14),
					BorderSizePixel = 0,
					BackgroundColor3 = rgb(255, 255, 255)
				})
				
				local text = library:create("TextLabel", {
					Parent = left_components,
					FontFace = library.font,
					TextColor3 = themes.preset.text,
					BorderColor3 = rgb(0, 0, 0),
					Text = cfg.name,
					Name = "text",
					BackgroundTransparency = 1,
					Size = dim2(0, 0, 1, -1),
					BorderSizePixel = 0,
					AutomaticSize = Enum.AutomaticSize.X,
					TextSize = 12,
					BackgroundColor3 = rgb(255, 255, 255)
				})
			
				library:create("UIStroke", {
					Parent = text,
					LineJoinMode = Enum.LineJoinMode.Miter
				})
			
				library:create("UIListLayout", {
					Parent = left_components,
					Padding = dim(0, 5),
					Name = "_",
					FillDirection = Enum.FillDirection.Horizontal
				})
			
				local toggle = library:create("TextButton", {
					Parent = left_components,
					Name = "!toggle",
					Text = "",
					AutoButtonColor = false,
					Position = dim2(0, 0, 0, 2),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(0, 14, 0, 14),
					BorderSizePixel = 0,
					ZIndex = 1, 
					BackgroundColor3 = themes.preset.outline
				}) library:apply_theme(toggle, "outline", "BackgroundColor3") 
				library:apply_theme(toggle, "accent", "BackgroundColor3") 

				local inline = library:create("Frame", {
					Parent = toggle,
					Name = "inline",
					Position = dim2(0, 1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, -2, 1, -2),
					BorderSizePixel = 0,
					ZIndex = 2;
					BackgroundColor3 = themes.preset.inline
				}) library:apply_theme(inline, "inline", "BackgroundColor3") 
			
				local accent = library:create("Frame", {
					Parent = inline,
					BackgroundTransparency = 1;
					ZIndex = 3;
					Name = "background",
					Position = dim2(0, 1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, -2, 1, -2),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.accent
				})
				library:apply_theme(accent, "accent", "BackgroundColor3") 

				local UIGradient = library:create("UIGradient", {
					Parent = accent,
					Rotation = 90,
					Color = rgbseq{
						rgbkey(0, rgb(255, 255, 255)),
						rgbkey(1, rgb(167, 167, 167))
					}
				})

				local background = library:create("Frame", {
					Parent = inline,
					ZIndex = 2;
					Name = "background",
					Position = dim2(0, 1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, -2, 1, -2),
					BorderSizePixel = 0,
					BackgroundColor3 = rgb(255, 255, 255)
				})
				library:apply_theme(background, "accent", "BackgroundColor3") 

				local UIGradient = library:create("UIGradient", {
					Parent = background,
					Rotation = 90,
					Name = "_",
					Color = rgbseq{
						rgbkey(0, rgb(41, 41, 55)),
						rgbkey(1, rgb(35, 35, 47))
					}
				}) library:apply_theme(UIGradient, "contrast", "Color") 
			--  

			library:hoverify(toggle_holder, toggle)

			function cfg.set(bool)
				bool = bool and true or false
				cfg.enabled = bool
				library:tween(accent, {BackgroundTransparency = bool and 0 or 1})
				flags[cfg.flag] = bool
				
				cfg.callback(bool)
			end

			function cfg.set_element_visible(bool)
				toggle_holder.Visible = bool 
			end 
		
			library:connection(toggle_holder.MouseButton1Click, function()
				cfg.enabled = not cfg.enabled
		
				cfg.set(cfg.enabled)
			end)

			library:connection(toggle.MouseButton1Click, function()
				cfg.enabled = not cfg.enabled
		
				cfg.set(cfg.enabled)
			end)

			if cfg.tooltip then 
				library:tool_tip({name = cfg.tooltip, path = toggle_holder})
			end

			cfg.set(cfg.default)
			
			cfg.set_element_visible(cfg.visible)
			
			library.config_flags[cfg.flag] = cfg.set
			library.visible_flags[cfg.flag] = cfg.set_element_visible

			return setmetatable(cfg, library)
		end
		
		function library:colorpicker(options)
			local parent = self.right_holder
			
			local cfg = {
				name = options.name or "Color", 
				flag = options.flag or tostring(2^789),
				color = options.color or color(1, 1, 1), -- Default to white color if not provided
				alpha = options.alpha ~= nil and options.alpha or 1,
				callback = options.callback or function() end,
				right_holder = self.right_holder,
			}

			local dragging_sat = false 
			local dragging_hue = false 
			local dragging_alpha = false 

			local h, s, v = cfg.color:ToHSV() 
			local a = cfg.alpha 
			
			-- colorpicker button 
				local colorpicker_button = library:create("TextButton", {
					Parent = parent,
					Name = "outline",
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(0, 24, 0, 14),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.outline,
					Text = "",
					AutoButtonColor = false,
				}) library:apply_theme(colorpicker_button, "outline", "BackgroundColor3") 
			
				local inline = library:create("Frame", {
					Parent = colorpicker_button,
					Name = "inline",
					ZIndex = 2;
					Position = dim2(0, 1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, -2, 1, -2),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.inline
				}) library:apply_theme(inline, "inline", "BackgroundColor3") 
			
				local handler = library:create("Frame", {
					Parent = inline,
					Name = "handler",
					ZIndex = 2;
					Position = dim2(0, 1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, -2, 1, -2),
					BorderSizePixel = 0,
					BackgroundColor3 = rgb(250, 165, 27)
				})

				library:hoverify(colorpicker_button, colorpicker_button)
			
				local UIGradient = library:create("UIGradient", {
					Parent = handler,
					Rotation = 90,
					Color = rgbseq{
						rgbkey(0, rgb(255, 255, 255)),
						rgbkey(1, rgb(167, 167, 167))
					}
				})
			-- 

			-- colorpicker instances
				local colorpicker_holder = library:create("CanvasGroup", {
					Parent = sgui,
					Name = "colorpicker",
					Position = dim2(0, colorpicker_button.AbsolutePosition.X + 1, 0, colorpicker_button.AbsolutePosition.Y + 17),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(0, 190, 0, 210),
					GroupTransparency = 1,
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.outline,
					Visible = false,
					ZIndex = 1
				}) library:apply_theme(colorpicker_holder, "outline", "BackgroundColor3")

				library:make_resizable(colorpicker_holder)
				
				local window_inline = library:create("Frame", {
					Parent = colorpicker_holder,
					Name = "window_inline",
					Position = dim2(0, 1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, -2, 1, -2),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.accent
				}) library:apply_theme(window_inline, "accent", "BackgroundColor3") 
				
				local window_holder = library:create("Frame", {
					Parent = window_inline,
					Name = "window_holder",
					Position = dim2(0, 1, 0, 1),
					BorderColor3 = themes.preset.outline,
					Size = dim2(1, -2, 1, -2),
					BorderSizePixel = 0,
					BackgroundColor3 = rgb(255, 255, 255)
				})

				local UIGradient = library:create("UIGradient", {
					Parent = window_holder,
					Rotation = 90,
					Name = "_",
					Color = rgbseq{
					rgbkey(0, rgb(41, 41, 55)),
					rgbkey(1, rgb(35, 35, 47))
				}
				}) library:apply_theme(UIGradient, "contrast", "Color") 
				
				local text = library:create("TextLabel", {
					Parent = window_holder,
					FontFace = library.font,
					TextColor3 = themes.preset.text,
					BorderColor3 = rgb(0, 0, 0),
					Text = cfg.name,
					Name = "text",
					BackgroundTransparency = 1,
					Position = dim2(0, 2, 0, 4),
					BorderSizePixel = 0,
					AutomaticSize = Enum.AutomaticSize.XY,
					TextSize = 12,
					BackgroundColor3 = rgb(255, 255, 255)
				})
				
				library:create("UIStroke", {
					Parent = text,
					LineJoinMode = Enum.LineJoinMode.Miter
				})
				
				library:create("UIPadding", {
					Parent = window_holder,
					Name = "_",
					PaddingBottom = dim(0, 4),
					PaddingRight = dim(0, 4),
					PaddingLeft = dim(0, 4)
				})
				
				local main_holder = library:create("Frame", {
					Parent = window_holder,
					Name = "main_holder",
					Position = dim2(0, 0, 0, 20),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, 0, 1, -40),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.inline
				}) library:apply_theme(main_holder, "inline", "BackgroundColor3") 
				
				cfg.holder = library:create( "Frame" , {
					Parent = colorpicker_holder;
					Name = "\0";
					Position = dim2(0, 6, 1, -21);
					BorderColor3 = rgb(0, 0, 0);
					Size = dim2(1, -120, 0, 0);
					BorderSizePixel = 0;
				});
				
				local RainbowToggle = setmetatable(cfg, library):toggle({name = "Rainbow", flag = cfg.flag .. "_RAINBOW_FLAG"})

				cfg.holder = library:create( "Frame" , {
					Parent = colorpicker_holder;
					Name = "\0";
					Position = dim2(1, 2, 1, -23);
					BorderColor3 = rgb(0, 0, 0);
					AnchorPoint = vec2(1, 0);
					Size = dim2(1, -80, 0, 0);
					BorderSizePixel = 0;
				});
				
				local section = setmetatable(cfg, library)
				section:button_holder({})
				section:button({name = "Copy", callback = function()
					library.copied_flag = flags[cfg.flag]
					library.is_rainbow = cfg.flag .. "_RAINBOW_FLAG"
				end})
				section:button({name = "Paste", callback = function()
					RainbowToggle.set(library.is_rainbow)
					cfg.set(library.copied_flag.Color, library.copied_flag.Transparency)
				end})

				local main_holder_inline = library:create("Frame", {
					Parent = main_holder,
					Name = "main_holder_inline",
					Position = dim2(0, 1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, -2, 1, -2),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.outline
				}) library:apply_theme(main_holder_inline, "outline", "BackgroundColor3") 
				
				local main_holder_background = library:create("Frame", {
					Parent = main_holder_inline,
					Name = "main_holder_background",
					Position = dim2(0, 1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, -2, 1, -2),
					BorderSizePixel = 0,
					BackgroundColor3 = rgb(255, 255, 255)
				})
				
				local UIGradient = library:create("UIGradient", {
					Parent = main_holder_background,
					Rotation = 90,
					Name = "_",
					Color = rgbseq{
						rgbkey(0, rgb(41, 41, 55)),
						rgbkey(1, rgb(35, 35, 47))
					}
				}) library:apply_theme(UIGradient, "contrast", "Color") 
				
				library:create("UIPadding", {
					Parent = main_holder_background,
					PaddingTop = dim(0, 4),
					Name = "_",
					PaddingBottom = dim(0, 4),
					PaddingRight = dim(0, 4),
					PaddingLeft = dim(0, 4)
				})
				
				local alpha = library:create("TextButton", {
					Parent = main_holder_background,
					AnchorPoint = vec2(0, 0.5),
					Name = "alpha",
					Position = dim2(0, 0, 1, -8),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, -20, 0, 14),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.inline,
					Text = "",
					AutoButtonColor = false,
				}) library:apply_theme(alpha, "inline", "BackgroundColor3") 
				
				local outline = library:create("Frame", {
					Parent = alpha,
					Name = "outline",
					Position = dim2(0, 1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, -2, 1, -2),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.outline
				}) library:apply_theme(outline, "outline", "BackgroundColor3") 
				
				local alpha_drag = library:create("Frame", {
					Parent = outline,
					Name = "alpha_drag",
					Position = dim2(0, 1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, -2, 1, -2),
					BorderSizePixel = 0,
					BackgroundColor3 = rgb(0, 221, 255)
				})
				
				local alphaind = library:create("ImageLabel", {
					Parent = alpha_drag,
					ScaleType = Enum.ScaleType.Tile,
					BorderColor3 = rgb(0, 0, 0),
					Image = "rbxassetid://18274452449",
					BackgroundTransparency = 1,
					Name = "alphaind",
					Size = dim2(1, 0, 1, 0),
					TileSize = dim2(0, 6, 0, 6),
					BorderSizePixel = 0,
					BackgroundColor3 = rgb(255, 255, 255)
				})
				
				local UIGradient = library:create("UIGradient", {
					Parent = alphaind,
					Transparency = numseq{
						numkey(0, 0),
						numkey(1, 1)
					}
				})
				
				local alpha_picker = library:create("Frame", {
					Parent = alpha_drag,
					Name = "alpha_picker",
					BorderMode = Enum.BorderMode.Inset,
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(0, 4, 1, 0),
					BackgroundColor3 = rgb(255, 255, 255)
				})
				
				local hue = library:create("TextButton", {
					Parent = main_holder_background,
					AnchorPoint = vec2(1, 0),
					Name = "hue",
					Position = dim2(1, -1, 0, 0),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(0, 14, 1, -20),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.inline,
					Text = "",
					AutoButtonColor = false
				})
				
				local outline = library:create("Frame", {
					Parent = hue,
					Name = "outline",
					Position = dim2(0, 1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, -2, 1, -2),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.outline
				})
				
				local Frame = library:create("Frame", {
					Parent = outline,
					Position = dim2(0, 1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, -2, 1, -2),
					BorderSizePixel = 0,
					BackgroundColor3 = rgb(255, 255, 255)
				})
				
				local UIGradient = library:create("UIGradient", {
					Parent = Frame,
					Rotation = 270,
					Color = rgbseq{
						rgbkey(0, rgb(255, 0, 0)),
						rgbkey(0.17000000178813934, rgb(255, 255, 0)),
						rgbkey(0.33000001311302185, rgb(0, 255, 0)),
						rgbkey(0.5, rgb(0, 255, 255)),
						rgbkey(0.6700000166893005, rgb(0, 0, 255)),
						rgbkey(0.8299999833106995, rgb(255, 0, 255)),
						rgbkey(1, rgb(255, 0, 0))
					}
				}) 
				
				local hue_picker = library:create("Frame", {
					Parent = Frame,
					Name = "hue_picker",
					BorderMode = Enum.BorderMode.Inset,
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, 0, 0, 4),
					BackgroundColor3 = rgb(255, 255, 255)
				})
				
				local visualize = library:create("Frame", {
					Parent = main_holder_background,
					AnchorPoint = vec2(1, 1),
					Name = "visualize",
					Position = dim2(1, -1, 1, -1),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(0, 14, 0, 14),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.inline
				}) library:apply_theme(visualize, "inline", "BackgroundColor3") 
				
				local outline = library:create("Frame", {
					Parent = visualize,
					Size = dim2(1, -2, 1, -2),
					Name = "outline",
					Active = true,
					BorderColor3 = rgb(0, 0, 0),
					Position = dim2(0, 1, 0, 1),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.outline
				}) library:apply_theme(outline, "outline", "BackgroundColor3") 
				
				local visualize = library:create("Frame", {
					Parent = outline,
					Size = dim2(1, -2, 1, -2),
					Name = "visualize",
					Active = true,
					BorderColor3 = rgb(0, 0, 0),
					Position = dim2(0, 1, 0, 1),
					BorderSizePixel = 0,
					BackgroundColor3 = rgb(0, 221, 255)
				})
				
				local satval_picker = library:create("Frame", {
					Parent = main_holder_background,
					Name = "satval_picker",
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, -20, 1, -20),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.inline
				}) library:apply_theme(satval_picker, "inline", "BackgroundColor3") 
				
				local outline = library:create("Frame", {
					Parent = satval_picker,
					Name = "outline",
					Position = dim2(0, 1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, -2, 1, -2),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.outline
				}) library:apply_theme(outline, "outline", "BackgroundColor3") 
				
				local colorpicker = library:create("Frame", {
					Parent = outline,
					Name = "colorpicker",
					Position = dim2(0, 1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, -2, 1, -2),
					BorderSizePixel = 0,
					BackgroundColor3 = rgb(0, 221, 255)
				})
				
				local sat = library:create("TextButton", {
					Parent = colorpicker,
					Name = "sat",
					Size = dim2(1, 0, 1, 0),
					BorderColor3 = rgb(0, 0, 0),
					ZIndex = 2,
					BorderSizePixel = 0,
					BackgroundColor3 = rgb(255, 255, 255),
					Text = "",
					AutoButtonColor = false,
				})
				
				local UIGradient = library:create("UIGradient", {
					Parent = sat,
					Rotation = 270,
					Transparency = numseq{
						numkey(0, 0),
						numkey(1, 1)
					},
					Color = rgbseq{
						rgbkey(0, rgb(0, 0, 0)),
						rgbkey(1, rgb(0, 0, 0))
					}
				})
				
				local val = library:create("TextButton", {
					Parent = colorpicker,
					Name = "val",
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, 0, 1, 0),
					BorderSizePixel = 0,
					BackgroundColor3 = rgb(255, 255, 255),
					Text = "",
					AutoButtonColor = false,
				})
				
				local UIGradient = library:create("UIGradient", {
					Parent = val,
					Transparency = numseq{
						numkey(0, 0),
						numkey(1, 1)
					}
				})
				
				local satval_picker_REAL = library:create("Frame", {
					Parent = colorpicker,
					Name = "satval_picker_REAL",
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(0, 2, 0, 2),
					BorderSizePixel = 1,
					BackgroundColor3 = rgb(255, 255, 255),
					ZIndex = 3, 
				})
			-- 
				
			function cfg.set_visible(bool)
				if bool then
					if library.current_element_open and library.current_element_open ~= cfg then
						library.current_element_open.set_visible(false)
						library.current_element_open.open = false
					end

					library.current_element_open = cfg
					colorpicker_holder.Position = dim2(0, colorpicker_button.AbsolutePosition.X + 1, 0, colorpicker_button.AbsolutePosition.Y + 17)
					colorpicker_holder.Visible = true
					colorpicker_holder.GroupTransparency = 1
					library:tween(colorpicker_holder, {GroupTransparency = 0})
				else
					library:tween(colorpicker_holder, {GroupTransparency = 1})
					task.delay(0.22, function()
						if not cfg.open then colorpicker_holder.Visible = false end
					end)
				end
			end

			library:connection(colorpicker_button.MouseButton1Click, function()
				cfg.open = not cfg.open

				cfg.set_visible(cfg.open) 
			end)

			function cfg.set(color, alpha)
				if color then 
					h, s, v = color:ToHSV()
				end 
			
				if alpha then 
					a = alpha
				end 
			
				local hsv_position = Color3.fromHSV(h, s, v)
				local Color = Color3.fromHSV(h, s, v)
				
				local value = 1 - h
				local offset = (value < 1) and 0 or -4
				hue_picker.Position = dim2(0, 0, value, offset)

				local offset = (a < 1) and 0 or -4
				alpha_picker.Position = dim2(a, offset, 0, 0)

				alpha_drag.BackgroundColor3 = Color3.fromHSV(h, s, v)
				
				visualize.BackgroundColor3 = Color
				handler.BackgroundColor3 = Color 

				colorpicker.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
				
				cfg.color = Color
				cfg.alpha = a
				
				local s_offset = (s < 1) and 0 or -3
				local v_offset = (1 - v < 1) and 0 or -3
				satval_picker_REAL.Position = dim2(s, s_offset, 1 - v, v_offset)

				flags[cfg.flag] = {} 
				flags[cfg.flag]["Color"] = Color
				flags[cfg.flag]["Transparency"] = a
			
				cfg.callback(Color, a)
			end

			function cfg.update_color() 
				local mouse = uis:GetMouseLocation() 

				if dragging_sat then	
					s = math.clamp((vec2(mouse.X, mouse.Y - gui_offset) - val.AbsolutePosition).X / val.AbsoluteSize.X, 0, 1)
					v = 1 - math.clamp((vec2(mouse.X, mouse.Y - gui_offset) - sat.AbsolutePosition).Y / sat.AbsoluteSize.Y, 0, 1)
				elseif dragging_hue then 
					h = math.clamp(1 - (vec2(mouse.X, mouse.Y - gui_offset) - hue.AbsolutePosition).Y / hue.AbsoluteSize.Y, 0, 1)
				elseif dragging_alpha then 
					a = math.clamp((vec2(mouse.X, mouse.Y - gui_offset) - alpha.AbsolutePosition).X / alpha.AbsoluteSize.X, 0, 1)
				end

				cfg.set(nil, nil)
			end
			
			library:connection(alpha.MouseButton1Down, function()
				dragging_alpha = true 
			end)

			library:connection(hue.MouseButton1Down, function()
				dragging_hue = true 
			end)

			library:connection(sat.MouseButton1Down, function()
				dragging_sat = true  
			end)

			library:connection(uis.InputEnded, function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 then
					dragging_sat = false
					dragging_hue = false
					dragging_alpha = false 
				end
			end)

			library:connection(uis.InputChanged, function(input)
				if (dragging_sat or dragging_hue or dragging_alpha) and input.UserInputType == Enum.UserInputType.MouseMovement then
					cfg.update_color() 
				end
			end)	

			library:spawn(function(token)
				while not token.cancelled and not library.unloaded do
					task.wait()
					if flags[cfg.flag .. "_RAINBOW_FLAG"] then 
						cfg.set(
							hsv(math.abs(math.sin(tick())), 
							s, 
							v
						), a) 
					end     
				end     
			end)

			cfg.set(cfg.color, cfg.alpha)

			library.config_flags[cfg.flag] = cfg.set
		
			return setmetatable(cfg, library) 
		end

		function library:keybind(options)
			local parent = self.right_holder

			local cfg = {
				flag = options.flag or "SET ME A FLAG NOWWW!!!!",
				callback = options.callback or function() end,
				open = false,
				binding = nil, 
				name = options.name or nil, 
				ignore_key = options.ignore or false, 

				key = options.key or nil,
				mode = options.mode or "toggle",
				active = options.default or false,
				list_mode = options.list_mode or "always", -- "always" or "active_only"

				hold_instances = {},
			}

			flags[cfg.flag] = {} 
			
			local KEYBIND_ELEMENT;
			if cfg.name then 
				KEYBIND_ELEMENT = library:create("TextLabel", {
					Parent = library.keybind_list,
					Name = "",
					FontFace = library.font,
					TextColor3 = themes.preset.text,
					BorderColor3 = rgb(0, 0, 0),
					Text = "[ Toggle ] " .. tostring(options.name) .. " - none",
					Size = dim2(1, -5, 0, 18),
					Visible = ((options.list_mode or "always") == "always") and (options.key ~= nil and options.key ~= "none"),
					TextTransparency = 0.5,
					Position = dim2(0, 5, 0, -1),
					BorderSizePixel = 0,
					BackgroundTransparency = 1,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd,
					AutomaticSize = Enum.AutomaticSize.Y,
					TextSize = 12,
					BackgroundColor3 = themes.preset.text
				}, "text")
			end 

			local element_outline = library:create("TextButton", {
				Parent = parent,
				Name = "",
				BorderColor3 = rgb(0, 0, 0),
				Text = "", 
				Size = dim2(0, 24, 0, 14),
				BorderSizePixel = 0,
				AutomaticSize = Enum.AutomaticSize.X,
				BackgroundColor3 = themes.preset.outline
			}) library:apply_theme(element_outline, "outline", "BackgroundColor3")

			library:create("UIPadding", {
				Parent = element_outline,
				PaddingRight = dim(0, 2),
			})

			local instance = library:hoverify(element_outline, element_outline)
			instance.Size = dim2(1, 2, 1, 0)

			local inline = library:create("Frame", {
				Parent = element_outline,
				Name = "",
				Position = dim2(0, 1, 0, 1),
				BorderColor3 = rgb(0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.X,
				Size = dim2(1, -2, 1, -2),
				ZIndex = 2;
				BorderSizePixel = 0,
				BackgroundColor3 = themes.preset.inline
			}) library:apply_theme(inline, "inline", "BackgroundColor3") 

			library:create("UIPadding", {
				Parent = inline,
				PaddingRight = dim(0, 2),
			})
			
			local handler = library:create("Frame", {
				Parent = inline,
				Name = "",
				ZIndex = 2;
				Position = dim2(0, 1, 0, 1),
				BorderColor3 = rgb(0, 0, 0),
				Size = dim2(1, -2, 1, -2),
				BorderSizePixel = 0,
				AutomaticSize = Enum.AutomaticSize.X,
				BackgroundColor3 = rgb(255, 255, 255)
			})

			local UIGradient = library:create("UIGradient", {
				Parent = handler,
				Name = "",
				Rotation = 90,
				Color = rgbseq{
					rgbkey(0, rgb(41, 41, 55)),
					rgbkey(1, rgb(35, 35, 47))
				}
			}); library:apply_theme(UIGradient, "contrast", "Color") 
			
			local key_text = library:create("TextLabel", {
				Parent = handler,
				Name = "",
				FontFace = library.font,
				TextColor3 = themes.preset.text,
				BorderColor3 = rgb(0, 0, 0),
				ZIndex = 2;
				Text = "b",
				Size = dim2(1, 0, 1, 0),
				BackgroundTransparency = 1,
				Position = dim2(0, 0, 0, -2),
				BorderSizePixel = 0,
				AutomaticSize = Enum.AutomaticSize.XY,
				TextSize = 12,
				BackgroundColor3 = rgb(255, 255, 255)
			})

			library:create("UIPadding", {
				Parent = key_text,
				PaddingLeft = dim(0, 3),
				PaddingRight = dim(0, 2),
			})
			
			-- mode selector
				local keybind_selector = library:create("Frame", {
					Parent = sgui,
					Name = "",
					Position = dim2(0, element_outline.AbsolutePosition.X + 1, 0, element_outline.AbsolutePosition.Y + 17),
					BorderColor3 = rgb(255, 255, 255),
					BorderSizePixel = 2,
					Visible = false, 
					AutomaticSize = Enum.AutomaticSize.XY,
					BackgroundColor3 = rgb(255, 255, 255)
				})
				
				library:create("UIListLayout", {
					Parent = keybind_selector,
					Name = "",
					SortOrder = Enum.SortOrder.LayoutOrder,
					HorizontalFlex = Enum.UIFlexAlignment.Fill,
					Padding = dim(0, 2)
				})
				
				local hold_button = library:create("TextButton", {
					Parent = keybind_selector,
					Name = "",
					FontFace = library.font,
					TextColor3 = themes.preset.text,
					BorderColor3 = rgb(0, 0, 0),
					Text = "hold",
					BackgroundTransparency = 1,
					AutomaticSize = Enum.AutomaticSize.XY,
					BorderSizePixel = 0,
					ZIndex = 2,
					TextSize = 12,
					BackgroundColor3 = rgb(255, 255, 255)
				})
				
				library:create("UIStroke", {
					Parent = hold_button,
					Name = "",
					LineJoinMode = Enum.LineJoinMode.Miter
				})
				
				library:create("UIPadding", {
					Parent = keybind_selector,
					Name = "",
					PaddingTop = dim(0, 3),
					PaddingBottom = dim(0, 5),
					PaddingRight = dim(0, 5),
					PaddingLeft = dim(0, 5)
				})
				
				local toggle_button = library:create("TextButton", {
					Parent = keybind_selector,
					Name = "",
					FontFace = library.font,
					TextColor3 = themes.preset.text,
					BorderColor3 = rgb(0, 0, 0),
					Text = "toggle",
					BackgroundTransparency = 1,
					AutomaticSize = Enum.AutomaticSize.XY,
					BorderSizePixel = 0,
					ZIndex = 2,
					TextSize = 12,
					BackgroundColor3 = rgb(255, 255, 255)
				})
				
				library:create("UIStroke", {
					Parent = toggle_button,
					Name = "",
					LineJoinMode = Enum.LineJoinMode.Miter
				})
				
				local always_button = library:create("TextButton", {
					Parent = keybind_selector,
					Name = "",
					FontFace = library.font,
					TextColor3 = themes.preset.text,
					BorderColor3 = rgb(0, 0, 0),
					Text = "always",
					BackgroundTransparency = 1,
					AutomaticSize = Enum.AutomaticSize.XY,
					BorderSizePixel = 0,
					ZIndex = 2,
					TextSize = 12,
					BackgroundColor3 = rgb(255, 255, 255)
				})
				
				library:create("UIStroke", {
					Parent = always_button,
					Name = "",
					LineJoinMode = Enum.LineJoinMode.Miter
				})
				
				local UIGradient = library:create("UIGradient", {
					Parent = keybind_selector,
					Name = "",
					Rotation = 90,
					Color = rgbseq{
						rgbkey(0, rgb(41, 41, 55)),
						rgbkey(1, rgb(35, 35, 47))
					}
				}); library:apply_theme(UIGradient, "contrast", "Color")
				
				local UIStroke = library:create("UIStroke", {
					Parent = keybind_selector,
					Name = "",
					Color = themes.preset.inline,
					LineJoinMode = Enum.LineJoinMode.Miter,
					ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				})
			-- 

			-- init 
				function cfg.set_visible(bool)
					keybind_selector.Visible = bool
					keybind_selector.Position = dim2(0, element_outline.AbsolutePosition.X + 1, 0, element_outline.AbsolutePosition.Y + 17)

					if bool then 
						if library.current_element_open and library.current_element_open ~= cfg then 
							library.current_element_open.set_visible(false)
							library.current_element_open.open = false 
						end

						library.current_element_open = cfg 
					end
				end 

				function cfg.set_mode(mode) 
					cfg.mode = mode 

					if mode == "always" then
						cfg.set(true)
					elseif mode == "hold" then
						cfg.set(false)
					end

					flags[cfg.flag]["mode"] = mode
				end 

				function cfg.set(input)
					if type(input) == "boolean" then 
						local __cached = input 

						if cfg.mode == "always" then 
							__cached = true 
						end 

						cfg.active = __cached 
						flags[cfg.flag]["active"] = __cached 
						cfg.callback(__cached)
					elseif tostring(input):find("Enum") then 
						input = input.Name == "Escape" and "none" or input
						
						cfg.key = input or "none"	

						local _text = keys[cfg.key] or tostring(cfg.key):gsub("Enum.", "")
						local _text2 = (tostring(_text):gsub("KeyCode.", ""):gsub("UserInputType.", "")) or "none"
						cfg.key_name = _text2

						flags[cfg.flag]["mode"] = cfg.mode 
						flags[cfg.flag]["key"] = cfg.key 

						key_text.Text = string.lower(_text2)

						cfg.callback(cfg.active or false)
					elseif find({"toggle", "hold", "always"}, input) then 
						cfg.set_mode(input)

						if input == "always" then 
							cfg.active = true 
						end 

						cfg.callback(cfg.active or false)
					elseif type(input) == "table" then 
						input.key = type(input.key) == "string" and input.key ~= "none" and library:convert_enum(input.key) or input.key

						input.key = input.key == Enum.KeyCode.Escape and "none" or input.key
						cfg.key = input.key or "none"
						
						cfg.mode = input.mode or "toggle"

						if input.active then
							cfg.active = input.active
						end

						local text = tostring(cfg.key) ~= "Enums" and (keys[cfg.key] or tostring(cfg.key):gsub("Enum.", "")) or nil
						local __text = text and (tostring(text):gsub("KeyCode.", ""):gsub("UserInputType.", ""))
						
						key_text.Text = string.lower(__text) or "none"
						cfg.key_name = __text
					end 

					flags[cfg.flag] = {
						mode = cfg.mode,
						key = cfg.key, 
						active = cfg.active
					}
					
					if cfg.name then
						KEYBIND_ELEMENT.Visible = ((cfg.list_mode == "always") or cfg.active) and (cfg.key ~= nil and cfg.key ~= "none")

						library:tween(KEYBIND_ELEMENT, {
							TextTransparency = cfg.active and 0 or 0.5,
						})

						library:tween(KEYBIND_ELEMENT:FindFirstChildOfClass("UIStroke"), {
							Transparency = cfg.active and 0 or 0.5,
						})

						local text = tostring(cfg.key) ~= "Enums" and (keys[cfg.key] or tostring(cfg.key):gsub("Enum.", "")) or nil
						local __text = (text and tostring(text):gsub("KeyCode.", ""):gsub("UserInputType.", "")) or "none"

						KEYBIND_ELEMENT.Text = "[ " .. string.upper(string.sub(cfg.mode, 1, 1)) .. string.sub(cfg.mode, 2) .. " ] " .. cfg.name .. " - " .. __text .. (cfg.active and " (on)" or " (off)")
					end
				end


				-- ok bro its 30 april2025.. what is this code from october 2024 💀💀
				library:connection(hold_button.MouseButton1Click, function()
					cfg.set_mode("hold") 
					cfg.set_visible(false)
					cfg.open = false 
				end) 

				library:connection(toggle_button.MouseButton1Click, function()
					cfg.set_mode("toggle") 
					cfg.set_visible(false)
					cfg.open = false 
				end) 

				library:connection(always_button.MouseButton1Click, function()
					cfg.set_mode("always") 
					cfg.set_visible(false)
					cfg.open = false 
				end) 
				
				library:connection(element_outline.MouseButton2Click, function()
					cfg.open = not cfg.open 

					cfg.set_visible(cfg.open)
				end)

				library:connection(element_outline.MouseButton1Down, function()
					task.wait()
					key_text.Text = "none"	

					if cfg.binding then return end 

					cfg.binding = library:connection(uis.InputBegan, function(input, game_event)  
						local selected_key = input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode or input.UserInputType

						cfg.set(selected_key)

						cfg.binding:Disconnect() 
						cfg.binding = nil
					end)
				end)

				library:connection(uis.InputBegan, function(input, game_event) 
					local selected_key = input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode or input.UserInputType

					if not game_event then 
						if selected_key == cfg.key then 
							if cfg.mode == "toggle" then 
								cfg.active = not cfg.active
								cfg.set(cfg.active)
							elseif cfg.mode == "hold" then 
								cfg.set(true)
							end
						end
					end
				end)

				library:connection(uis.InputEnded, function(input, game_event) 
					if game_event then 
						return 
					end 

					local selected_key = input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode or input.UserInputType
		
					if selected_key == cfg.key then
						if cfg.mode == "hold" then 
							cfg.set(false)
						end
					end
				end)
		
				cfg.set({mode = cfg.mode, active = cfg.active, key = cfg.key})

				library.config_flags[cfg.flag] = cfg.set
			--

			library.config_flags[cfg.flag] = cfg.set

			function cfg.set_list_mode(mode)
				cfg.list_mode = mode == "Only When Active" and "active_only" or "always"
				if cfg.name then
					KEYBIND_ELEMENT.Visible = ((cfg.list_mode == "always") or cfg.active) and (cfg.key ~= nil)
				end
			end

			return setmetatable(cfg, library)
		end

		function library:dropdown(options)
			local parent = self.holder 

			local cfg = {
				name = options.name or nil,
				flag = options.flag or tostring(random(1,9999999)),

				items = options.items or {"1", "2", "3"},
				callback = options.callback or function() end,
				multi = options.multi or false,
				visible = options.visible ~= false,
				tooltip = options.tooltip,
				-- Opt-in searchable dropdown: use searchable = true (or search = true).
				searchable = options.searchable == true or options.Searchable == true
					or options.search == true or options.Search == true,
				search_placeholder = options.search_placeholder or options.SearchPlaceholder
					or options.placeholder or "Search...",

				open = false, 
				option_instances = {}, 
				multi_items = {}, 
				-- Search results need a bounded viewport rather than an ever-growing popup.
				scrolling = options.scrolling or options.searchable == true or options.Searchable == true
					or options.search == true or options.Search == true,
				ignore = options.ignore or nil,
			}

			cfg.default = options.default or (cfg.multi and {cfg.items[1]}) or cfg.items[1] or nil

			-- dropdown elements
				local dropdown_REAL = library:create("TextLabel", {
					Parent = parent,
					FontFace = library.font,
					TextColor3 = themes.preset.text,
					BorderColor3 = rgb(0, 0, 0),
					Text = "",
					Name = "dropdown",
					ZIndex = 2,
					Size = dim2(1, -8, 0, 12),
					BorderSizePixel = 0,
					BackgroundTransparency = 1,
					TextXAlignment = Enum.TextXAlignment.Left,
					AutomaticSize = Enum.AutomaticSize.Y,
					TextYAlignment = Enum.TextYAlignment.Top,
					TextSize = 12,
					BackgroundColor3 = rgb(255, 255, 255)
				})

				local main_text      
				if cfg.name then 
					local left_components = library:create("Frame", {
						Parent = dropdown_REAL,
						Name = "left_components",
						BackgroundTransparency = 1,
						Position = dim2(0, 2, 0, -1),
						BorderColor3 = rgb(0, 0, 0),
						Size = dim2(0, 0, 0, 14),
						BorderSizePixel = 0,
						BackgroundColor3 = rgb(255, 255, 255)
					})

					main_text = library:create("TextLabel", {
						Parent = left_components,
						FontFace = library.font,
						TextColor3 = themes.preset.text,
						BorderColor3 = rgb(0, 0, 0),
						Text = cfg.name,
						Name = "text",
						BackgroundTransparency = 1,
						Size = dim2(0, 0, 1, -1),
						BorderSizePixel = 0,
						AutomaticSize = Enum.AutomaticSize.X,
						TextSize = 12,
						BackgroundColor3 = rgb(255, 255, 255)
					})
					
					library:create("UIStroke", {
						Parent = main_text,
						LineJoinMode = Enum.LineJoinMode.Miter
					})
					
					library:create("UIListLayout", {
						Parent = left_components,
						Padding = dim(0, 5),
						Name = "_",
						FillDirection = Enum.FillDirection.Horizontal
					})

					local right_components = library:create("Frame", {
						Parent = dropdown_REAL,
						Name = "right_components",
						Position = dim2(1, -1, 0, 1),
						BorderColor3 = rgb(0, 0, 0),
						Size = dim2(0, 0, 0, 12),
						BorderSizePixel = 0,
						BackgroundColor3 = rgb(255, 255, 255)
					})
					cfg["right_holder"] = right_components
		
					local list = library:create("UIListLayout", {
						Parent = right_components,
						VerticalAlignment = Enum.VerticalAlignment.Center,
						FillDirection = Enum.FillDirection.Horizontal,
						HorizontalAlignment = Enum.HorizontalAlignment.Right,
						Padding = dim(0, 4),
						Name = "list",
						SortOrder = Enum.SortOrder.LayoutOrder
					})
				end 

				local bottom_components = library:create("Frame", {
					Parent = dropdown_REAL,
					Name = "bottom_components",
					Position = dim2(0, 0, 0, cfg.name and 15 or 0),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, 26, 0, 0),
					BorderSizePixel = 0,
					BackgroundColor3 = rgb(255, 255, 255)
				})
				
				local dropdown = library:create("TextButton", {
					Parent = bottom_components,
					Name = "dropdown",
					Position = dim2(0, 0, 0, 2),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, -27, 1, 18),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.outline,
					Text = "",
					AutoButtonColor = false, 
				}) library:apply_theme(dropdown, "outline", "BackgroundColor3") 
				
				library:hoverify(dropdown_REAL, dropdown)

				local inline = library:create("Frame", {
					Parent = dropdown,
					Name = "inline",
					ZIndex = 2;
					Position = dim2(0, 1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, -2, 1, -2),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.inline
				}) library:apply_theme(inline, "inline", "BackgroundColor3") 
				
				local background = library:create("Frame", {
					Parent = inline,
					Name = "background",
					Position = dim2(0, 1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, -2, 1, -2),
					ZIndex = 2;
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.accent
				}) library:apply_theme(background, "accent", "BackgroundColor3") 
				
				local contrast = library:create("Frame", {
					Parent = background,
					Name = "contrast",
					ZIndex = 2;
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, 0, 1, 0),
					BorderSizePixel = 0,
					BackgroundColor3 = rgb(255, 255, 255)
				})

				local plus = library:create("TextLabel", {
					Parent = contrast,
					TextWrapped = true,
					TextColor3 = themes.preset.text,
					BorderColor3 = rgb(0, 0, 0),
					ZIndex = 2;
					Text = "+",
					Name = "plus",
					Size = dim2(1, -4, 1, 0),
					Position = dim2(0, 0, 0, -1),
					BackgroundTransparency = 1,
					TextXAlignment = Enum.TextXAlignment.Right,
					FontFace = library.font,
					TextTruncate = Enum.TextTruncate.AtEnd,
					BorderSizePixel = 0,
					BackgroundColor3 = rgb(255, 255, 255)
				})
				
				library:create("UIStroke", {
					Parent = plus,
					LineJoinMode = Enum.LineJoinMode.Miter
				})
				
				local text = library:create("TextLabel", {
					Parent = contrast,
					FontFace = library.font,
					TextColor3 = themes.preset.text,
					ZIndex = 2;
					BorderColor3 = rgb(0, 0, 0),
					Text = "aa",
					Name = "text",
					Size = dim2(1, -4, 1, 0),
					Position = dim2(0, 4, 0, -1),
					BackgroundTransparency = 1,
					TextXAlignment = Enum.TextXAlignment.Left,
					BorderSizePixel = 0,
					TextTruncate = Enum.TextTruncate.AtEnd,
					TextSize = 12,
					BackgroundColor3 = rgb(255, 255, 255)
				})
				
				library:create("UIStroke", {
					Parent = text,
					LineJoinMode = Enum.LineJoinMode.Miter
				})
				
				local UIGradient = library:create("UIGradient", {
					Parent = contrast,
					Rotation = 90,
					Color = rgbseq{
						rgbkey(0, rgb(41, 41, 55)),
						rgbkey(1, rgb(35, 35, 47))
					}
				}) library:apply_theme(UIGradient, "contrast", "Color") 
				
				local UIGradient = library:create("UIGradient", {
					Parent = background,
					Rotation = 90,
					Color = rgbseq{
						rgbkey(0, rgb(255, 255, 255)),
						rgbkey(1, rgb(167, 167, 167))
					}
				}) library:apply_theme(UIGradient, "contrast", "Color") 
				
				library:create("UIListLayout", {
					Parent = bottom_components,
					Padding = dim(0, 10),
					Name = "_",
					SortOrder = Enum.SortOrder.LayoutOrder
				})     
			--

			-- dropdown holder
				local dropdown_holder = library:create("CanvasGroup", {
					Parent = sgui,
					BorderColor3 = rgb(0, 0, 0),
					Name = "dropdown_holder",
					BackgroundTransparency = 1,
					GroupTransparency = 1,
					Position = dim2(0, dropdown.AbsolutePosition.X + 1, 0, dropdown.AbsolutePosition.Y + 22),
					Size = dim2(0, dropdown.AbsoluteSize.X, 0, cfg.scrolling and 180 or 0),
					BorderSizePixel = 0,
					AutomaticSize = cfg.scrolling and Enum.AutomaticSize.None or Enum.AutomaticSize.Y,
					BackgroundColor3 = themes.preset.outline,
					Visible = false
				})
				
				local inline = library:create("Frame", {
					Parent = dropdown_holder,
					Size = dim2(1, -2, 1, 2),
					Name = "inline",
					Position = dim2(0, 1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					ZIndex = 2,
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.inline
				}) library:apply_theme(inline, "inline", "BackgroundColor3") 
				
				local background; 
				if not cfg.scrolling then 
					background = library:create("Frame", {
						Parent = inline,
						BorderColor3 = rgb(0, 0, 0),
						Name = "background",
						BackgroundTransparency = 1,
						Position = dim2(0, 1, 0, 1),
						Size = dim2(1, -2, 1, 1),
						ZIndex = 2,
						BorderSizePixel = 0,
						BackgroundColor3 = themes.preset.accent
					})
					library:apply_theme(background, "accent", "BackgroundColor3") 
				else 
					background = library:create("ScrollingFrame", {
						Parent = inline,
						BorderColor3 = rgb(0, 0, 0),
						Name = "background",
						BackgroundTransparency = 1,
						MidImage = "rbxassetid://103468666327206",
						TopImage = "rbxassetid://103468666327206",
						BottomImage = "rbxassetid://103468666327206",
						Position = dim2(0, 1, 0, 1),
						Size = dim2(1, -2, 1, 1),
						ZIndex = 2,
						BorderSizePixel = 0,
						BackgroundColor3 = themes.preset.accent,
						CanvasSize = dim2(0, 0, 0, 0),
						AutomaticCanvasSize = Enum.AutomaticSize.Y,
						ScrollBarThickness = 2,
						ScrollBarImageColor3 = themes.preset.accent
					})
					library:apply_theme(background, "accent", "BackgroundColor3") 
					library:apply_theme(background, "accent", "ScrollBarImageColor3") 
				end 
				
				local contrast = library:create("Frame", {
					Parent = background,
					Name = "contrast",
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, 0, 1, -3),
					BorderSizePixel = 0,
					ZIndex = 2, 
					BackgroundColor3 = rgb(255, 255, 255),
					AutomaticSize = cfg.scrolling and Enum.AutomaticSize.Y or Enum.AutomaticSize.None,
				}); 

				library:create("UIPadding", {
					Parent = contrast,
					PaddingTop = dim(0, 2),
					PaddingBottom = dim(0, 2),
					PaddingRight = dim(0, 0),
					PaddingLeft = dim(0, 4)
				})
				
				local UIGradient = library:create("UIGradient", {
					Parent = contrast,
					Rotation = 90,
					Color = rgbseq{
						rgbkey(0, rgb(41, 41, 55)),
						rgbkey(1, rgb(35, 35, 47))
					}
				}) library:apply_theme(UIGradient, "contrast", "Color") 
			
				library:create("UIListLayout", {
					Parent = contrast,
					Padding = dim(0, 5),
					SortOrder = Enum.SortOrder.LayoutOrder
				}) library:apply_theme(UIGradient, "contrast", "Color") 

				local search_box
				if cfg.searchable then
					search_box = library:create("TextBox", {
						Parent = contrast,
						Name = "search",
						LayoutOrder = -1,
						FontFace = library.font,
						TextColor3 = themes.preset.text,
						PlaceholderColor3 = themes.preset.text,
						PlaceholderText = cfg.search_placeholder,
						Text = "",
						ClearTextOnFocus = false,
						TextSize = 12,
						TextXAlignment = Enum.TextXAlignment.Left,
						Size = dim2(1, -4, 0, 18),
						BorderSizePixel = 0,
						BackgroundColor3 = themes.preset.inline,
						ZIndex = 3,
					})
					library:apply_theme(search_box, "inline", "BackgroundColor3")
					library:apply_theme(search_box, "text", "TextColor3")
					themes.utility.text.PlaceholderColor3 = themes.utility.text.PlaceholderColor3 or {}
					library:apply_theme(search_box, "text", "PlaceholderColor3")
					library:create("UIPadding", {
						Parent = search_box,
						PaddingLeft = dim(0, 5),
						PaddingRight = dim(0, 5),
					})
					local search_stroke = library:create("UIStroke", {
						Parent = search_box,
						Color = themes.preset.outline,
						LineJoinMode = Enum.LineJoinMode.Miter,
					})
					library:apply_theme(search_stroke, "outline", "Color")
				end
				
				local UIGradient = library:create("UIGradient", {
					Parent = background,
					Rotation = 90,
					Color = rgbseq{
						rgbkey(0, rgb(255, 255, 255)),
						rgbkey(1, rgb(167, 167, 167))
					}
				}) library:apply_theme(UIGradient, "contrast", "Color") 
				
				local stroke = library:create("UIStroke", {
					Parent = inline,
					Color = themes.preset.outline,
					LineJoinMode = Enum.LineJoinMode.Miter
				}) library:apply_theme(stroke, "outline", "Color") 
			-- 
				
			function cfg.set_element_visible(bool)
				dropdown_REAL.Visible = bool 

				if main_text then 
					main_text.Visible = bool
				end 
			end 

			function cfg.set_visible(bool)
				library.current_element_open = cfg.ignore or cfg

				plus.Text = bool and "-" or "+"
				plus.TextSize = bool and 12 or 8

				if bool then
					if library.current_element_open and library.current_element_open ~= cfg and not cfg.ignore then
						library.current_element_open.set_visible(false)
						library.current_element_open.open = false
					end

					dropdown_holder.Size = dim2(0, dropdown.AbsoluteSize.X, 0, dropdown_holder.Size.Y.Offset)
					dropdown_holder.Position = dim2(0, dropdown.AbsolutePosition.X + 1, 0, dropdown.AbsolutePosition.Y + 22)
					dropdown_holder.Visible = true
					dropdown_holder.GroupTransparency = 1
					library:tween(dropdown_holder, {GroupTransparency = 0})
				else
					if search_box and search_box.Text ~= "" then
						search_box.Text = ""
					end
					library:tween(dropdown_holder, {GroupTransparency = 1})
					task.delay(0.22, function()
						if not cfg.open then dropdown_holder.Visible = false end
					end)
				end
			end

			function cfg.set(value) 
				local selected = {}

				local is_table = type(value) == "table"

				for _, item in next, cfg.items do
					local item_text = tostring(item)
					if item_text == value or (is_table and find(value, item_text)) then
						insert(selected, item_text)
					end
				end

				cfg.multi_items = selected
				for _, option in next, cfg.option_instances do
					option.TextColor3 = find(selected, option.Text) and themes.preset.accent or themes.preset.text
				end

				text.Text = is_table and concat(selected, ", ") or selected[1] or "nun"
				flags[cfg.flag] = is_table and selected or selected[1]
				cfg.callback(flags[cfg.flag]) 
			end
			
			function cfg:refresh_options(refreshed_list) 
				for _, v in next, cfg.option_instances do 
					v:Destroy() 
				end

				cfg.option_instances = {} 
				if cfg.empty_instance then
					cfg.empty_instance:Destroy()
					cfg.empty_instance = nil
				end
				cfg.items = refreshed_list or cfg.items

				local query = search_box and string.lower(search_box.Text) or ""
				local filtered_items = {}
				for _, item in ipairs(cfg.items) do
					local item_text = tostring(item)
					if query == "" or string.find(string.lower(item_text), query, 1, true) then
						insert(filtered_items, item_text)
					end
				end

				if #filtered_items == 0 and query ~= "" then
					cfg.empty_instance = library:create("TextLabel", {
						Parent = contrast,
						Name = "no_results",
						FontFace = library.font,
						TextColor3 = themes.preset.text,
						Text = "No matches",
						TextSize = 12,
						TextXAlignment = Enum.TextXAlignment.Left,
						Size = dim2(1, 0, 0, 14),
						BackgroundTransparency = 1,
						BorderSizePixel = 0,
						ZIndex = 2,
					})
					library:apply_theme(cfg.empty_instance, "text", "TextColor3")
				end

				for i,v in next, filtered_items do 
					local TextButton = library:create("TextButton", {
						Parent = contrast,
						FontFace = library.font,
						TextColor3 = themes.preset.text,
						BorderColor3 = rgb(0, 0, 0),
						Size = dim2(1, 0, 0, 0),
						BackgroundTransparency = 1,
						BorderSizePixel = 0,
						TextWrapped = true,
						AutomaticSize = Enum.AutomaticSize.Y,
						TextSize = 12,
						TextXAlignment = Enum.TextXAlignment.Left,
						ZIndex = 2, 
						Text = v,
						BackgroundColor3 = rgb(255, 255, 255)
					}) library:apply_theme(TextButton, "accent", "TextColor3") 
					
					library:create("UIStroke", {
						Parent = TextButton,
						LineJoinMode = Enum.LineJoinMode.Miter
					})

					insert(cfg.option_instances, TextButton)

					library:connection(TextButton.MouseButton1Down, function()
						if cfg.multi then 
							local selected_index = find(cfg.multi_items, TextButton.Text)

							if selected_index then 
								remove(cfg.multi_items, selected_index)
							else
								insert(cfg.multi_items, TextButton.Text)
							end

							cfg.set(cfg.multi_items) 				
						else 
							cfg.set_visible(false)
							cfg.open = false 

							cfg.set(TextButton.Text)
						end
					end)
				end
			end

			if search_box then
				local search_generation = 0
				library:connection(search_box:GetPropertyChangedSignal("Text"), function()
					search_generation = search_generation + 1
					local generation = search_generation
					task.delay(0.08, function()
						if generation == search_generation then cfg:refresh_options() end
					end)
				end)
			end

			library:connection(dropdown.MouseButton1Click, function()
				cfg.open = not cfg.open
				cfg.set_visible(cfg.open)
				-- Opening a searchable dropdown immediately accepts typing. This also
				-- avoids relying on an unreliable double-click timing window.
				if cfg.searchable and cfg.open and search_box then
					task.defer(function()
						if cfg.open then search_box:CaptureFocus() end
					end)
				end
			end)

			cfg:refresh_options(cfg.items)

			if cfg.tooltip then library:tool_tip({name = cfg.tooltip, path = dropdown_REAL}) end
			cfg.set(cfg.default)
			
			library.config_flags[cfg.flag] = cfg.set
			library.visible_flags[cfg.flag] = cfg.set_element_visible

			cfg.set_element_visible(cfg.visible)

			return setmetatable(cfg, library)
		end 

		function library:list(options)
			options = options or {}
			local cfg = {
				callback = options.callback or function() end,

				scale = options.size or 232,
				items = options.items or {"1", "2", "3"},
				placeholdertext = options.placeholder or options.placeholdertext or "search here...",
				visible = options.visible ~= false,

				option_instances = {}, 
				current_instance = nil, 
				flag = options.flag or "flag", 

			} 

			-- instances 
				local list_holder = library:create("TextLabel", {
					Parent = self.holder,
					Name = "",
					FontFace = library.font,
					TextColor3 = themes.preset.text,
					BorderColor3 = rgb(0, 0, 0),
					Text = "",
					ZIndex = 2,
					Size = dim2(1, -8, 0, 12),
					BorderSizePixel = 0,
					BackgroundTransparency = 1,
					TextXAlignment = Enum.TextXAlignment.Left,
					AutomaticSize = Enum.AutomaticSize.Y,
					TextYAlignment = Enum.TextYAlignment.Top,
					TextSize = 12,
					BackgroundColor3 = rgb(255, 255, 255)
				})
				
				local UIPadding = library:create("UIPadding", {
					Parent = list_holder,
					Name = "",
					PaddingLeft = dim(0, 1)
				})
				
				local UIStroke = library:create("UIStroke", {
					Parent = list_holder,
					Name = ""
				})
				
				local bottom_components = library:create("Frame", {
					Parent = list_holder,
					Name = "",
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, 26, 0, 0),
					BorderSizePixel = 0,
					BackgroundColor3 = rgb(255, 255, 255)
				})
				
				library:create("UIListLayout", {
					Parent = bottom_components,
					Name = "",
					Padding = dim(0, 10),
					SortOrder = Enum.SortOrder.LayoutOrder
				})
				
				local list = library:create("Frame", {
					Parent = bottom_components,
					Name = "",
					Position = dim2(0, 0, 0, 2),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, -27, 1, cfg.scale),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.outline
				}) library:apply_theme(list, "outline", "BackgroundColor3")
				
				local inline = library:create("Frame", {
					Parent = list,
					Name = "",
					Position = dim2(0, 1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, -2, 1, -2),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.inline
				}) library:apply_theme(inline, "inline", "BackgroundColor3") 
				
				local background = library:create("Frame", {
					Parent = inline,
					Name = "",
					Position = dim2(0, 1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, -2, 1, -2),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.accent
				}) library:apply_theme(background, "accent", "BackgroundColor3") 
				
				local UIGradient = library:create("UIGradient", {
					Parent = background,
					Name = "",
					Rotation = 90,
					Color = rgbseq{
					rgbkey(0, rgb(255, 255, 255)),
					rgbkey(1, rgb(167, 167, 167))
				}
				}) library:apply_theme(UIGradient, "contrast", "Color") 
				
				local contrast = library:create("Frame", {
					Parent = background,
					Name = "",
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, 0, 1, 0),
					BorderSizePixel = 0,
					BackgroundColor3 = rgb(255, 255, 255)
				})
				
				local UIGradient = library:create("UIGradient", {
					Parent = contrast,
					Name = "",
					Rotation = 90,
					Color = rgbseq{
					rgbkey(0, rgb(41, 41, 55)),
					rgbkey(1, rgb(35, 35, 47))
				}
				}) library:apply_theme(UIGradient, "contrast", "Color") 
				
				local ScrollingFrame = library:create("ScrollingFrame", {
					Parent = contrast,
					Name = "",
					ScrollBarImageColor3 = themes.preset.accent,
					Active = true,
					MidImage = "rbxassetid://103468666327206",
					TopImage = "rbxassetid://103468666327206",
					BottomImage = "rbxassetid://103468666327206",
					AutomaticCanvasSize = Enum.AutomaticSize.Y,
					ScrollBarThickness = 2,
					BackgroundTransparency = 1,
					Size = dim2(1, 0, 1, 0),
					BackgroundColor3 = rgb(255, 255, 255),
					BorderColor3 = rgb(0, 0, 0),
					BorderSizePixel = 0,
					CanvasSize = dim2(0, 0, 0, 0)
				}) library:apply_theme(ScrollingFrame, "accent", "ScrollBarImageColor3") 
				
				local UIPadding = library:create("UIPadding", {
					Parent = ScrollingFrame,
					Name = "",
					PaddingBottom = dim(0, 4),
					PaddingTop = dim(0, 4)
				})
				
				local UIListLayout = library:create("UIListLayout", {
					Parent = ScrollingFrame,
					Name = "",
					Padding = dim(0, 4),
					SortOrder = Enum.SortOrder.LayoutOrder
				})
			--  

			function cfg.render_option(text) 
				local TextButton = library:create("TextButton", {
					Parent = ScrollingFrame,
					Name = "",
					Text = tostring(text),
					FontFace = library.font,
					TextColor3 = themes.preset.text,
					BorderColor3 = rgb(0, 0, 0),
					BackgroundTransparency = 1,
					Size = dim2(1, 0, 0, 0),
					BorderSizePixel = 0,
					AutomaticSize = Enum.AutomaticSize.Y,
					TextSize = 12,
					BackgroundColor3 = rgb(255, 255, 255)
				})

				library:apply_theme(TextButton, "accent", "TextColor3") 

				local UIStroke = library:create("UIStroke", {
					Parent = TextButton,
					Name = ""
				})

				return TextButton 
			end 

			function cfg.set_element_visible(bool)
				list_holder.Visible = bool 
			end

			function cfg.refresh_options(options) 
				if type(options) == "function" then 
					return 
				end 

				for _, v in next, cfg.option_instances do 
					v:Destroy() 
				end 

				for _, option in next, options do 
					local button = cfg.render_option(option) 

					insert(cfg.option_instances, button)

					library:connection(button.MouseButton1Click, function()
						if cfg.current_instance and cfg.current_instance ~= button then 
							cfg.current_instance.TextColor3 = themes.preset.text 
						end 

						cfg.current_instance = button 
						button.TextColor3 = themes.preset.accent 

						flags[cfg.flag] = button.text
						
						cfg.callback(button.text)
					end)
				end 
			end     

			function cfg.filter_options(text)
				for _, v in next, cfg.option_instances do 
					if string.find(v.Text, text) then 
						v.Visible = true 
					else 
						v.Visible = false
					end
				end
			end 

			function cfg.set(value)
				for _, buttons in next, cfg.option_instances do 
					if buttons.Text == value then 
						buttons.TextColor3 = themes.preset.accent 
					else 
						buttons.TextColor3 = themes.preset.text 
					end 
				end 

				flags[cfg.flag] = value
				cfg.callback(value)
			end 

			cfg.refresh_options(cfg.items) 
			cfg.set_element_visible(cfg.visible)

			library.visible_flags[cfg.flag] = cfg.set_element_visible
			library.config_flags[cfg.flag] = cfg.set

			return setmetatable(cfg, library)
		end 

		function library:textbox(options)
			local cfg = {
				placeholder = options.placeholder or options.placeholdertext or options.holder or options.holdertext or "type here...",
				default = options.default,
				flag = options.flag or "flag",
				callback = options.callback or function() end,
				visible = options.visible ~= false,
			}
			
			-- instances 
				local textbox_holder = library:create("TextLabel", {
					Parent = self.holder,
					Name = "",
					FontFace = library.font,
					TextColor3 = themes.preset.text,
					BorderColor3 = rgb(0, 0, 0),
					Text = "",
					ZIndex = 2,
					Size = dim2(1, -8, 0, 12),
					BorderSizePixel = 0,
					BackgroundTransparency = 1,
					TextXAlignment = Enum.TextXAlignment.Left,
					AutomaticSize = Enum.AutomaticSize.Y,
					TextYAlignment = Enum.TextYAlignment.Top,
					TextSize = 12,
					BackgroundColor3 = rgb(255, 255, 255)
				})
				
				library:create("UIPadding", {
					Parent = textbox_holder,
					Name = "",
					PaddingLeft = dim(0, 1)
				})
				
				library:create("UIStroke", {
					Parent = textbox_holder,
					Name = ""
				})
				
				local button = library:create("Frame", {
					Parent = textbox_holder,
					Name = "",
					Position = dim2(0, 0, 0, 2),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, -27, 0, 18),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.outline
				})
				library:hoverify(textbox_holder, button)
				
				library:apply_theme(button, "outline", "BackgroundColor3") 
				
				local inline = library:create("Frame", {
					Parent = button,
					Name = "",
					Position = dim2(0, 1, 0, 1),
					ZIndex = 2;
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, -2, 1, -2),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.inline
				})
				
				library:apply_theme(inline, "inline", "BackgroundColor3") 
				
				local background = library:create("Frame", {
					Parent = inline,
					Name = "",
					Position = dim2(0, 1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					ZIndex = 2;
					Size = dim2(1, -2, 1, -2),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.accent
				})
				
				library:apply_theme(background, "accent", "BackgroundColor3") 
				
				local TextBox = library:create("TextBox", {
					Parent = background,
					Name = "",
					CursorPosition = -1,
					FontFace = library.font,
					TextColor3 = themes.preset.text,
					BorderColor3 = rgb(0, 0, 0),
					Text = "", 
					Size = dim2(1, 0, 1, 0),
					BorderSizePixel = 0,
					TextWrapped = true,
					BackgroundTransparency = 1,
					TextTruncate = Enum.TextTruncate.SplitWord,
					PlaceholderText = cfg.placeholder,
					ClearTextOnFocus = false,
					ZIndex = 3;
					TextSize = 12,
					BackgroundColor3 = rgb(255, 255, 255)
				})
				
				library:create("UIStroke", {
					Parent = TextBox,
					Name = ""
				})
				
				local TextButton = library:create("TextButton", {
					Parent = background,
					Name = "",
					FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal),
					TextColor3 = rgb(0, 0, 0),
					BorderColor3 = rgb(0, 0, 0),
					Text = "",
					AutoButtonColor = false,
					Size = dim2(1, 0, 1, 0),
					BorderSizePixel = 0,
					TextSize = 14,
					ZIndex = 2;
					BackgroundColor3 = rgb(255, 255, 255)
				})
				
				local UIGradient = library:create("UIGradient", {
					Parent = TextButton,
					Name = "",
					Rotation = 90,
					Color = rgbseq{
						rgbkey(0, rgb(41, 41, 55)),
						rgbkey(1, rgb(35, 35, 47))
					}
				})
				
				library:apply_theme(UIGradient, "contrast", "Color") 
				
				library:create("UIListLayout", {
					Parent = textbox_holder,
					Name = "",
					FillDirection = Enum.FillDirection.Horizontal,
					HorizontalFlex = Enum.UIFlexAlignment.Fill,
					Padding = dim(0, 4),
					SortOrder = Enum.SortOrder.LayoutOrder
				})
					
				library:connection(TextBox:GetPropertyChangedSignal("Text"), function()
					flags[cfg.flag] = TextBox.Text
					cfg.callback(TextBox.Text)
				end)
			-- 

			function cfg.set_element_visible(bool)
				textbox_holder.Visible = bool 
			end

			function cfg.set(text) 
				flags[cfg.flag] = text
				TextBox.Text = text
				cfg.callback(text)
			end 

			if cfg.default then 
				cfg.set(cfg.default) 
			end 

			cfg.set_element_visible(cfg.visible)

			library.config_flags[cfg.flag] = cfg.set
			library.visible_flags[cfg.flag] = cfg.set_element_visible

			return setmetatable(cfg, library) 
		end 

		function library:button_holder(options)
			options = options or {}
			local cfg = {
				flag = options.flag or "hi",
				visible = options.visible ~= false,
			}

			local button_holder = library:create("TextLabel", {
				Parent = self.holder,
				Name = "",
				FontFace = library.font,
				TextColor3 = themes.preset.text,
				BorderColor3 = rgb(0, 0, 0),
				Text = "",
				ZIndex = 2,
				Size = dim2(1, -8, 0, 12),
				BorderSizePixel = 0,
				BackgroundTransparency = 1,
				TextXAlignment = Enum.TextXAlignment.Left,
				AutomaticSize = Enum.AutomaticSize.Y,
				TextYAlignment = Enum.TextYAlignment.Top,
				TextSize = 12,
				BackgroundColor3 = rgb(255, 255, 255), 
			})

			self.current_holder = button_holder

			-- instances 
				library:create("UIStroke", {
					Parent = button_holder,
					Name = ""
				})
				
				library:create("UIListLayout", {
					Parent = button_holder,
					Name = "",
					FillDirection = Enum.FillDirection.Horizontal,
					HorizontalFlex = Enum.UIFlexAlignment.Fill,
					Padding = dim(0, 5),
					SortOrder = Enum.SortOrder.LayoutOrder
				})
			-- 
			
			function cfg.set_element_visible(bool)
				button_holder.Visible = bool 
			end

			cfg.set_element_visible(cfg.visible)

			library.visible_flags[cfg.flag] = cfg.set_element_visible

			return setmetatable(cfg, library)
		end 

		function library:button(options)
			local cfg = {
				callback = options.callback or function() end, 
				name = options.text or options.name or "Button",
			}   

			local button = library:create("TextButton", {
				Parent = self.current_holder,
				Name = "",
				Position = dim2(0, 0, 0, 2),
				BorderColor3 = rgb(0, 0, 0),
				Size = dim2(1, -27, 0, 18),
				BorderSizePixel = 0,
				BackgroundColor3 = themes.preset.outline,
				Text = ""
			})

			library:hoverify(button, button)
			
			library:apply_theme(button, "outline", "BackgroundColor3") 
			
			local inline = library:create("Frame", {
				Parent = button,
				Name = "",
				ZIndex = 2;
				Position = dim2(0, 1, 0, 1),
				BorderColor3 = rgb(0, 0, 0),
				Size = dim2(1, -2, 1, -2),
				BorderSizePixel = 0,
				BackgroundColor3 = themes.preset.inline
			})
			
			library:apply_theme(inline, "inline", "BackgroundColor3") 
			
			local background = library:create("Frame", {
				Parent = inline,
				Name = "",
				ZIndex = 2;
				Position = dim2(0, 1, 0, 1),
				BorderColor3 = rgb(0, 0, 0),
				Size = dim2(1, -2, 1, -2),
				BorderSizePixel = 0,
				BackgroundColor3 = themes.preset.accent
			})
			
			library:apply_theme(background, "accent", "BackgroundColor3") 
			
			local _UIGradient = library:create("UIGradient", {
				Parent = background,
				Name = "",
				Rotation = 90,
				Color = rgbseq{
					rgbkey(0, rgb(255, 255, 255)),
					rgbkey(1, rgb(167, 167, 167))
				}
			})
			
			library:apply_theme(_UIGradient, "contrast", "Color") 
			
			local contrast = library:create("Frame", {
				Parent = background,
				Name = "",
				ZIndex = 2;
				BorderColor3 = rgb(0, 0, 0),
				Size = dim2(1, 0, 1, 0),
				BorderSizePixel = 0,
				BackgroundColor3 = rgb(255, 255, 255)
			})
			
			local UIGradient = library:create("UIGradient", {
				Parent = contrast,
				Name = "",
				Rotation = 90,
				Color = rgbseq{
					rgbkey(0, rgb(41, 41, 55)),
					rgbkey(1, rgb(35, 35, 47))
				}
			})
			
			library:apply_theme(UIGradient, "contrast", "Color") 
			
			local text = library:create("TextLabel", {
				Parent = contrast,
				Name = "",
				TextWrapped = true,
				ZIndex = 2;
				TextColor3 = themes.preset.text,
				BorderColor3 = rgb(0, 0, 0),
				Text = cfg.name,
				Size = dim2(1, -4, 1, 0),
				Position = dim2(0, 4, 0, -1),
				BackgroundTransparency = 1,
				TextTruncate = Enum.TextTruncate.AtEnd,
				BorderSizePixel = 0,
				FontFace = library.font,
				TextSize = 12,
				BackgroundColor3 = rgb(255, 255, 255)
			})
			
			local UIStroke = library:create("UIStroke", {
				Parent = text,
				Name = "",
				LineJoinMode = Enum.LineJoinMode.Miter
			})

			library:connection(button.MouseButton1Click, function()
				cfg.callback()
			end)

			return setmetatable(cfg, library)
		end 

		function library:label(options)
			local cfg = {name = options.text or options.name or "Label"}

			local dropdown = library:create("TextLabel", {
				Parent = self.holder,
				Name = "",
				FontFace = library.font,
				TextColor3 = themes.preset.text,
				BorderColor3 = rgb(0, 0, 0),
				Text = "",
				ZIndex = 2,
				Size = dim2(1, -8, 0, 12),
				BorderSizePixel = 0,
				BackgroundTransparency = 1,
				TextXAlignment = Enum.TextXAlignment.Left,
				AutomaticSize = Enum.AutomaticSize.Y,
				TextYAlignment = Enum.TextYAlignment.Top,
				TextSize = 12,
				BackgroundColor3 = rgb(255, 255, 255)
			})
			
			local UIStroke = library:create("UIStroke", {
				Parent = dropdown,
				Name = ""
			})
			
			local left_components = library:create("Frame", {
				Parent = dropdown,
				Name = "",
				BackgroundTransparency = 1,
				Position = dim2(0, 2, 0, -1),
				BorderColor3 = rgb(0, 0, 0),
				Size = dim2(0, 0, 0, 14),
				BorderSizePixel = 0,
				BackgroundColor3 = rgb(255, 255, 255)
			})
			
			local TextLabel = library:create("TextLabel", {
				Parent = left_components,
				Name = "",
				FontFace = library.font,
				TextColor3 = themes.preset.text,
				BorderColor3 = rgb(0, 0, 0),
				Text = cfg.name,
				BackgroundTransparency = 1,
				TextXAlignment = Enum.TextXAlignment.Left,
				BorderSizePixel = 0,
				AutomaticSize = Enum.AutomaticSize.Y,
				TextSize = 12,
				BackgroundColor3 = rgb(255, 255, 255)
			})

			local right_components = library:create("Frame", {
				Parent = dropdown,
				Name = "right_components",
				Position = dim2(1, -1, 0, 1),
				BorderColor3 = rgb(0, 0, 0),
				Size = dim2(0, 0, 0, 12),
				BorderSizePixel = 0,
				BackgroundColor3 = rgb(255, 255, 255)
			}) cfg.right_holder = right_components

			local list = library:create("UIListLayout", {
				Parent = right_components,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				FillDirection = Enum.FillDirection.Horizontal,
				HorizontalAlignment = Enum.HorizontalAlignment.Right,
				Padding = dim(0, 4),
				Name = "list",
				SortOrder = Enum.SortOrder.LayoutOrder
			})
			
			local UIStroke = library:create("UIStroke", {
				Parent = TextLabel,
				Name = ""
			})

			function cfg.set(text) 
				TextLabel.Text = text 
			end 
						
			return setmetatable(cfg, library)   
		end 

		function library:playerlist(options) 
			local cfg = {
				callback = options.callback or function() end, 

				labels = {
					name,
					display, 
					uid, 
				}
			}

			local selected_button; 

			local patterns = {
				["Priority"] = rgb(255, 255, 0),
				["Enemy"] = rgb(255, 0, 0),
				["Neutral"] = themes.preset.text,
				["Friendly"] = rgb(0, 255, 255)
			}

			-- elements 
				local playerlist_holder = library:create("TextLabel", {
					Parent = self.holder,
					Name = "",
					FontFace = library.font,
					TextColor3 = themes.preset.text,
					BorderColor3 = rgb(0, 0, 0),
					Text = "",
					ZIndex = 2,
					Size = dim2(1, -8, 0, 12),
					BorderSizePixel = 0,
					BackgroundTransparency = 1,
					TextXAlignment = Enum.TextXAlignment.Left,
					AutomaticSize = Enum.AutomaticSize.Y,
					TextYAlignment = Enum.TextYAlignment.Top,
					TextSize = 12,
					BackgroundColor3 = rgb(255, 255, 255)
				})
				
				local UIPadding = library:create("UIPadding", {
					Parent = playerlist_holder,
					Name = "",
					PaddingBottom = dim(0, -2),
					PaddingLeft = dim(0, 1)
				})
				
				local UIStroke = library:create("UIStroke", {
					Parent = playerlist_holder,
					Name = ""
				})
				
				local bottom_components = library:create("Frame", {
					Parent = playerlist_holder,
					Name = "",
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, 26, 0, 0),
					BorderSizePixel = 0,
					BackgroundColor3 = rgb(255, 255, 255)
				})
				
				library:create("UIListLayout", {
					Parent = bottom_components,
					Name = "",
					Padding = dim(0, 10),
					SortOrder = Enum.SortOrder.LayoutOrder
				})
				
				local list = library:create("Frame", {
					Parent = bottom_components,
					Name = "",
					Position = dim2(0, 0, 0, 2),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, -27, 1, 232),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.outline
				}) library:apply_theme(list, "outline", "BackgroundColor3") 
				
				local inline = library:create("Frame", {
					Parent = list,
					Name = "",
					Position = dim2(0, 1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, -2, 1, -2),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.inline
				}) library:apply_theme(inline, "inline", "BackgroundColor3") 
				
				local background = library:create("Frame", {
					Parent = inline,
					Name = "",
					Position = dim2(0, 1, 0, 1),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, -2, 1, -2),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.accent
				})
				
				local UIGradient = library:create("UIGradient", {
					Parent = background,
					Name = "",
					Rotation = 90,
					Color = rgbseq{
						rgbkey(0, rgb(255, 255, 255)),
						rgbkey(1, rgb(167, 167, 167))
					}
				}); library:apply_theme(UIGradient, "contrast", "Color") 
				
				local contrast = library:create("Frame", {
					Parent = background,
					Name = "",
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, 0, 1, 0),
					BorderSizePixel = 0,
					BackgroundColor3 = rgb(255, 255, 255)
				})
				
				local UIGradient = library:create("UIGradient", {
					Parent = contrast,
					Name = "",
					Rotation = 90,
					Color = rgbseq{
					rgbkey(0, rgb(41, 41, 55)),
					rgbkey(1, rgb(35, 35, 47))
				}
				}); library:apply_theme(UIGradient, "contrast", "Color") 
				
				local ScrollingFrame = library:create("ScrollingFrame", {
					Parent = contrast,
					Name = "",
					ScrollBarImageColor3 = themes.preset.accent,
					Active = true,
					MidImage = "rbxassetid://103468666327206",
					TopImage = "rbxassetid://103468666327206",
					BottomImage = "rbxassetid://103468666327206",
					AutomaticCanvasSize = Enum.AutomaticSize.Y,
					ScrollBarThickness = 2,
					BackgroundTransparency = 1,
					Size = dim2(1, 0, 1, 0),
					BackgroundColor3 = rgb(255, 255, 255),
					BorderColor3 = rgb(0, 0, 0),
					BorderSizePixel = 0,
					CanvasSize = dim2(0, 0, 0, 0)
				}) library:apply_theme(ScrollingFrame, "accent", "ScrollBarImageColor3") 
				
				local UIPadding = library:create("UIPadding", {
					Parent = ScrollingFrame,
					Name = "",
					PaddingTop = dim(0, 4),
					PaddingBottom = dim(0, 4),
					PaddingRight = dim(0, 4),
					PaddingLeft = dim(0, 4)
				})
				
				local UIListLayout = library:create("UIListLayout", {
					Parent = ScrollingFrame,
					Name = "",
					Padding = dim(0, 4),
					SortOrder = Enum.SortOrder.LayoutOrder
				})
			-- 

			local function open_player_actions(player_obj, click_position)
				if library.player_actions_menu then
					library.player_actions_menu:Destroy()
					library.player_actions_menu = nil
				end

				local menu = library:create("Frame", {
					Parent = sgui,
					Name = "",
					Position = dim2(0, click_position and click_position.X or mouse.X, 0, click_position and click_position.Y or mouse.Y),
					Size = dim2(0, 140, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					BorderColor3 = rgb(0, 0, 0),
					ZIndex = 50,
					BackgroundColor3 = themes.preset.outline
				}) library:apply_theme(menu, "outline", "BackgroundColor3")

				library:create("UIListLayout", {
					Parent = menu,
					SortOrder = Enum.SortOrder.LayoutOrder
				})

				for _, action in library.playerlist_actions do
					local action_button = library:create("TextButton", {
						Parent = menu,
						Name = "",
						FontFace = library.font,
						TextColor3 = themes.preset.text,
						BorderColor3 = rgb(0, 0, 0),
						Text = "  " .. action.name,
						TextXAlignment = Enum.TextXAlignment.Left,
						Size = dim2(1, 0, 0, 22),
						BorderSizePixel = 0,
						ZIndex = 50,
						TextSize = 12,
						BackgroundColor3 = themes.preset.inline
					}) library:apply_theme(action_button, "inline", "BackgroundColor3")

					library:connection(action_button.MouseButton1Click, function()
						action.callback(player_obj)
						if library.player_actions_menu then
							library.player_actions_menu:Destroy()
							library.player_actions_menu = nil
						end
					end)
				end

				library.player_actions_menu = menu
			end

			function cfg.create_player(player)
				library.playerlist_data[tostring(player)] = {}
				local path = library.playerlist_data[tostring(player)]
				local player_obj = typeof(player) == "Instance" and player or players:FindFirstChild(tostring(player))


				local TextButton = library:create("TextButton", {
					Parent = ScrollingFrame,
					Name = "",
					FontFace = library.font,
					TextColor3 = themes.preset.text,
					BorderColor3 = rgb(0, 0, 0),
					Text = "",
					BackgroundTransparency = 1,
					Size = dim2(1, 0, 0, 0),
					BorderSizePixel = 0,
					AutomaticSize = Enum.AutomaticSize.Y,
					TextSize = 12,
					BackgroundColor3 = rgb(255, 255, 255)
				})

				local player_name = library:create("TextLabel", {
					Parent = TextButton,
					FontFace = library.font,
					TextColor3 = themes.preset.text,
					BorderColor3 = rgb(0, 0, 0),
					Text = tostring(player),
					BorderSizePixel = 0,
					BackgroundTransparency = 1,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd,
					AutomaticSize = Enum.AutomaticSize.Y,
					TextSize = 12,
					LayoutOrder = -100, 
					BackgroundColor3 = rgb(255, 255, 255)
				})
				library:apply_theme(player_name, "text", "TextColor3") 
				library:apply_theme(player_name, "accent", "TextColor3") 
								
				-- local TextLabel = library:create("TextLabel", {
				--     Parent = TextButton,
				--     Name = "",
				--     FontFace = library.font,
				--     TextColor3 = themes.preset.text,
				--     BorderColor3 = rgb(0, 0, 0),
				--     Text = "None",
				--     BackgroundTransparency = 1,
				--     TextXAlignment = Enum.TextXAlignment.Left,
				--     BorderSizePixel = 0,
				--     AutomaticSize = Enum.AutomaticSize.Y,
				--     TextSize = 12,
				--     BackgroundColor3 = rgb(255, 255, 255)
				-- })
								
				-- local Frame = library:create("Frame", {
				--     Parent = TextLabel,
				--     Name = "",
				--     Position = dim2(0, -10, 0, 0),
				--     BorderColor3 = rgb(0, 0, 0),
				--     Size = dim2(0, 1, 0, 12),
				--     BorderSizePixel = 0,
				--     BackgroundColor3 = themes.preset.outline
				-- }) library:apply_theme(main_holder, "outline", "BackgroundColor3") 
				
				local team_name = (player_obj and player_obj.Team and player_obj.Team.Name) or "No Team"
				local team_color = (player_obj and player_obj.Team and player_obj.Team.TeamColor and player_obj.Team.TeamColor.Color) or themes.preset.text

				local priority_text = library:create("TextLabel", {
					Parent = TextButton,
					Name = "",
					FontFace = library.font,
					TextColor3 = player_obj ~= lp and team_color or rgb(0, 0, 255),
					BorderColor3 = rgb(0, 0, 0),
					Text = player_obj ~= lp and team_name or "LocalPlayer",
					BackgroundTransparency = 1,
					TextXAlignment = Enum.TextXAlignment.Left,
					BorderSizePixel = 0,
					AutomaticSize = Enum.AutomaticSize.Y,
					TextSize = 12,
					BackgroundColor3 = rgb(255, 255, 255)
				})

				local Frame = library:create("Frame", {
					Parent = priority_text,
					Name = "",
					Position = dim2(0, -10, 0, 0),
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(0, 1, 0, 12),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.outline
				}) library:apply_theme(main_holder, "outline", "BackgroundColor3") 
				
				local UIListLayout = library:create("UIListLayout", {
					Parent = TextButton,
					Name = "",
					FillDirection = Enum.FillDirection.Horizontal,
					HorizontalFlex = Enum.UIFlexAlignment.Fill,
					SortOrder = Enum.SortOrder.LayoutOrder,
					VerticalFlex = Enum.UIFlexAlignment.Fill
				})
				
				local UIPadding = library:create("UIPadding", {
					Parent = TextButton,
					Name = "",
					PaddingRight = dim(0, 2),
					PaddingLeft = dim(0, 2)
				})

				local line = library:create("Frame", {
					Parent = ScrollingFrame,
					Name = "",
					BorderColor3 = rgb(0, 0, 0),
					Size = dim2(1, 0, 0, 1),
					BorderSizePixel = 0,
					BackgroundColor3 = themes.preset.outline
				}) library:apply_theme(main_holder, "outline", "BackgroundColor3") 

				path.instance = TextButton
				path.line = line
				path.priority = team_name
				path.team_name = team_name
				path.priority_text = priority_text
				path.connections = {}
				-- Team is a mutable Player property.  The old list captured it once when
				-- the row was created, so role/team transfers stayed stale forever.
				local team_color_connection
				local function refresh_team()
					if not player_obj or not player_obj.Parent then return end
					local fresh_name = player_obj.Team and player_obj.Team.Name or "No Team"
					local fresh_color = (player_obj.Team and player_obj.Team.TeamColor and player_obj.Team.TeamColor.Color) or themes.preset.text
					if path.priority == path.team_name then
						path.priority = fresh_name
						priority_text.Text = player_obj ~= lp and fresh_name or "LocalPlayer"
						priority_text.TextColor3 = player_obj ~= lp and fresh_color or rgb(0, 0, 255)
					end
					path.team_name = fresh_name
					if team_color_connection then team_color_connection:Disconnect() team_color_connection = nil end
					if player_obj.Team then
						team_color_connection = library:connection(player_obj.Team:GetPropertyChangedSignal("TeamColor"), refresh_team)
					end
					path.team_color_connection = team_color_connection
				end
				path.refresh_team = refresh_team
				if player_obj then
					table.insert(path.connections, library:connection(player_obj:GetPropertyChangedSignal("Team"), refresh_team))
					table.insert(path.connections, library:connection(player_obj:GetPropertyChangedSignal("TeamColor"), refresh_team))
					table.insert(path.connections, library:connection(player_obj:GetPropertyChangedSignal("Neutral"), refresh_team))
					refresh_team()
				end
				-- library.selected_player = players[tostring(player)]
				
				library:connection(TextButton.MouseButton1Click, function()
					if player_name.Text == lp.Name then 
						return 
					end 

					if selected_button then 
						selected_button.TextColor3 = themes.preset.text 
						selected_button = nil 
					end     

					selected_button = player_name
					player_name.TextColor3 = themes.preset.accent

					library.selected_player = player_name.Text

					if cfg.labels.name then
						local selected = players:FindFirstChild(player_name.Text)
						if not selected then return end
						cfg.labels.name.set("User: " .. player_name.Text)
						cfg.labels.display.set("DisplayName: " .. selected.DisplayName)
						cfg.labels.uid.set("User Id: " .. selected.UserId)
						cfg.labels.account_age.set("Account Age: " .. selected.AccountAge .. " days")
					end
				end)

				-- InputBegan is deliberately used instead of MouseButton2Click: some executor
				-- UI layers synthesize the latter after a left-click focus change.  This only
				-- opens the action menu from an actual right-button input on this row.
				library:connection(TextButton.InputBegan, function(input, game_processed)
					if game_processed or input.UserInputType ~= Enum.UserInputType.MouseButton2 then return end
					if player_obj then open_player_actions(player_obj, input.Position) end
				end)

				return path 
			end 

			function cfg.search(text)
				for _, player in next, players:GetPlayers() do 
					local name = tostring(player)
					local path = library.playerlist_data[name]

					if path then 
						local sanity = string.lower(name):match(string.lower(text)) and true or false
						path.instance.Visible = sanity
						path.line.Visible = sanity
					end 
				end 
			end 

			function cfg.remove_player(player) 
				local path = library.playerlist_data[tostring(player)]
				if not path then return end
				if path.connections then
					for _, connection in ipairs(path.connections) do pcall(function() connection:Disconnect() end) end
				end
				if path.team_color_connection then pcall(function() path.team_color_connection:Disconnect() end) end
				path.instance:Destroy() 
				path.line:Destroy() 
				library.playerlist_data[tostring(player)] = nil
			end 

			function library.prioritize(text) 
				if not library.selected_player then 
					return 
				end 

				local path = library.playerlist_data[library.selected_player]
				path.priority_text.Text = text
				path.priority_text.TextColor3 = patterns[text]
				path.priority = text
			end 

			function library.get_priority(player) 
				local path = library.playerlist_data[tostring(player)]

				if path then 
					return path.priority
				end 
			end 

			library:connection(players.PlayerAdded, cfg.create_player)
			library:connection(players.PlayerRemoving, cfg.remove_player)
			
			for _, player in players:GetPlayers() do 
				cfg.create_player(player)
			end 

			self:textbox({name = "Search", callback = function(txt)
				cfg.search(txt)
			end})
			cfg.labels.name = self:label({name = "Name: ??"})
			cfg.labels.display = self:label({name = "Display Name: ??"})
			cfg.labels.uid = self:label({name = "User Id: ??"})
			cfg.labels.account_age = self:label({name = "Account Age: ??"})

			return setmetatable(cfg, library)
		end 
	-- 
-- 

return library, themes; 
