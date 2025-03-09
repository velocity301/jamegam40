extends OptionButton

func _ready():
	# Get the internal dropdown menu
	var popup = get_popup()
	
		
	for i in popup.get_item_count():
		popup.set_item_as_checkable(i, false)  # Turn off checkability
	
	# Load a custom font
	var custom_font = preload("res://assets/user_interfaces/Fonts/Windows Regular.ttf")
	
	# Make each item in the dropdown taller
	popup.add_theme_constant_override("v_separation", 10)  # Adjust spacing
	popup.add_theme_constant_override("item_separation", 8)  # Adjust padding
	popup.add_theme_constant_override("minimum_item_height", 32)  # Make items taller
	
	# Change dropdown background color
	var panel_style = StyleBoxFlat.new()
	panel_style.bg_color = Color(1, 1, 1)  # Dark gray background
	panel_style.corner_radius_top_left = 1
	panel_style.corner_radius_top_right = 1
	panel_style.corner_radius_bottom_left = 1
	panel_style.corner_radius_bottom_right = 1

	# Apply the background style to the dropdown menu
	popup.add_theme_stylebox_override("panel", panel_style)

	# Change hover background
	var hover_style = StyleBoxFlat.new()
	hover_style.bg_color = Color(0.0, 0.0, 0.5)  # Orange hover color
	popup.add_theme_stylebox_override("hover", hover_style)
	
		# Set border width (top, right, bottom, left)
	panel_style.border_width_top = 2
	panel_style.border_width_right = 2
	panel_style.border_width_bottom = 2
	panel_style.border_width_left = 2

	# Set border color
	panel_style.border_color = Color(0, 0, 0)  # White border


	# Change text colors
	popup.add_theme_color_override("font_color", Color(0, 0, 0))  # White text
	popup.add_theme_color_override("font_color_hover", Color(1, 1, 1))  # Red hover text
	

	# Apply the custom font to the dropdown menu
	popup.add_theme_font_override("font", custom_font)

	# Optional: Change font size if using a DynamicFont
	popup.add_theme_font_size_override("font_size",  26)
