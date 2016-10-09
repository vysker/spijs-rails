# Place all the behaviors and hooks related to the matching controller here.
# All this logic will automatically be available in application.js.
# You can use CoffeeScript in this file: http://coffeescript.org/

$(document).ready ->
  # Adds a new meal field
  $(document).on 'click vclick', 'a[name="add-meal"]', (e) ->
    e.preventDefault()

    $field = $($('#new-meal-field').html()).insertAfter($(this))

    return false

  # Removes meal field
  $(document).on 'click vclick', 'a[name="remove-meal"]', (e) ->
    e.preventDefault()
    $card = $(this).parent().parent().parent().parent()
    $card.prev().remove()
    $card.remove()
    return false

  # Adds tag field to meal
  $(document).on 'click vclick', 'a[name="add-tag"]', (e) ->
    e.preventDefault()

    $newTagField = $(this).prev().find('[name="new-tag-field"]')
    $newTagFieldHtml = $($newTagField.html())
    $field = $newTagFieldHtml.insertBefore($newTagField)

    $(document).trigger('nestedfield:added', [$field, 'tag'])

    return false
  
  $(document).on 'click vclick', 'a[name="change-meal-settings"]', (e) ->
    e.preventDefault()

    $(this).parent().parent().next().toggle()    
    return false

  $(document).on 'click vclick', 'a[name="add-meal-to-day"]', (e) ->
    e.preventDefault()

    $li = $(this).parent()
    $($('#add-meal-button').html()).insertAfter($li)
    $field = $($('#new-meal-field').html()).insertAfter($li)
    $parent = $field.parent()

    $(document).trigger('nestedfield:added', ['meal', $field, $parent])    

    return false

  $(document).on 'click vclick', 'a[name="remove-meal-from-day"]', (e) ->
    e.preventDefault()

    $(this).parent().parent().parent().prev().remove()
    $field = $(this).parent().parent().parent()
    $parent = $field.parent()
    
    # $(document).trigger('nestedfield:beforeremove', ['meal', $field])

    $field.remove()

    $(document).trigger('nestedfield:removed', ['meal', $field, $parent])

    return false

  $(document).on 'click vclick', '#schedule-preview-activate-edit-view', (e) ->
    e.preventDefault()

    $(this).removeClass('btn-secondary btn-primary').addClass('btn-primary')
    $('#schedule-preview-activate-overview').removeClass('btn-primary btn-secondary').addClass('btn-secondary')

    $('.preview-edit-mode').each (i, element) ->
      $(element).css('display': 'block')

    return false

  $(document).on 'click vclick', '#schedule-preview-activate-overview', (e) ->
    e.preventDefault()

    $(this).removeClass('btn-secondary btn-primary').addClass('btn-primary')
    $('#schedule-preview-activate-edit-view').removeClass('btn-primary btn-secondary').addClass('btn-secondary')

    $('.preview-edit-mode').each (i, element) ->
      $(element).hide()

    return false
    
  $(document).on 'click vclick', 'a[name="replace-meal"]', (e) ->
    e.preventDefault()

    tagSelects = $(this).parent().parent().next().find('select')
    tags = []
    tagSelects.each (i, element) ->
      tags.push($(element).val())

    if tags.length > 0
      $recipeIdField = $(this).parent().parent().next().find('input[type="hidden"]')
      $recipeImage = $(this).parent().parent().find('.recipe-image')
      $recipeName = $(this).parent().parent().find('.recipe-name')

      $.ajax({
        type: 'POST'
        url: apiBaseUrl + '/recipes/from_tags'
        data: {tags: tags}
        dataType: 'json'
        success: (result) ->
          if result.recipe != null
            $recipeIdField.val(result.recipe.id)

            $($recipeImage.children()[0]).attr('src', result.recipe.result_image.url.thumb)

            $recipeName.html(result.recipe.name)
            $recipeName.removeClass('font-italic text-warning')
      })

    return false

  $(document).on 'nestedfield:added', (e, type, field, parent) ->
    if type == 'meal'
      handleMealListChange(parent)

  $(document).on 'nestedfield:removed', (e, type, field, parent) ->
    if type == 'meal'
      handleMealListChange(parent)

  # Takes a list of meals, of which each meal will have its 'name' attribute updated to the correct day and meal index.
  # I.e. 'days[0][1][name]' becomes 'days[0][0][name]' when the previous meal is removed.
  handleMealListChange = (mealList) ->
    dayIndex = parseInt(mealList.attr('data-day-index'))
    mealIndex = -1

    mealList.children().each (i, meal) ->
      if $(meal).is('li.meal')
        mealIndex++
        $(meal).find('[data-meal-form-element="true"]').each (j, formElement) ->
          setFieldNameIndexes($(formElement), dayIndex, mealIndex)

  # Takes an element that is an input, and alters its 'name' attribute to match the given ones.
  setFieldNameIndexes = (element, dayIndex, mealIndex) ->
    nameAttr = element.attr('name')
    # Name looks like this, for example: 'days[0][0][tags]'.
    # This part finds the second occurence of the ']' character and returns the position of it (nthIndexOf is a custom String prototype declared in application.js).
    # So that determines the length of the important bit of the name attribute, i.e. 'days[0][0]'.
    # That is the part we will be manipulating. We want to be able to change that bit without caring about the stuff that comes after.
    lengthOfBaseName = nameAttr.nthIndexOf(']', 2) + 1 # Do +1 in order to leave out the ']' itself
    nameAttrResult = "days[#{dayIndex}][#{mealIndex}]" + nameAttr.substring(lengthOfBaseName, nameAttr.length)
    $(element).attr('name', nameAttrResult)