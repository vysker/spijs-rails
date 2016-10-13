module ApplicationHelper

  # Returns 'active' when the given argument matches the current page.
  # In other words, if the current page is '/recipes' and the argument
  # is 'recipes', this method will return a string saying 'active'.
  # This is used for determining the active navbar link.
  def active_class(arg)
    # Throws errors on some routes; disabled for now
    # return current_page?(arg) ? "active" : ""
  end

  def flash_key_to_css_class(key)
    css_class = ''
    case key
      when 'notice'
        css_class = 'info'
      when 'error'
        css_class = 'danger'
      
      else
        css_class = 'info'
    end

    return css_class
  end

  def household_tags
    Tag.where(household_id: current_user.active_household)
  end

  def default_recipe_image_url
    return '/images/recipe_placeholder_w_600.png'
  end

  def is_me?(user)
    return user && user.id == current_user.id
  end

end
